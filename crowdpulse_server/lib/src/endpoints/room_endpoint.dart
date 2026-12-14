import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../services/gnani_voice_service.dart';
import '../services/room_service.dart';

/// Core real-time room, synchronized pulse canvas, and live blitz quiz/poll
/// endpoint for CrowdPulse (Track 01: Here, Together).
class RoomEndpoint extends Endpoint {
  /// Creates a new live room hosted by the currently authenticated user.
  Future<JoinRoomResponse> createRoom(
    Session session, {
    required String title,
    required String hostDisplayName,
    String? hostColorHex,
    String? voiceLanguage,
    String? voiceName,
  }) async {
    final hostUserId = RoomService.requireAuthenticatedUserId(session);
    final cleanTitle = title.trim();
    final cleanHostName = hostDisplayName.trim();

    if (cleanTitle.length < 2 || cleanTitle.length > 60) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Room title must be between 2 and 60 characters.',
      );
    }
    if (cleanHostName.isEmpty || cleanHostName.length > 28) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Host name must be between 1 and 28 characters.',
      );
    }

    final code = await RoomService.generateUniqueRoomCode(session);
    final joinToken = RoomService.generateToken();
    final colorHex = RoomService.sanitizeColor(hostColorHex);

    late Room createdRoom;
    late RoomParticipant hostParticipant;

    await session.db.transaction((tx) async {
      createdRoom = await Room.db.insertRow(
        session,
        Room(
          code: code,
          title: cleanTitle,
          hostUserId: hostUserId,
          hostName: cleanHostName,
          activeMode: 'canvas',
          energyScore: 0,
          isActive: true,
          voiceLanguage: GnaniVoiceService.normalizeLanguage(voiceLanguage),
          voiceName: GnaniVoiceService.normalizeVoice(voiceName),
        ),
        transaction: tx,
      );

      hostParticipant = await RoomParticipant.db.insertRow(
        session,
        RoomParticipant(
          roomId: createdRoom.id!,
          displayName: cleanHostName,
          colorHex: colorHex,
          userId: hostUserId,
          joinToken: joinToken,
          score: 0,
          pulseCount: 0,
          isHost: true,
        ),
        transaction: tx,
      );
    });

    final snapshot = await RoomService.buildRoomSnapshot(session, createdRoom);
    return JoinRoomResponse(
      room: createdRoom,
      participant: hostParticipant,
      joinToken: joinToken,
      snapshot: snapshot,
    );
  }

  /// Lists rooms hosted by the signed-in user.
  Future<List<Room>> listMyHostedRooms(Session session) async {
    final hostUserId = RoomService.requireAuthenticatedUserId(session);
    return Room.db.find(
      session,
      where: (t) => t.hostUserId.equals(hostUserId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 20,
    );
  }

  /// Re-enters an existing room as its verified host.
  Future<JoinRoomResponse> rejoinAsHost(
    Session session,
    String roomCode,
  ) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    var hostParticipant = await RoomParticipant.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.isHost.equals(true),
    );

    if (hostParticipant == null || hostParticipant.joinToken == null) {
      final token = RoomService.generateToken();
      hostParticipant = await RoomParticipant.db.insertRow(
        session,
        RoomParticipant(
          roomId: room.id!,
          displayName: room.hostName,
          colorHex: '#FF4D2D',
          userId: room.hostUserId,
          joinToken: token,
          isHost: true,
        ),
      );
    }

    final snapshot = await RoomService.buildRoomSnapshot(session, room);
    return JoinRoomResponse(
      room: room,
      participant: hostParticipant,
      joinToken: hostParticipant.joinToken!,
      snapshot: snapshot,
    );
  }

  /// Joins an active room via its 6-character code, issuing a per-device
  /// participant token verified server-side on every subsequent action.
  Future<JoinRoomResponse> joinRoom(
    Session session, {
    required String roomCode,
    required String displayName,
    String? colorHex,
  }) async {
    final room = await RoomService.requireRoom(session, roomCode);
    if (!room.isActive) {
      throw CrowdPulseException(
        code: 'room_closed',
        message:
            'Room ${room.code} has ended and is no longer accepting joins.',
      );
    }

    final cleanName = displayName.trim();
    if (cleanName.isEmpty || cleanName.length > 28) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Display name must be between 1 and 28 characters.',
      );
    }

    final joinToken = RoomService.generateToken();
    final safeColor = RoomService.sanitizeColor(
      colorHex,
      fallback: '#1BE7FF',
    );
    final authUserId = session.authenticated?.authUserId.toString();

    final participant = await RoomParticipant.db.insertRow(
      session,
      RoomParticipant(
        roomId: room.id!,
        displayName: cleanName,
        colorHex: safeColor,
        userId: authUserId,
        joinToken: joinToken,
        score: 0,
        pulseCount: 0,
        isHost: false,
      ),
    );

    final leaderboard = await RoomService.loadLeaderboard(session, room.id!);
    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'participant_joined',
        roomCode: room.code,
        energyScore: room.energyScore,
        participant: participant,
        participants: leaderboard,
        activeMode: room.activeMode,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    final snapshot = await RoomService.buildRoomSnapshot(session, room);
    return JoinRoomResponse(
      room: room,
      participant: participant,
      joinToken: joinToken,
      snapshot: snapshot,
    );
  }

  /// Fetches a safe snapshot of the room state (no tokens or secrets).
  Future<RoomSnapshot> getRoomSnapshot(
    Session session,
    String roomCode,
  ) async {
    final room = await RoomService.requireRoom(session, roomCode);
    return RoomService.buildRoomSnapshot(session, room);
  }

  /// Streams live room events over a managed Serverpod WebSocket.
  Stream<RoomEvent> watchRoom(
    Session session,
    String roomCode,
  ) async* {
    final room = await RoomService.requireRoom(session, roomCode);
    final channel = RoomService.channelForRoom(room.code);
    final liveStream = session.messages.createStream<RoomEvent>(channel);

    // Emit an immediate sync event so clients know the stream is live.
    final snapshot = await RoomService.buildRoomSnapshot(session, room);
    yield RoomEvent(
      type: 'snapshot',
      roomCode: room.code,
      energyScore: room.energyScore,
      participants: snapshot.participants,
      roundTally: snapshot.activeRound,
      activeMode: room.activeMode,
      emittedAt: DateTime.now().toUtc(),
    );

    await for (final event in liveStream) {
      yield event;
    }
  }

  /// Host-only: switches every connected phone's active stage tab in sync.
  Future<Room> setRoomMode(
    Session session, {
    required String roomCode,
    required String mode,
  }) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    final normalizedMode = mode.trim().toLowerCase();
    if (!RoomService.allowedModes.contains(normalizedMode)) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Unsupported stage mode "$mode".',
      );
    }

    final updated = await Room.db.updateRow(
      session,
      room.copyWith(activeMode: normalizedMode),
    );

    final leaderboard = await RoomService.loadLeaderboard(session, room.id!);
    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'mode_changed',
        roomCode: updated.code,
        energyScore: updated.energyScore,
        activeMode: updated.activeMode,
        participants: leaderboard,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    return updated;
  }

  /// Participant-authorized: sends a synchronized pulse ripple or canvas stroke.
  Future<PulseMark> sendPulseMark(
    Session session, {
    required String roomCode,
    required int participantId,
    required String joinToken,
    required String kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
  }) async {
    final (room, participant) = await RoomService.requireParticipant(
      session,
      roomCode: roomCode,
      participantId: participantId,
      joinToken: joinToken,
    );

    final cleanKind = kind.trim().toLowerCase();
    if (!RoomService.allowedPulseKinds.contains(cleanKind)) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Unsupported pulse kind "$kind".',
      );
    }

    double clampCoord(double v) =>
        v.isNaN || v.isInfinite ? 0.5 : (v < 0.0 ? 0.0 : (v > 1.0 ? 1.0 : v));

    final safeX = clampCoord(x);
    final safeY = clampCoord(y);
    final safeEndX = endX != null ? clampCoord(endX) : null;
    final safeEndY = endY != null ? clampCoord(endY) : null;

    final energyBoost = cleanKind == 'boost'
        ? 5
        : (cleanKind == 'stroke' ? 1 : 2);

    late PulseMark createdMark;
    late Room updatedRoom;

    await session.db.transaction((tx) async {
      createdMark = await PulseMark.db.insertRow(
        session,
        PulseMark(
          roomId: room.id!,
          participantId: participant.id!,
          participantName: participant.displayName,
          colorHex: participant.colorHex,
          kind: cleanKind,
          x: safeX,
          y: safeY,
          endX: safeEndX,
          endY: safeEndY,
        ),
        transaction: tx,
      );

      await RoomParticipant.db.updateRow(
        session,
        participant.copyWith(pulseCount: participant.pulseCount + 1),
        transaction: tx,
      );

      updatedRoom = await Room.db.updateRow(
        session,
        room.copyWith(energyScore: room.energyScore + energyBoost),
        transaction: tx,
      );
    });

    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'pulse_mark',
        roomCode: updatedRoom.code,
        energyScore: updatedRoom.energyScore,
        pulseMark: createdMark,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    return createdMark;
  }

  /// Host-only: clears the shared collaborative pulse canvas.
  Future<void> clearCanvas(
    Session session,
    String roomCode,
  ) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    await PulseMark.db.deleteWhere(
      session,
      where: (t) => t.roomId.equals(room.id!),
    );

    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'canvas_cleared',
        roomCode: room.code,
        energyScore: room.energyScore,
        emittedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Host-only: starts a synchronized live quiz or crowd poll round.
  Future<RoundTally> startRound(
    Session session, {
    required String roomCode,
    required String prompt,
    required String roundType,
    required List<String> options,
    int? correctOptionIndex,
    int durationSeconds = 20,
    bool announceWithVoice = false,
  }) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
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
    if (!RoomService.allowedRoundTypes.contains(cleanType)) {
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
      // Close any previously active rounds in this room.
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

    final tally = await RoomService.buildRoundTally(session, createdRound);
    final leaderboard = await RoomService.loadLeaderboard(session, room.id!);

    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'round_started',
        roomCode: room.code,
        energyScore: room.energyScore,
        activeMode: 'blitz',
        roundTally: tally,
        participants: leaderboard,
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
      await RoomService.broadcast(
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

  /// Participant-authorized: submits a single vote/answer for an active round.
  Future<RoundTally> submitVote(
    Session session, {
    required String roomCode,
    required int roundId,
    required int participantId,
    required String joinToken,
    required int optionIndex,
  }) async {
    final (room, participant) = await RoomService.requireParticipant(
      session,
      roomCode: roomCode,
      participantId: participantId,
      joinToken: joinToken,
    );

    final round = await RoomRound.db.findById(session, roundId);
    if (round == null || round.roomId != room.id) {
      throw CrowdPulseException(
        code: 'not_found',
        message: 'Round not found in room ${room.code}.',
      );
    }
    if (round.status != 'active') {
      throw CrowdPulseException(
        code: 'round_closed',
        message: 'Voting for this round is already closed.',
      );
    }

    final now = DateTime.now().toUtc();
    if (now.isAfter(round.endsAt.add(const Duration(seconds: 2)))) {
      throw CrowdPulseException(
        code: 'round_closed',
        message: 'Time is up for this round.',
      );
    }

    final options = RoomService.decodeOptions(round.optionsJson);
    if (optionIndex < 0 || optionIndex >= options.length) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Selected option is out of bounds.',
      );
    }

    final existingVote = await RoundVote.db.findFirstRow(
      session,
      where: (t) =>
          t.roundId.equals(round.id!) & t.participantId.equals(participant.id!),
    );
    if (existingVote != null) {
      throw CrowdPulseException(
        code: 'already_voted',
        message: 'You already locked in your answer for this round.',
      );
    }

    int pointsAwarded = 0;
    if (round.roundType == 'poll') {
      pointsAwarded = 15;
    } else if (round.correctOptionIndex == optionIndex) {
      final remainingMs = round.endsAt.difference(now).inMilliseconds;
      final totalMs = round.durationSeconds * 1000;
      final ratio = totalMs > 0 ? (remainingMs / totalMs).clamp(0.0, 1.0) : 0.0;
      pointsAwarded = 100 + (ratio * 50).round();
    }

    await session.db.transaction((tx) async {
      await RoundVote.db.insertRow(
        session,
        RoundVote(
          roundId: round.id!,
          participantId: participant.id!,
          optionIndex: optionIndex,
          pointsAwarded: pointsAwarded,
        ),
        transaction: tx,
      );

      if (pointsAwarded > 0) {
        await RoomParticipant.db.updateRow(
          session,
          participant.copyWith(score: participant.score + pointsAwarded),
          transaction: tx,
        );
      }

      await Room.db.updateRow(
        session,
        room.copyWith(energyScore: room.energyScore + 4),
        transaction: tx,
      );
    });

    final tally = await RoomService.buildRoundTally(session, round);
    final updatedRoom = await Room.db.findById(session, room.id!);

    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'vote_updated',
        roomCode: room.code,
        energyScore: updatedRoom?.energyScore ?? room.energyScore,
        roundTally: tally,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    return tally;
  }

  /// Host-only: reveals the answer and streams updated leaderboard scores.
  Future<RoundTally> revealRound(
    Session session, {
    required String roomCode,
    required int roundId,
  }) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    final round = await RoomRound.db.findById(session, roundId);
    if (round == null || round.roomId != room.id) {
      throw CrowdPulseException(
        code: 'not_found',
        message: 'Round not found in room ${room.code}.',
      );
    }

    final revealedRound = await RoomRound.db.updateRow(
      session,
      round.copyWith(status: 'revealed'),
    );

    final tally = await RoomService.buildRoundTally(session, revealedRound);
    final leaderboard = await RoomService.loadLeaderboard(session, room.id!);

    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'round_revealed',
        roomCode: room.code,
        energyScore: room.energyScore,
        roundTally: tally,
        participants: leaderboard,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    return tally;
  }

  /// Host-only: closes the room and locks final podium standings.
  Future<Room> closeRoom(
    Session session,
    String roomCode,
  ) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    final closed = await Room.db.updateRow(
      session,
      room.copyWith(isActive: false, activeMode: 'podium'),
    );

    final leaderboard = await RoomService.loadLeaderboard(session, room.id!);
    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'room_closed',
        roomCode: closed.code,
        energyScore: closed.energyScore,
        activeMode: 'podium',
        participants: leaderboard,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    return closed;
  }
}
