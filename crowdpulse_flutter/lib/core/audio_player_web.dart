import 'dart:js_interop';

import 'package:web/web.dart' as web;

Future<void> playVoiceCueImpl({
  required String text,
  required String languageCode,
  String? audioBase64,
}) async {
  try {
    if (audioBase64 != null && audioBase64.isNotEmpty) {
      final audio = web.HTMLAudioElement()
        ..src = 'data:audio/wav;base64,$audioBase64';
      await audio.play().toDart;
      return;
    }

    final synth = web.window.speechSynthesis;
    synth.cancel();
    final utterance = web.SpeechSynthesisUtterance(text)
      ..lang = languageCode
      ..rate = 1.02;
    synth.speak(utterance);
  } catch (_) {
    // Autoplay policies on mobile browsers may block audio before first tap;
    // the synchronized visual caption banner still displays cleanly.
  }
}
