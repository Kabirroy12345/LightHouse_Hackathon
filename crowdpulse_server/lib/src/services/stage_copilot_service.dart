import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'gnani_voice_service.dart';
import 'room_service.dart';

class _StagePlan {
  const _StagePlan({
    required this.actionType,
    required this.roundType,
    required this.prompt,
    required this.options,
    required this.correctOptionIndex,
    required this.reasoning,
    required this.voiceCue,
    required this.provider,
  });

  final String actionType; // 'launch_quiz' | 'launch_poll' | 'podium_hype'
  final String roundType; // 'quiz' | 'poll'
  final String prompt;
  final List<String> options;
  final int? correctOptionIndex;
  final String reasoning;
  final String voiceCue;
  final String provider;
}

/// Autonomous Agentic AI Stage Co-Pilot.
///
/// Pipeline per run:
///   1. OBSERVE: Queries PostgreSQL telemetry (room energy, active participants,
///      pulse velocity, leaderboard spread, and past rounds).
///   2. REASON & PLAN: Calls Gemini / OpenAI via Serverpod passwords if
///      configured (`geminiApiKey` / `openaiApiKey`), otherwise applies a
///      context-aware deterministic Stage Director Agent policy.
///   3. ACT: Persists a `CopilotLog` trace, optionally executes the stage action
///      (launches a Blitz Quiz/Poll or switches to Podium + speaks via Gnani
///      Voice), and broadcasts `copilot_action` over WebSocket streams.
class StageCopilotService {
  static bool isLlmConfigured(Session session) {
    final g = session.passwords['geminiApiKey']?.trim();
    final o = session.passwords['openaiApiKey']?.trim();
    return (g != null && g.isNotEmpty) || (o != null && o.isNotEmpty);
  }

  static Future<CopilotActionResult> run(
    Session session, {
    required Room room,
    String? goalPrompt,
    bool autoExecute = true,
    bool announceWithVoice = true,
  }) async {
    if (!room.isActive) {
      throw CrowdPulseException(
        code: 'room_closed',
        message: 'Cannot run AI Stage Co-Pilot in an ended room.',
      );
    }

    final cleanGoal = (goalPrompt ?? '').trim().isEmpty
        ? 'Engage the crowd right now based on live room telemetry'
        : goalPrompt!.trim();
    if (cleanGoal.length > 200) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Co-Pilot goal must be 200 characters or fewer.',
      );
    }

    // 1. OBSERVE — Gather live PostgreSQL telemetry tools
    final participants = await RoomService.loadLeaderboard(session, room.id!);
    final rounds = await RoomRound.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.startedAt.desc(),
    );
    final marks = await PulseMark.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 60,
    );

    final totalPulses = participants.fold<int>(
      0,
      (sum, p) => sum + p.pulseCount,
    );
    final leader = participants.isNotEmpty ? participants.first : null;
    final runnerUp = participants.length > 1 ? participants[1] : null;
    final leadGap = (leader != null && runnerUp != null)
        ? (leader.score - runnerUp.score)
        : 0;

    final observedSummary =
        'Devices: ${participants.length} | Energy: ${room.energyScore} | '
        'Pulses: $totalPulses | Rounds: ${rounds.length} | '
        'Mode: ${room.activeMode}'
        '${leader != null ? ' | Leader: ${leader.displayName} (${leader.score}p)' : ''}';

    final toolsUsed = <String>[
      'db.observeLeaderboard(${participants.length} devices)',
      'db.inspectEnergy(${room.energyScore} pts, ${marks.length} recent marks)',
      'db.auditRounds(${rounds.length} rounds)',
    ];

    // 2. REASON & PLAN
    _StagePlan? plan;
    final geminiKey = session.passwords['geminiApiKey']?.trim();
    final openaiKey = session.passwords['openaiApiKey']?.trim();

    if (geminiKey != null && geminiKey.isNotEmpty) {
      plan = await _planWithGemini(
        session,
        apiKey: geminiKey,
        goal: cleanGoal,
        observedSummary: observedSummary,
        room: room,
        roundsCount: rounds.length,
        leaderName: leader?.displayName,
      );
      if (plan != null) toolsUsed.add('llm.geminiPlanner');
    }

    if (plan == null && openaiKey != null && openaiKey.isNotEmpty) {
      plan = await _planWithOpenAi(
        session,
        apiKey: openaiKey,
        goal: cleanGoal,
        observedSummary: observedSummary,
        room: room,
        roundsCount: rounds.length,
        leaderName: leader?.displayName,
      );
      if (plan != null) toolsUsed.add('llm.openaiPlanner');
    }

    plan ??= _planDeterministic(
      goal: cleanGoal,
      room: room,
      participantCount: participants.length,
      roundsCount: rounds.length,
      leader: leader,
      leadGap: leadGap,
    );

    if (autoExecute) {
      if (plan.actionType == 'podium_hype') {
        toolsUsed.add('stream.switchMode(podium)');
      } else {
        toolsUsed.add('stream.launchRound(${plan.roundType})');
      }
      if (announceWithVoice) {
        toolsUsed.add(
          GnaniVoiceService.isConfigured(session)
              ? 'voice.gnaniTimbreV3(${room.voiceLanguage})'
              : 'voice.cueFallback(${room.voiceLanguage})',
        );
      }
    }

    // 3. ACT — Persist trace and execute autonomously if enabled
    var updatedRoom = room;
    RoundTally? launchedRound;

    final log = await CopilotLog.db.insertRow(
      session,
      CopilotLog(
        roomId: room.id!,
        goalPrompt: cleanGoal,
        observedSummary: observedSummary,
        toolsUsed: toolsUsed.join(' -> '),
        reasoning: plan.reasoning,
        actionType: plan.actionType,
        generatedPrompt: plan.prompt,
        voiceCue: plan.voiceCue,
        provider: plan.provider,
        autoExecuted: autoExecute,
      ),
    );

    if (autoExecute) {
      if (plan.actionType == 'podium_hype') {
        updatedRoom = await Room.db.updateRow(
          session,
          room.copyWith(activeMode: 'podium'),
        );
        await RoomService.broadcast(
          session,
          RoomEvent(
            type: 'mode_changed',
            roomCode: updatedRoom.code,
            energyScore: updatedRoom.energyScore,
            activeMode: 'podium',
            participants: participants,
            copilotLog: log,
            emittedAt: DateTime.now().toUtc(),
          ),
        );
      } else {
        launchedRound = await RoomService.launchRound(
          session,
          room: room,
          prompt: plan.prompt,
          roundType: plan.roundType,
          options: plan.options,
          correctOptionIndex: plan.correctOptionIndex,
          durationSeconds: 20,
          announceWithVoice: false,
          copilotLog: log,
        );
        updatedRoom =
            (await Room.db.findById(session, room.id!)) ??
            room.copyWith(activeMode: 'blitz');
      }

      if (announceWithVoice && plan.voiceCue.isNotEmpty) {
        final narration = await GnaniVoiceService.synthesize(
          session,
          text: plan.voiceCue,
          languageCode: room.voiceLanguage,
          voiceName: room.voiceName,
        );
        await RoomService.broadcast(
          session,
          RoomEvent(
            type: 'voice_cue',
            roomCode: room.code,
            energyScore: updatedRoom.energyScore,
            voiceText: narration.text,
            voiceLanguage: narration.languageCode,
            voiceAudioBase64: narration.audioBase64,
            voiceProvider: narration.provider,
            copilotLog: log,
            emittedAt: DateTime.now().toUtc(),
          ),
        );
      }
    } else {
      await RoomService.broadcast(
        session,
        RoomEvent(
          type: 'copilot_action',
          roomCode: room.code,
          energyScore: room.energyScore,
          copilotLog: log,
          emittedAt: DateTime.now().toUtc(),
        ),
      );
    }

    return CopilotActionResult(
      log: log,
      launchedRound: launchedRound,
      updatedRoom: updatedRoom,
    );
  }

  static _StagePlan _planDeterministic({
    required String goal,
    required Room room,
    required int participantCount,
    required int roundsCount,
    required RoomParticipant? leader,
    required int leadGap,
  }) {
    final g = goal.toLowerCase();
    final leaderName = leader?.displayName ?? 'the crowd';

    if (g.contains('podium') ||
        g.contains('finale') ||
        g.contains('winner') ||
        g.contains('crown')) {
      return _StagePlan(
        actionType: 'podium_hype',
        roundType: 'poll',
        prompt: 'Spotlight Podium & Final Crowd Check',
        options: const ['Run It Back!', 'GG Everyone!'],
        correctOptionIndex: null,
        reasoning:
            'Observed $participantCount devices, ${room.energyScore} energy, and '
            '$roundsCount completed rounds. Switching all screens to Podium '
            'to spotlight $leaderName (${leader?.score ?? 0} pts).',
        voiceCue: leader != null
            ? 'Spotlight on the live podium! $leaderName leads the room with ${leader.score} points!'
            : 'Check out the live stage podium! Thanks for building together!',
        provider: 'Stage Director Agent (Telemetry Policy)',
      );
    }

    if (g.contains('poll') ||
        g.contains('vibe') ||
        g.contains('energy') ||
        room.energyScore < 15 && roundsCount == 0 && !g.contains('quiz')) {
      return _StagePlan(
        actionType: 'launch_poll',
        roundType: 'poll',
        prompt: g.contains('energy') || g.contains('vibe')
            ? 'Live Vibe Check: What fuels your late-night hackathon sprint?'
            : 'AI Stage Check: Which CrowdPulse capability impressed you most?',
        options: const [
          '60fps Multi-Device Pulse Wall',
          'Real-Time Blitz Quiz & Speed Bonus',
          'Agentic AI Stage Co-Pilot',
          'Multilingual Gnani Voice Cues',
        ],
        correctOptionIndex: null,
        reasoning:
            'Room energy is ${room.energyScore} across $participantCount devices. '
            'Launching an inclusive 20s live poll maximizes participation and drives collective energy.',
        voiceCue:
            'Time for a live crowd poll! Pick your favorite CrowdPulse feature on your phone right now.',
        provider: 'Stage Director Agent (Telemetry Policy)',
      );
    }

    // Topic-aware scored quiz templates
    if (g.contains('ai') || g.contains('agent')) {
      return _StagePlan(
        actionType: 'launch_quiz',
        roundType: 'quiz',
        prompt:
            'Agentic AI Challenge: How does CrowdPulse Co-Pilot pick each round?',
        options: const [
          'Observes live Postgres telemetry -> Plans -> Acts',
          'Picks random numbers without context',
          'Waits for manual CSV uploads',
          'Hardcodes static HTML alerts',
        ],
        correctOptionIndex: 0,
        reasoning:
            'Goal targets Agentic AI with $participantCount active devices '
            '(${leadGap == 0 ? "tight race" : "lead gap $leadGap pts"}). '
            'Launching a scored speed-bonus quiz to test real-time reflexes.',
        voiceCue:
            'Agentic AI Blitz Round is live! Answer fast to claim up to one hundred fifty speed-bonus points!',
        provider: 'Stage Director Agent (Telemetry Policy)',
      );
    }

    if (g.contains('cloud') || g.contains('security') || g.contains('secret')) {
      return _StagePlan(
        actionType: 'launch_quiz',
        roundType: 'quiz',
        prompt:
            'Security Blitz: How does Serverpod protect joinToken and API keys?',
        options: const [
          'serverOnly fields + Serverpod Cloud secrets',
          'Storing keys inside Flutter main.dart',
          'Exposing tokens in query strings',
          'Committing passwords.yaml to GitHub',
        ],
        correctOptionIndex: 0,
        reasoning:
            'Observed $roundsCount prior rounds and ${room.energyScore} room energy. '
            'Selected a security-focused quiz round to challenge players.',
        voiceCue:
            'Security Blitz is live! Lock in how Serverpod protects secrets and tokens.',
        provider: 'Stage Director Agent (Telemetry Policy)',
      );
    }

    final roundIndex = roundsCount % 2;
    if (roundIndex == 0) {
      return _StagePlan(
        actionType: 'launch_quiz',
        roundType: 'quiz',
        prompt:
            'Architecture Blitz: What keeps all phones synced in CrowdPulse?',
        options: const [
          'Serverpod WebSocket Stream<RoomEvent> + Postgres',
          'Polling the server every 30 seconds',
          'Refreshing the browser tab manually',
          'Local-only device memory',
        ],
        correctOptionIndex: 0,
        reasoning:
            'Observed $participantCount devices at ${room.energyScore} energy '
            '(rounds played: $roundsCount). Launching a high-energy Serverpod architecture quiz.',
        voiceCue:
            'New Blitz Quiz just dropped! Answer fast on your phone to climb the live podium!',
        provider: 'Stage Director Agent (Telemetry Policy)',
      );
    }

    return _StagePlan(
      actionType: 'launch_quiz',
      roundType: 'quiz',
      prompt:
          'Speed Tie-Breaker: Which engine powers CrowdPulse multilingual audio?',
      options: const [
        'Gnani Voice Timbre v3.0 via Cloud secrets',
        'Static MIDI ringtones',
        'Silent console logs only',
        'Manual MP3 email attachments',
      ],
      correctOptionIndex: 0,
      reasoning:
          'After $roundsCount rounds with $leaderName leading by $leadGap pts, '
          'launching a rapid tie-breaker quiz to shake up the podium.',
      voiceCue: leader != null
          ? '$leaderName leads by $leadGap points! Here comes a speed tie-breaker!'
          : 'Speed tie-breaker is live! Lock in your answer now!',
      provider: 'Stage Director Agent (Telemetry Policy)',
    );
  }

  static Future<_StagePlan?> _planWithGemini(
    Session session, {
    required String apiKey,
    required String goal,
    required String observedSummary,
    required Room room,
    required int roundsCount,
    String? leaderName,
  }) async {
    final httpClient = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6);
    try {
      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey',
      );
      final req = await httpClient.postUrl(uri);
      req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      req.write(
        jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text': _buildPlannerPrompt(
                    goal: goal,
                    observedSummary: observedSummary,
                    roomTitle: room.title,
                    roundsCount: roundsCount,
                    leaderName: leaderName,
                  ),
                },
              ],
            },
          ],
          'generationConfig': {
            'responseMimeType': 'application/json',
            'temperature': 0.5,
          },
        }),
      );
      final resp = await req.close().timeout(const Duration(seconds: 10));
      final body = await utf8.decodeStream(resp);
      if (resp.statusCode < 200 || resp.statusCode >= 300) {
        return null;
      }
      final parsed = jsonDecode(body) as Map<String, dynamic>;
      final candidates = parsed['candidates'] as List<dynamic>?;
      final text =
          candidates?.firstOrNull?['content']?['parts']?.firstOrNull?['text']
              as String?;
      if (text == null) return null;
      return _parsePlanJson(text, 'Gemini 2.5 Flash Agent');
    } catch (e) {
      session.log(
        'Gemini Co-Pilot fallback (${e.runtimeType})',
        level: LogLevel.warning,
      );
      return null;
    } finally {
      httpClient.close(force: true);
    }
  }

  static Future<_StagePlan?> _planWithOpenAi(
    Session session, {
    required String apiKey,
    required String goal,
    required String observedSummary,
    required Room room,
    required int roundsCount,
    String? leaderName,
  }) async {
    final httpClient = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6);
    try {
      final uri = Uri.parse('https://api.openai.com/v1/chat/completions');
      final req = await httpClient.postUrl(uri);
      req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $apiKey');
      req.write(
        jsonEncode({
          'model': 'gpt-4o-mini',
          'response_format': {'type': 'json_object'},
          'messages': [
            {
              'role': 'user',
              'content': _buildPlannerPrompt(
                goal: goal,
                observedSummary: observedSummary,
                roomTitle: room.title,
                roundsCount: roundsCount,
                leaderName: leaderName,
              ),
            },
          ],
        }),
      );
      final resp = await req.close().timeout(const Duration(seconds: 10));
      final body = await utf8.decodeStream(resp);
      if (resp.statusCode < 200 || resp.statusCode >= 300) {
        return null;
      }
      final parsed = jsonDecode(body) as Map<String, dynamic>;
      final content =
          parsed['choices']?.firstOrNull?['message']?['content'] as String?;
      if (content == null) return null;
      return _parsePlanJson(content, 'OpenAI GPT-4o-mini Agent');
    } catch (e) {
      session.log(
        'OpenAI Co-Pilot fallback (${e.runtimeType})',
        level: LogLevel.warning,
      );
      return null;
    } finally {
      httpClient.close(force: true);
    }
  }

  static String _buildPlannerPrompt({
    required String goal,
    required String observedSummary,
    required String roomTitle,
    required int roundsCount,
    String? leaderName,
  }) {
    return '''
You are the CrowdPulse Autonomous Stage Director AI for room "$roomTitle".
Live PostgreSQL telemetry: $observedSummary
Completed rounds so far: $roundsCount. Current leader: ${leaderName ?? 'none'}.
Host goal: "$goal"

Return ONLY valid JSON with these exact keys:
{
  "actionType": "launch_quiz" | "launch_poll" | "podium_hype",
  "roundType": "quiz" | "poll",
  "prompt": "concise question under 120 chars",
  "options": ["opt1", "opt2", "opt3", "opt4"],
  "correctOptionIndex": 0 (integer 0..3 when roundType=="quiz", else null),
  "reasoning": "1-2 sentences citing telemetry and why you picked this action",
  "voiceCue": "1 short hype sentence under 160 chars for audio announcement"
}
''';
  }

  static _StagePlan? _parsePlanJson(String raw, String provider) {
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final actionType =
          (decoded['actionType'] as String?)?.trim() ?? 'launch_quiz';
      final roundType = (decoded['roundType'] as String?)?.trim() == 'poll'
          ? 'poll'
          : 'quiz';
      final prompt = (decoded['prompt'] as String?)?.trim() ?? '';
      final rawOpts = decoded['options'] as List<dynamic>? ?? [];
      final options = rawOpts
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .take(4)
          .toList();
      if (prompt.length < 3 || options.length < 2) return null;
      final correctRaw = decoded['correctOptionIndex'];
      int? correctIdx;
      if (roundType == 'quiz') {
        correctIdx = (correctRaw is num)
            ? correctRaw.toInt().clamp(0, options.length - 1)
            : 0;
      }
      final reasoning =
          (decoded['reasoning'] as String?)?.trim() ??
          'Planned from live room telemetry.';
      final voiceCue =
          (decoded['voiceCue'] as String?)?.trim() ??
          'New stage round is live now!';
      return _StagePlan(
        actionType:
            (actionType == 'podium_hype' ||
                actionType == 'launch_poll' ||
                actionType == 'launch_quiz')
            ? actionType
            : 'launch_quiz',
        roundType: roundType,
        prompt: prompt.length > 175 ? prompt.substring(0, 175) : prompt,
        options: options,
        correctOptionIndex: correctIdx,
        reasoning: reasoning,
        voiceCue: voiceCue.length > 260 ? voiceCue.substring(0, 260) : voiceCue,
        provider: provider,
      );
    } catch (_) {
      return null;
    }
  }
}
