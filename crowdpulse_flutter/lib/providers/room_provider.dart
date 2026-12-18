import 'dart:async';

import 'package:crowdpulse_client/crowdpulse_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../client.dart';
import '../core/audio_player.dart';
import 'auth_provider.dart';

class RoomSessionState {
  const RoomSessionState({
    this.room,
    this.me,
    this.joinToken,
    this.participants = const [],
    this.activeRound,
    this.marks = const [],
    this.pastRoundCount = 0,
    this.gnaniConfigured = false,
    this.aiConfigured = false,
    this.copilotLogs = const [],
    this.isCopilotRunning = false,
    this.myVotedRoundId,
    this.myVotedOptionIndex,
    this.isLoading = false,
    this.isSubmitting = false,
    this.isStreamLive = false,
    this.soundEnabled = true,
    this.superPulseCount = 0,
    this.lastVoiceText,
    this.lastVoiceProvider,
    this.errorMessage,
  });

  final Room? room;
  final RoomParticipant? me;
  final String? joinToken;
  final List<RoomParticipant> participants;
  final RoundTally? activeRound;
  final List<PulseMark> marks;
  final int pastRoundCount;
  final bool gnaniConfigured;
  final bool aiConfigured;
  final List<CopilotLog> copilotLogs;
  final bool isCopilotRunning;
  final int? myVotedRoundId;
  final int? myVotedOptionIndex;
  final bool isLoading;
  final bool isSubmitting;
  final bool isStreamLive;
  final bool soundEnabled;
  final int superPulseCount;
  final String? lastVoiceText;
  final String? lastVoiceProvider;
  final String? errorMessage;

  bool get inRoom => room != null && me != null && joinToken != null;
  bool get isHost => me?.isHost ?? false;

  int? get currentVoteIndex =>
      activeRound != null && myVotedRoundId == activeRound!.roundId
      ? myVotedOptionIndex
      : null;

  RoomSessionState copyWith({
    Room? room,
    RoomParticipant? me,
    String? joinToken,
    List<RoomParticipant>? participants,
    RoundTally? activeRound,
    bool clearActiveRound = false,
    List<PulseMark>? marks,
    int? pastRoundCount,
    bool? gnaniConfigured,
    bool? aiConfigured,
    List<CopilotLog>? copilotLogs,
    bool? isCopilotRunning,
    int? myVotedRoundId,
    int? myVotedOptionIndex,
    bool clearVote = false,
    bool? isLoading,
    bool? isSubmitting,
    bool? isStreamLive,
    bool? soundEnabled,
    int? superPulseCount,
    String? lastVoiceText,
    String? lastVoiceProvider,
    bool clearVoiceBanner = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RoomSessionState(
      room: room ?? this.room,
      me: me ?? this.me,
      joinToken: joinToken ?? this.joinToken,
      participants: participants ?? this.participants,
      activeRound: clearActiveRound ? null : (activeRound ?? this.activeRound),
      marks: marks ?? this.marks,
      pastRoundCount: pastRoundCount ?? this.pastRoundCount,
      gnaniConfigured: gnaniConfigured ?? this.gnaniConfigured,
      aiConfigured: aiConfigured ?? this.aiConfigured,
      copilotLogs: copilotLogs ?? this.copilotLogs,
      isCopilotRunning: isCopilotRunning ?? this.isCopilotRunning,
      myVotedRoundId: clearVote
          ? null
          : (myVotedRoundId ?? this.myVotedRoundId),
      myVotedOptionIndex: clearVote
          ? null
          : (myVotedOptionIndex ?? this.myVotedOptionIndex),
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isStreamLive: isStreamLive ?? this.isStreamLive,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      superPulseCount: superPulseCount ?? this.superPulseCount,
      lastVoiceText: clearVoiceBanner
          ? null
          : (lastVoiceText ?? this.lastVoiceText),
      lastVoiceProvider: clearVoiceBanner
          ? null
          : (lastVoiceProvider ?? this.lastVoiceProvider),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class RoomController extends Notifier<RoomSessionState> {
  StreamSubscription<RoomEvent>? _streamSub;
  Timer? _reconnectTimer;
  Timer? _voiceBannerTimer;
  DateTime _lastStrokeSentAt = DateTime.fromMillisecondsSinceEpoch(0);
  int _reconnectAttempts = 0;

  @override
  RoomSessionState build() {
    ref.onDispose(_teardownStream);
    return const RoomSessionState();
  }

  Future<bool> createRoom({
    required String title,
    required String hostDisplayName,
    required String hostColorHex,
    String voiceLanguage = 'en-IN',
    String voiceName = 'Shivani',
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final res = await client.room.createRoom(
        title: title,
        hostDisplayName: hostDisplayName,
        hostColorHex: hostColorHex,
        voiceLanguage: voiceLanguage,
        voiceName: voiceName,
      );
      _enterRoom(res);
      ref.read(authLobbyProvider.notifier).refreshHostedRooms();
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: _friendlyError(e));
      return false;
    }
  }

  Future<bool> rejoinAsHost(String roomCode) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final res = await client.room.rejoinAsHost(roomCode);
      _enterRoom(res);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: _friendlyError(e));
      return false;
    }
  }

  Future<bool> joinRoom({
    required String roomCode,
    required String displayName,
    required String colorHex,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final res = await client.room.joinRoom(
        roomCode: roomCode,
        displayName: displayName,
        colorHex: colorHex,
      );
      _enterRoom(res);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: _friendlyError(e));
      return false;
    }
  }

  void _enterRoom(JoinRoomResponse res) {
    _teardownStream();
    final snap = res.snapshot;
    state = RoomSessionState(
      room: res.room,
      me: res.participant,
      joinToken: res.joinToken,
      participants: snap.participants,
      activeRound: snap.activeRound,
      marks: snap.recentMarks,
      pastRoundCount: snap.pastRoundCount,
      gnaniConfigured: snap.gnaniConfigured,
      aiConfigured: snap.aiConfigured,
      copilotLogs: snap.recentCopilotLogs ?? const [],
      soundEnabled: state.soundEnabled,
      isLoading: false,
      isStreamLive: false,
    );
    _connectStream(res.room.code);
  }

  void _connectStream(String roomCode) {
    _streamSub?.cancel();
    _reconnectTimer?.cancel();

    try {
      final stream = client.room.watchRoom(roomCode);
      _streamSub = stream.listen(
        _handleEvent,
        onError: (_) => _scheduleReconnect(roomCode),
        onDone: () => _scheduleReconnect(roomCode),
      );
    } catch (_) {
      _scheduleReconnect(roomCode);
    }
  }

  void _scheduleReconnect(String roomCode) {
    if (state.room?.code != roomCode) return;
    state = state.copyWith(isStreamLive: false);
    _reconnectTimer?.cancel();
    final delaySeconds = (_reconnectAttempts + 1).clamp(1, 6);
    _reconnectAttempts++;
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), () {
      if (state.room?.code == roomCode) {
        _connectStream(roomCode);
      }
    });
  }

  void _handleEvent(RoomEvent event) {
    _reconnectAttempts = 0;
    final currentRoom = state.room;
    if (currentRoom == null || currentRoom.code != event.roomCode) return;

    final prevEnergy = currentRoom.energyScore;
    final nextEnergy = event.energyScore ?? prevEnergy;
    final crossedMilestone = (nextEnergy ~/ 25) > (prevEnergy ~/ 25);

    var updatedRoom = currentRoom.copyWith(
      energyScore: nextEnergy,
      activeMode: event.activeMode ?? currentRoom.activeMode,
      isActive: event.type == 'room_closed' ? false : currentRoom.isActive,
    );

    final updatedParticipants = event.participants ?? state.participants;
    RoomParticipant? updatedMe = state.me;
    final currentMeId = updatedMe?.id;
    if (currentMeId != null && event.participants != null) {
      for (final p in event.participants!) {
        if (p.id == currentMeId) {
          updatedMe = p;
          break;
        }
      }
    }

    var updatedMarks = state.marks;
    if (event.type == 'pulse_mark' && event.pulseMark != null) {
      updatedMarks = [...state.marks, event.pulseMark!];
      if (updatedMarks.length > 160) {
        updatedMarks = updatedMarks.sublist(updatedMarks.length - 160);
      }
    } else if (event.type == 'canvas_cleared') {
      updatedMarks = const [];
    }

    final shouldClearVote =
        event.type == 'round_started' &&
        event.roundTally?.roundId != state.myVotedRoundId;

    var updatedLogs = state.copilotLogs;
    if (event.copilotLog != null &&
        !updatedLogs.any((l) => l.id == event.copilotLog!.id)) {
      updatedLogs = [event.copilotLog!, ...updatedLogs];
      if (updatedLogs.length > 10) {
        updatedLogs = updatedLogs.sublist(0, 10);
      }
    }

    var nextState = state.copyWith(
      room: updatedRoom,
      me: updatedMe,
      participants: updatedParticipants,
      activeRound: event.roundTally ?? state.activeRound,
      marks: updatedMarks,
      copilotLogs: updatedLogs,
      isStreamLive: true,
      clearVote: shouldClearVote,
      superPulseCount: crossedMilestone
          ? state.superPulseCount + 1
          : state.superPulseCount,
    );

    if (event.type == 'voice_cue' && event.voiceText != null) {
      nextState = nextState.copyWith(
        lastVoiceText: event.voiceText,
        lastVoiceProvider: event.voiceProvider ?? 'Voice Cue',
      );
      _voiceBannerTimer?.cancel();
      _voiceBannerTimer = Timer(const Duration(seconds: 7), () {
        if (state.room?.code == event.roomCode) {
          state = state.copyWith(clearVoiceBanner: true);
        }
      });

      if (state.soundEnabled) {
        unawaited(
          playVoiceCue(
            text: event.voiceText!,
            languageCode: event.voiceLanguage ?? updatedRoom.voiceLanguage,
            audioBase64: event.voiceAudioBase64,
          ),
        );
      }
    }

    state = nextState;
  }

  Future<void> refreshSnapshot() async {
    final code = state.room?.code;
    if (code == null) return;
    try {
      final snap = await client.room.getRoomSnapshot(code);
      state = state.copyWith(
        room: snap.room,
        participants: snap.participants,
        activeRound: snap.activeRound,
        marks: snap.recentMarks,
        pastRoundCount: snap.pastRoundCount,
        gnaniConfigured: snap.gnaniConfigured,
      );
    } catch (e) {
      state = state.copyWith(errorMessage: _friendlyError(e));
    }
  }

  Future<void> setRoomMode(String mode) async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return;
    try {
      final updated = await client.room.setRoomMode(
        roomCode: code,
        mode: mode,
      );
      state = state.copyWith(room: updated, clearError: true);
    } catch (e) {
      state = state.copyWith(errorMessage: _friendlyError(e));
    }
  }

  Future<void> sendPulseMark({
    required String kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
  }) async {
    final room = state.room;
    final me = state.me;
    final token = state.joinToken;
    if (room == null || me == null || token == null || !room.isActive) return;

    if (kind == 'stroke') {
      final now = DateTime.now();
      if (now.difference(_lastStrokeSentAt).inMilliseconds < 45) {
        return;
      }
      _lastStrokeSentAt = now;
    }

    try {
      await client.room.sendPulseMark(
        roomCode: room.code,
        participantId: me.id!,
        joinToken: token,
        kind: kind,
        x: x,
        y: y,
        endX: endX,
        endY: endY,
      );
    } catch (e) {
      state = state.copyWith(errorMessage: _friendlyError(e));
    }
  }

  Future<void> clearCanvas() async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return;
    try {
      await client.room.clearCanvas(code);
    } catch (e) {
      state = state.copyWith(errorMessage: _friendlyError(e));
    }
  }

  Future<bool> startRound({
    required String prompt,
    required String roundType,
    required List<String> options,
    int? correctOptionIndex,
    int durationSeconds = 20,
    bool announceWithVoice = false,
  }) async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return false;
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final tally = await client.room.startRound(
        roomCode: code,
        prompt: prompt,
        roundType: roundType,
        options: options,
        correctOptionIndex: correctOptionIndex,
        durationSeconds: durationSeconds,
        announceWithVoice: announceWithVoice,
      );
      state = state.copyWith(
        isSubmitting: false,
        activeRound: tally,
        clearVote: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: _friendlyError(e),
      );
      return false;
    }
  }

  Future<void> submitVote(int optionIndex) async {
    final room = state.room;
    final me = state.me;
    final token = state.joinToken;
    final round = state.activeRound;
    if (room == null || me == null || token == null || round == null) return;
    if (state.currentVoteIndex != null) return;

    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final tally = await client.room.submitVote(
        roomCode: room.code,
        roundId: round.roundId,
        participantId: me.id!,
        joinToken: token,
        optionIndex: optionIndex,
      );
      state = state.copyWith(
        isSubmitting: false,
        activeRound: tally,
        myVotedRoundId: round.roundId,
        myVotedOptionIndex: optionIndex,
      );
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: _friendlyError(e),
      );
    }
  }

  Future<void> revealActiveRound() async {
    final code = state.room?.code;
    final round = state.activeRound;
    if (code == null || round == null || !state.isHost) return;
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final tally = await client.room.revealRound(
        roomCode: code,
        roundId: round.roundId,
      );
      state = state.copyWith(isSubmitting: false, activeRound: tally);
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: _friendlyError(e),
      );
    }
  }

  Future<VoiceNarrationResult?> narrateToRoom(
    String text, {
    String? languageCode,
    String? voiceName,
  }) async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return null;
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final result = await client.voice.narrateToRoom(
        roomCode: code,
        text: text,
        languageCode: languageCode,
        voiceName: voiceName,
      );
      state = state.copyWith(isSubmitting: false);
      return result;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: _friendlyError(e),
      );
      return null;
    }
  }

  Future<void> updateVoiceConfig({
    required String languageCode,
    required String voiceName,
  }) async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return;
    try {
      final updated = await client.voice.updateRoomVoiceConfig(
        roomCode: code,
        languageCode: languageCode,
        voiceName: voiceName,
      );
      state = state.copyWith(room: updated, clearError: true);
    } catch (e) {
      state = state.copyWith(errorMessage: _friendlyError(e));
    }
  }

  Future<CopilotActionResult?> runStageCopilot({
    String? goalPrompt,
    bool autoExecute = true,
    bool announceWithVoice = true,
  }) async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return null;
    state = state.copyWith(isCopilotRunning: true, clearError: true);
    try {
      final result = await client.copilot.runStageCopilot(
        roomCode: code,
        goalPrompt: goalPrompt,
        autoExecute: autoExecute,
        announceWithVoice: announceWithVoice,
      );
      final updatedLogs = [
        result.log,
        ...state.copilotLogs.where((l) => l.id != result.log.id),
      ].take(10).toList();

      state = state.copyWith(
        isCopilotRunning: false,
        room: result.updatedRoom,
        activeRound: result.launchedRound ?? state.activeRound,
        copilotLogs: updatedLogs,
        clearVote: result.launchedRound != null,
      );
      return result;
    } catch (e) {
      state = state.copyWith(
        isCopilotRunning: false,
        errorMessage: _friendlyError(e),
      );
      return null;
    }
  }

  Future<void> closeRoom() async {
    final code = state.room?.code;
    if (code == null || !state.isHost) return;
    try {
      final closed = await client.room.closeRoom(code);
      state = state.copyWith(room: closed, clearError: true);
    } catch (e) {
      state = state.copyWith(errorMessage: _friendlyError(e));
    }
  }

  void toggleSound() {
    state = state.copyWith(soundEnabled: !state.soundEnabled);
  }

  void dismissError() {
    state = state.copyWith(clearError: true);
  }

  void leaveRoom() {
    _teardownStream();
    state = RoomSessionState(soundEnabled: state.soundEnabled);
  }

  void _teardownStream() {
    _streamSub?.cancel();
    _streamSub = null;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _voiceBannerTimer?.cancel();
    _voiceBannerTimer = null;
  }

  String _friendlyError(Object e) {
    if (e is CrowdPulseException) return e.message;
    return 'Connection error: $e';
  }
}

final roomProvider = NotifierProvider<RoomController, RoomSessionState>(
  RoomController.new,
);
