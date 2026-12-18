import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'gnani_voice_service.dart';
import 'stage_copilot_service.dart';

class RoomService {
  static final Random _secureRandom = Random.secure();
  static const String _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  static const Set<String> allowedModes = {'canvas', 'blitz', 'podium'};
  static const Set<String> allowedPulseKinds = {
    'ripple',
    'spark',
    'clap',
    'boost',
    'stroke',
  };
  static const Set<String> allowedRoundTypes = {'quiz', 'poll'};

  static final RegExp _hexColorPattern = RegExp(r'^#[0-9A-Fa-f]{6}$');

  static String channelForRoom(String roomCode) =>
      'crowdpulse-room-${normalizeCode(roomCode)}';

  static String normalizeCode(String raw) =>
      raw.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  static String sanitizeColor(String? raw, {String fallback = '#FF4D2D'}) {
    final trimmed = raw?.trim() ?? '';
    if (_hexColorPattern.hasMatch(trimmed)) {
      return trimmed.toUpperCase();
    }
    return fallback;
  }

  static String generateToken() {
    final bytes = List<int>.generate(32, (_) => _secureRandom.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static Future<String> generateUniqueRoomCode(Session session) async {
    for (var attempt = 0; attempt < 25; attempt++) {
      final code = List<String>.generate(
        6,
        (_) => _codeAlphabet[_secureRandom.nextInt(_codeAlphabet.length)],
      ).join();
      final existing = await Room.db.findFirstRow(
        session,
        where: (t) => t.code.equals(code),
      );
      if (existing == null) {
        return code;
      }
    }
    throw CrowdPulseException(
      code: 'server_error',
      message: 'Could not allocate a unique room code. Please try again.',
    );
  }

  static String requireAuthenticatedUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw CrowdPulseException(
        code: 'unauthorized',
        message: 'Please sign in first to host or manage a room.',
      );
    }
    return authInfo.authUserId.toString();
  }

  static Future<Room> requireRoom(Session session, String roomCode) async {
    final normalized = normalizeCode(roomCode);
    if (normalized.length != 6) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Room code must be 6 characters long.',
      );
    }
    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalized),
    );
    if (room == null) {
      throw CrowdPulseException(
        code: 'not_found',
        message: 'Room $normalized was not found. Double-check the code.',
      );
    }
    return room;
  }

  static Future<Room> requireAuthenticatedHost(
    Session session,
    String roomCode,
  ) async {
    final userId = requireAuthenticatedUserId(session);
    final room = await requireRoom(session, roomCode);
    if (room.hostUserId != userId) {
      throw CrowdPulseException(
        code: 'unauthorized',
        message: 'Only the room host can perform this action.',
      );
    }
    return room;
  }

  static Future<(Room, RoomParticipant)> requireParticipant(
    Session session, {
    required String roomCode,
    required int participantId,
    required String joinToken,
  }) async {
    final room = await requireRoom(session, roomCode);
    if (!room.isActive) {
      throw CrowdPulseException(
        code: 'room_closed',
        message: 'This room has already ended.',
      );
    }
    final participant = await RoomParticipant.db.findById(
      session,
      participantId,
    );
    if (participant == null ||
        participant.roomId != room.id ||
        participant.joinToken == null ||
        participant.joinToken != joinToken) {
      throw CrowdPulseException(
        code: 'unauthorized',
        message: 'Invalid participant session for this room. Rejoin the room.',
      );
    }
    return (room, participant);
  }

  static List<String> decodeOptions(String optionsJson) {
    final decoded = jsonDecode(optionsJson);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList();
    }
    return const [];
  }

  static Future<RoundTally> buildRoundTally(
    Session session,
    RoomRound round,
  ) async {
    final options = decodeOptions(round.optionsJson);
    final votes = await RoundVote.db.find(
      session,
      where: (t) => t.roundId.equals(round.id!),
    );
    final counts = List<int>.filled(options.length, 0);
    for (final vote in votes) {
      if (vote.optionIndex >= 0 && vote.optionIndex < counts.length) {
        counts[vote.optionIndex]++;
      }
    }
    return RoundTally(
      roundId: round.id!,
      prompt: round.prompt,
      roundType: round.roundType,
      options: options,
      counts: counts,
      totalVotes: votes.length,
      status: round.status,
      // Never leak the right answer to clients while voting is still open.
      correctOptionIndex: round.status == 'active'
          ? null
          : round.correctOptionIndex,
      durationSeconds: round.durationSeconds,
      startedAt: round.startedAt,
      endsAt: round.endsAt,
      serverNow: DateTime.now().toUtc(),
    );
  }

  static Future<List<RoomParticipant>> loadLeaderboard(
    Session session,
    int roomId,
  ) async {
    return RoomParticipant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderByList: (t) => [
        t.score.desc(),
        t.pulseCount.desc(),
        t.joinedAt.asc(),
      ],
    );
  }

  static Future<RoomSnapshot> buildRoomSnapshot(
    Session session,
    Room room,
  ) async {
    final roomId = room.id!;
    final participants = await loadLeaderboard(session, roomId);
    final rounds = await RoomRound.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.startedAt.desc(),
    );

    RoundTally? activeRound;
    if (rounds.isNotEmpty) {
      final latest = rounds.first;
      if (latest.status == 'active' || latest.status == 'revealed') {
        activeRound = await buildRoundTally(session, latest);
      }
    }

    final recentMarksDesc = await PulseMark.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 120,
    );

    final copilotLogsDesc = await CopilotLog.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );

    return RoomSnapshot(
      room: room,
      participants: participants,
      activeRound: activeRound,
      recentMarks: recentMarksDesc.reversed.toList(),
      pastRoundCount: rounds.length,
      gnaniConfigured: GnaniVoiceService.isConfigured(session),
      aiConfigured: StageCopilotService.isLlmConfigured(session),
      recentCopilotLogs: copilotLogsDesc,
    );
  }

  /// Validates, persists, and broadcasts a new Blitz Quiz or Poll round.
  static Future<RoundTally> launchRound(
    Session session, {
    required Room room,
    required String prompt,
    required String roundType,
    required List<String> options,
    int? correctOptionIndex,
    int durationSeconds = 20,
    bool announceWithVoice = false,
    CopilotLog? copilotLog,
  }) async {
    if (!room.isActive) {
      throw CrowdPulseException(
        code: 'room_closed',
        message: 'Cannot start a round in a closed room.',
      );
    }

    final cleanPrompt = prompt.trim();
    if (cleanPrompt.length < 3 || cleanPrompt.length > 180) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Prompt must be between 3 and 180 characters.',
      );
    }

    final cleanType = roundType.trim().toLowerCase();
    if (!allowedRoundTypes.contains(cleanType)) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Round type must be either "quiz" or "poll".',
      );
    }

    final cleanOptions = options
        .map((o) => o.trim())
        .where((o) => o.isNotEmpty)
        .toList();
    if (cleanOptions.length < 2 || cleanOptions.length > 4) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Provide between 2 and 4 non-empty options.',
      );
    }

    if (cleanType == 'quiz') {
      if (correctOptionIndex == null ||
          correctOptionIndex < 0 ||
          correctOptionIndex >= cleanOptions.length) {
        throw CrowdPulseException(
          code: 'invalid_input',
          message: 'Quiz rounds require a valid correct option index.',
        );
      }
    }

    final clampedDuration = durationSeconds < 8
        ? 8
        : (durationSeconds > 120 ? 120 : durationSeconds);
    final now = DateTime.now().toUtc();
    final endsAt = now.add(Duration(seconds: clampedDuration));

    late RoomRound createdRound;

    await session.db.transaction((tx) async {
      final openRounds = await RoomRound.db.find(
        session,
        where: (t) => t.roomId.equals(room.id!) & t.status.equals('active'),
        transaction: tx,
      );
      for (final old in openRounds) {
        await RoomRound.db.updateRow(
          session,
          old.copyWith(status: 'closed'),
          transaction: tx,
        );
      }

      createdRound = await RoomRound.db.insertRow(
        session,
        RoomRound(
          roomId: room.id!,
          prompt: cleanPrompt,
          roundType: cleanType,
          optionsJson: jsonEncode(cleanOptions),
          correctOptionIndex: cleanType == 'quiz' ? correctOptionIndex : null,
          status: 'active',
          durationSeconds: clampedDuration,
          startedAt: now,
          endsAt: endsAt,
        ),
        transaction: tx,
      );

      await Room.db.updateRow(
        session,
        room.copyWith(activeMode: 'blitz'),
        transaction: tx,
      );
    });

    final tally = await buildRoundTally(session, createdRound);
    final leaderboard = await loadLeaderboard(session, room.id!);

    await broadcast(
      session,
      RoomEvent(
        type: 'round_started',
        roomCode: room.code,
        energyScore: room.energyScore,
        activeMode: 'blitz',
        roundTally: tally,
        participants: leaderboard,
        copilotLog: copilotLog,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    if (announceWithVoice) {
      final narration = await GnaniVoiceService.synthesize(
        session,
        text: cleanPrompt,
        languageCode: room.voiceLanguage,
        voiceName: room.voiceName,
      );
      await broadcast(
        session,
        RoomEvent(
          type: 'voice_cue',
          roomCode: room.code,
          voiceText: narration.text,
          voiceLanguage: narration.languageCode,
          voiceAudioBase64: narration.audioBase64,
          voiceProvider: narration.provider,
          emittedAt: DateTime.now().toUtc(),
        ),
      );
    }

    return tally;
  }

  static Future<void> broadcast(Session session, RoomEvent event) async {
    await session.messages.postMessage(
      channelForRoom(event.roomCode),
      event,
    );
  }
}
