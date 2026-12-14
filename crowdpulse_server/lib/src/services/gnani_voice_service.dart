import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Server-side wrapper for Gnani.ai's Vachana / Timbre v3.0 TTS REST API.
///
/// Secrets are read strictly from Serverpod passwords (`gnaniApiKey` and
/// optional `gnaniTtsUrl`) so API keys are never committed to source control.
/// When no key is configured, returns a graceful fallback payload so clients
/// can use on-device Web Speech narration without breaking the demo.
class GnaniVoiceService {
  static const String defaultTtsUrl =
      'https://api.vachana.ai/api/v1/tts/inference';
  static const String defaultModel = 'timbre-v3.0';
  static const int _maxAudioBytes = 2 * 1024 * 1024;

  static const List<String> supportedLanguages = [
    'en-IN',
    'hi-IN',
    'bn-IN',
    'ta-IN',
    'te-IN',
    'kn-IN',
    'mr-IN',
    'gu-IN',
    'ml-IN',
    'pa-IN',
  ];

  static const List<String> supportedVoices = [
    'Shivani',
    'Avinash',
  ];

  static bool isConfigured(Session session) {
    final apiKey = session.passwords['gnaniApiKey']?.trim();
    return apiKey != null && apiKey.isNotEmpty;
  }

  static VoiceStatus status(Session session) {
    final configured = isConfigured(session);
    return VoiceStatus(
      gnaniConfigured: configured,
      providerName: configured
          ? 'Gnani Voice (Timbre v3.0)'
          : 'Device Voice Fallback (Gnani key not set)',
      model: defaultModel,
      supportedLanguages: List<String>.from(supportedLanguages),
      supportedVoices: List<String>.from(supportedVoices),
    );
  }

  static String normalizeLanguage(String? languageCode) {
    final trimmed = languageCode?.trim() ?? 'en-IN';
    if (supportedLanguages.contains(trimmed)) {
      return trimmed;
    }
    return 'en-IN';
  }

  static String normalizeVoice(String? voiceName) {
    final trimmed = voiceName?.trim() ?? 'Shivani';
    if (supportedVoices.contains(trimmed)) {
      return trimmed;
    }
    return 'Shivani';
  }

  static Future<VoiceNarrationResult> synthesize(
    Session session, {
    required String text,
    String? languageCode,
    String? voiceName,
  }) async {
    final cleanText = text.trim();
    if (cleanText.isEmpty || cleanText.length > 280) {
      throw CrowdPulseException(
        code: 'invalid_input',
        message: 'Narration text must be between 1 and 280 characters.',
      );
    }

    final lang = normalizeLanguage(languageCode);
    final voice = normalizeVoice(voiceName);
    final apiKey = session.passwords['gnaniApiKey']?.trim();

    if (apiKey == null || apiKey.isEmpty) {
      return VoiceNarrationResult(
        text: cleanText,
        languageCode: lang,
        voiceName: voice,
        provider: 'Device Voice Fallback',
        usedFallback: true,
        note:
            'Set gnaniApiKey via `serverpod cloud password set gnaniApiKey` (or local config/passwords.yaml) to stream Gnani Timbre v3.0 audio.',
      );
    }

    final endpointUrl =
        session.passwords['gnaniTtsUrl']?.trim().isNotEmpty == true
        ? session.passwords['gnaniTtsUrl']!.trim()
        : defaultTtsUrl;

    final httpClient = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6);
    try {
      final uri = Uri.parse(endpointUrl);
      final request = await httpClient.postUrl(uri);
      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      request.headers.set('X-API-Key-ID', apiKey);

      final payload = jsonEncode({
        'text': cleanText,
        'voice': voice,
        'model': defaultModel,
        'language': lang,
        'audio_config': {
          'sample_rate': 24000,
          'encoding': 'linear_pcm',
          'container': 'wav',
        },
      });
      request.write(payload);

      final response = await request.close().timeout(
        const Duration(seconds: 10),
      );
      final bytes = <int>[];
      await for (final chunk in response) {
        if (bytes.length + chunk.length > _maxAudioBytes) {
          break;
        }
        bytes.addAll(chunk);
      }

      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          bytes.isNotEmpty) {
        final contentType = response.headers.contentType?.mimeType ?? '';
        // Some Gnani gateways return raw WAV bytes; others wrap base64 JSON.
        if (contentType.contains('json')) {
          final parsed = jsonDecode(utf8.decode(bytes));
          if (parsed is Map<String, dynamic>) {
            final b64 =
                (parsed['audio'] ?? parsed['audio_base64'] ?? parsed['data'])
                    as String?;
            if (b64 != null && b64.isNotEmpty) {
              return VoiceNarrationResult(
                text: cleanText,
                languageCode: lang,
                voiceName: voice,
                provider: 'Gnani Voice (Timbre v3.0)',
                usedFallback: false,
                audioBase64: b64,
                mimeType: 'audio/wav',
              );
            }
          }
        } else {
          return VoiceNarrationResult(
            text: cleanText,
            languageCode: lang,
            voiceName: voice,
            provider: 'Gnani Voice (Timbre v3.0)',
            usedFallback: false,
            audioBase64: base64Encode(bytes),
            mimeType: contentType.isNotEmpty ? contentType : 'audio/wav',
          );
        }
      }

      session.log(
        'Gnani TTS returned status ${response.statusCode}; falling back to device voice.',
        level: LogLevel.warning,
      );
      return VoiceNarrationResult(
        text: cleanText,
        languageCode: lang,
        voiceName: voice,
        provider: 'Device Voice Fallback',
        usedFallback: true,
        note:
            'Gnani TTS returned HTTP ${response.statusCode}; fell back to device speech.',
      );
    } catch (e) {
      session.log(
        'Gnani TTS request failed; falling back to device voice: ${e.runtimeType}',
        level: LogLevel.warning,
      );
      return VoiceNarrationResult(
        text: cleanText,
        languageCode: lang,
        voiceName: voice,
        provider: 'Device Voice Fallback',
        usedFallback: true,
        note: 'Gnani TTS unavailable right now; fell back to device speech.',
      );
    } finally {
      httpClient.close(force: true);
    }
  }
}
