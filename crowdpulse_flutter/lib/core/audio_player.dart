import 'audio_player_stub.dart'
    if (dart.library.js_interop) 'audio_player_web.dart'
    as impl;

/// Plays either base64 WAV audio returned by Gnani Timbre v3.0 or falls back
/// to browser Web Speech synthesis on supported platforms.
Future<void> playVoiceCue({
  required String text,
  required String languageCode,
  String? audioBase64,
}) {
  return impl.playVoiceCueImpl(
    text: text,
    languageCode: languageCode,
    audioBase64: audioBase64,
  );
}

/// Reads an optional `?room=CODE` query parameter when opened from a shared QR link.
String? readInitialRoomCodeFromUrl() {
  final raw = Uri.base.queryParameters['room']?.trim().toUpperCase();
  if (raw != null && raw.length == 6) {
    return raw;
  }
  return null;
}

/// Builds a shareable join URL for the given 6-character room code.
String buildRoomShareUrl(String roomCode) {
  final code = roomCode.trim().toUpperCase();
  final base = Uri.base;
  if (base.scheme == 'http' || base.scheme == 'https') {
    final clean = base.replace(queryParameters: {'room': code}, fragment: '');
    return clean.toString();
  }
  return 'https://crowdpulse.serverpod.space/?room=$code';
}
