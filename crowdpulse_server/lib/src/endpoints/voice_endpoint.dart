import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/gnani_voice_service.dart';
import '../services/room_service.dart';

/// Optional Gnani.ai Voice (Timbre v3.0) endpoint backed strictly by
/// Serverpod passwords/secrets (`gnaniApiKey`).
class VoiceEndpoint extends Endpoint {
  /// Returns public voice capabilities and whether a Gnani Cloud secret is set.
  Future<VoiceStatus> getVoiceStatus(Session session) async {
    return GnaniVoiceService.status(session);
  }

  /// Host-only: updates the default voice language and speaker for a room.
  Future<Room> updateRoomVoiceConfig(
    Session session, {
    required String roomCode,
    required String languageCode,
    required String voiceName,
  }) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    return Room.db.updateRow(
      session,
      room.copyWith(
        voiceLanguage: GnaniVoiceService.normalizeLanguage(languageCode),
        voiceName: GnaniVoiceService.normalizeVoice(voiceName),
      ),
    );
  }

  /// Host-only: synthesizes a live announcement via Gnani Timbre v3.0 (or
  /// device speech fallback) and broadcasts the cue to every phone in the room.
  Future<VoiceNarrationResult> narrateToRoom(
    Session session, {
    required String roomCode,
    required String text,
    String? languageCode,
    String? voiceName,
  }) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    final result = await GnaniVoiceService.synthesize(
      session,
      text: text,
      languageCode: languageCode ?? room.voiceLanguage,
      voiceName: voiceName ?? room.voiceName,
    );

    await RoomService.broadcast(
      session,
      RoomEvent(
        type: 'voice_cue',
        roomCode: room.code,
        energyScore: room.energyScore,
        voiceText: result.text,
        voiceLanguage: result.languageCode,
        voiceAudioBase64: result.audioBase64,
        voiceProvider: result.provider,
        emittedAt: DateTime.now().toUtc(),
      ),
    );

    return result;
  }
}
