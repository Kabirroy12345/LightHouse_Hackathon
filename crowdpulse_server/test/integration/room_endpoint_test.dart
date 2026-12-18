import 'dart:async';

import 'package:crowdpulse_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

Future<RoomEvent> _waitForEventType(
  List<RoomEvent> events,
  String expectedType, {
  Duration timeout = const Duration(seconds: 5),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    final match = events.where((e) => e.type == expectedType);
    if (match.isNotEmpty) {
      return match.last;
    }
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
  throw TimeoutException(
    'Timed out waiting for RoomEvent("$expectedType"). '
    'Received: ${events.map((e) => e.type).toList()}',
  );
}

void main() {
  withServerpod(
    'Given CrowdPulse room and voice endpoints',
    (sessionBuilder, endpoints) {
      final hostSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          '11111111-1111-4111-8111-111111111111',
          {},
        ),
      );
      final otherAuthedSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          '22222222-2222-4222-8222-222222222222',
          {},
        ),
      );
      final guestSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.unauthenticated(),
      );

      test(
        'when unauthenticated user tries to create a room then throws unauthorized',
        () async {
          await expectLater(
            endpoints.room.createRoom(
              guestSession,
              title: 'Demo Hall',
              hostDisplayName: 'Guest',
            ),
            throwsA(
              isA<CrowdPulseException>().having(
                (e) => e.code,
                'code',
                'unauthorized',
              ),
            ),
          );
        },
      );

      test(
        'when host creates room and guest joins then stream syncs pulse, quiz scoring, and authorization',
        () async {
          final created = await endpoints.room.createRoom(
            hostSession,
            title: 'LightHouse Live Stage',
            hostDisplayName: 'Host Kabir',
            hostColorHex: '#FF4D2D',
            voiceLanguage: 'en-IN',
            voiceName: 'Shivani',
          );

          expect(created.room.code, hasLength(6));
          expect(created.participant.isHost, isTrue);
          expect(created.joinToken, isNotEmpty);

          // Subscribe to the real-time room stream on Device 1 (Host).
          final events = <RoomEvent>[];
          final sub = endpoints.room
              .watchRoom(hostSession, created.room.code)
              .listen(events.add);

          await _waitForEventType(events, 'snapshot');

          // Device 2 joins via the 6-character code.
          final guestJoined = await endpoints.room.joinRoom(
            guestSession,
            roomCode: created.room.code,
            displayName: 'Phone Two',
            colorHex: '#1BE7FF',
          );
          await _waitForEventType(events, 'participant_joined');

          expect(guestJoined.participant.isHost, isFalse);

          // Non-host cannot run host-only commands.
          await expectLater(
            endpoints.room.setRoomMode(
              otherAuthedSession,
              roomCode: created.room.code,
              mode: 'podium',
            ),
            throwsA(
              isA<CrowdPulseException>().having(
                (e) => e.code,
                'code',
                'unauthorized',
              ),
            ),
          );

          // Invalid participant token cannot inject pulses.
          await expectLater(
            endpoints.room.sendPulseMark(
              guestSession,
              roomCode: created.room.code,
              participantId: guestJoined.participant.id!,
              joinToken: 'forged-token',
              kind: 'ripple',
              x: 0.5,
              y: 0.5,
            ),
            throwsA(
              isA<CrowdPulseException>().having(
                (e) => e.code,
                'code',
                'unauthorized',
              ),
            ),
          );

          // Valid guest sends a pulse ripple -> streams to host & boosts room energy.
          final mark = await endpoints.room.sendPulseMark(
            guestSession,
            roomCode: created.room.code,
            participantId: guestJoined.participant.id!,
            joinToken: guestJoined.joinToken,
            kind: 'boost',
            x: 0.42,
            y: 0.68,
          );
          await _waitForEventType(events, 'pulse_mark');

          expect(mark.kind, 'boost');

          // Host launches a live Quiz Blitz round.
          final round = await endpoints.room.startRound(
            hostSession,
            roomCode: created.room.code,
            prompt: 'Which database powers Serverpod rooms?',
            roundType: 'quiz',
            options: ['PostgreSQL', 'Flat CSV', 'LocalStorage'],
            correctOptionIndex: 0,
            durationSeconds: 30,
            announceWithVoice: false,
          );
          await _waitForEventType(events, 'round_started');

          // Correct answer must stay masked while voting is open!
          expect(round.correctOptionIndex, isNull);

          // Guest votes for PostgreSQL -> earns speed-bonus points.
          final afterVote = await endpoints.room.submitVote(
            guestSession,
            roomCode: created.room.code,
            roundId: round.roundId,
            participantId: guestJoined.participant.id!,
            joinToken: guestJoined.joinToken,
            optionIndex: 0,
          );
          await _waitForEventType(events, 'vote_updated');

          expect(afterVote.totalVotes, 1);
          expect(afterVote.counts, [1, 0, 0]);
          expect(afterVote.correctOptionIndex, isNull);

          // Double voting is rejected.
          await expectLater(
            endpoints.room.submitVote(
              guestSession,
              roomCode: created.room.code,
              roundId: round.roundId,
              participantId: guestJoined.participant.id!,
              joinToken: guestJoined.joinToken,
              optionIndex: 1,
            ),
            throwsA(
              isA<CrowdPulseException>().having(
                (e) => e.code,
                'code',
                'already_voted',
              ),
            ),
          );

          // Host reveals the answer -> correct index is unmasked & leaderboard updates.
          final revealed = await endpoints.room.revealRound(
            hostSession,
            roomCode: created.room.code,
            roundId: round.roundId,
          );
          await _waitForEventType(events, 'round_revealed');

          expect(revealed.status, 'revealed');
          expect(revealed.correctOptionIndex, 0);

          final snapshot = await endpoints.room.getRoomSnapshot(
            guestSession,
            created.room.code,
          );
          expect(snapshot.room.energyScore, greaterThanOrEqualTo(9));
          final topPlayer = snapshot.participants.first;
          expect(topPlayer.displayName, 'Phone Two');
          expect(topPlayer.score, greaterThanOrEqualTo(100));

          // Voice endpoint status + graceful fallback broadcast.
          final voiceStatus = await endpoints.voice.getVoiceStatus(
            guestSession,
          );
          expect(voiceStatus.supportedLanguages, contains('en-IN'));
          expect(voiceStatus.supportedVoices, contains('Shivani'));

          final narration = await endpoints.voice.narrateToRoom(
            hostSession,
            roomCode: created.room.code,
            text: 'Round complete! Phone Two takes the lead!',
          );
          await _waitForEventType(events, 'voice_cue');

          expect(narration.usedFallback, isTrue);

          // Agentic AI Stage Co-Pilot: non-host rejected, host runs Observe -> Reason -> Act.
          await expectLater(
            endpoints.copilot.runStageCopilot(
              otherAuthedSession,
              roomCode: created.room.code,
              goalPrompt: 'Run an Agentic AI quiz',
              autoExecute: true,
              announceWithVoice: true,
            ),
            throwsA(
              isA<CrowdPulseException>().having(
                (e) => e.code,
                'code',
                'unauthorized',
              ),
            ),
          );

          final copilotResult = await endpoints.copilot.runStageCopilot(
            hostSession,
            roomCode: created.room.code,
            goalPrompt: 'Run an Agentic AI quiz',
            autoExecute: true,
            announceWithVoice: true,
          );
          await _waitForEventType(events, 'round_started');

          expect(copilotResult.log.actionType, 'launch_quiz');
          expect(
            copilotResult.log.toolsUsed,
            contains('db.observeLeaderboard'),
          );
          expect(copilotResult.launchedRound, isNotNull);
          expect(copilotResult.launchedRound!.correctOptionIndex, isNull);

          final logs = await endpoints.copilot.getCopilotLogs(
            guestSession,
            created.room.code,
          );
          expect(logs, hasLength(1));

          // Host closes the room -> streams room_closed.
          final closed = await endpoints.room.closeRoom(
            hostSession,
            created.room.code,
          );
          await _waitForEventType(events, 'room_closed');
          expect(closed.isActive, isFalse);

          await sub.cancel();
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
