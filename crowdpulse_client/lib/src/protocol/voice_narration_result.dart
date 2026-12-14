/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class VoiceNarrationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceNarrationResult._({
    required this.text,
    required this.languageCode,
    required this.voiceName,
    required this.provider,
    required this.usedFallback,
    this.audioBase64,
    this.mimeType,
    this.note,
  });

  factory VoiceNarrationResult({
    required String text,
    required String languageCode,
    required String voiceName,
    required String provider,
    required bool usedFallback,
    String? audioBase64,
    String? mimeType,
    String? note,
  }) = _VoiceNarrationResultImpl;

  factory VoiceNarrationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VoiceNarrationResult(
      text: jsonSerialization['text'] as String,
      languageCode: jsonSerialization['languageCode'] as String,
      voiceName: jsonSerialization['voiceName'] as String,
      provider: jsonSerialization['provider'] as String,
      usedFallback: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['usedFallback'],
      ),
      audioBase64: jsonSerialization['audioBase64'] as String?,
      mimeType: jsonSerialization['mimeType'] as String?,
      note: jsonSerialization['note'] as String?,
    );
  }

  String text;

  String languageCode;

  String voiceName;

  String provider;

  bool usedFallback;

  String? audioBase64;

  String? mimeType;

  String? note;

  /// Returns a shallow copy of this [VoiceNarrationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceNarrationResult copyWith({
    String? text,
    String? languageCode,
    String? voiceName,
    String? provider,
    bool? usedFallback,
    String? audioBase64,
    String? mimeType,
    String? note,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceNarrationResult',
      'text': text,
      'languageCode': languageCode,
      'voiceName': voiceName,
      'provider': provider,
      'usedFallback': usedFallback,
      if (audioBase64 != null) 'audioBase64': audioBase64,
      if (mimeType != null) 'mimeType': mimeType,
      if (note != null) 'note': note,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceNarrationResult',
      'text': text,
      'languageCode': languageCode,
      'voiceName': voiceName,
      'provider': provider,
      'usedFallback': usedFallback,
      if (audioBase64 != null) 'audioBase64': audioBase64,
      if (mimeType != null) 'mimeType': mimeType,
      if (note != null) 'note': note,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceNarrationResultImpl extends VoiceNarrationResult {
  _VoiceNarrationResultImpl({
    required String text,
    required String languageCode,
    required String voiceName,
    required String provider,
    required bool usedFallback,
    String? audioBase64,
    String? mimeType,
    String? note,
  }) : super._(
         text: text,
         languageCode: languageCode,
         voiceName: voiceName,
         provider: provider,
         usedFallback: usedFallback,
         audioBase64: audioBase64,
         mimeType: mimeType,
         note: note,
       );

  /// Returns a shallow copy of this [VoiceNarrationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceNarrationResult copyWith({
    String? text,
    String? languageCode,
    String? voiceName,
    String? provider,
    bool? usedFallback,
    Object? audioBase64 = _Undefined,
    Object? mimeType = _Undefined,
    Object? note = _Undefined,
  }) {
    return VoiceNarrationResult(
      text: text ?? this.text,
      languageCode: languageCode ?? this.languageCode,
      voiceName: voiceName ?? this.voiceName,
      provider: provider ?? this.provider,
      usedFallback: usedFallback ?? this.usedFallback,
      audioBase64: audioBase64 is String? ? audioBase64 : this.audioBase64,
      mimeType: mimeType is String? ? mimeType : this.mimeType,
      note: note is String? ? note : this.note,
    );
  }
}
