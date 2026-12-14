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
import 'package:crowdpulse_server/src/generated/protocol.dart' as _ig612gln;
import 'package:serverpod/serverpod.dart' as _is;

abstract class VoiceStatus
    implements _is.SerializableModel, _is.ProtocolSerialization {
  VoiceStatus._({
    required this.gnaniConfigured,
    required this.providerName,
    required this.model,
    required this.supportedLanguages,
    required this.supportedVoices,
  });

  factory VoiceStatus({
    required bool gnaniConfigured,
    required String providerName,
    required String model,
    required List<String> supportedLanguages,
    required List<String> supportedVoices,
  }) = _VoiceStatusImpl;

  factory VoiceStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceStatus(
      gnaniConfigured: _is.BoolJsonExtension.fromJson(
        jsonSerialization['gnaniConfigured'],
      ),
      providerName: jsonSerialization['providerName'] as String,
      model: jsonSerialization['model'] as String,
      supportedLanguages: _ig612gln.Protocol().deserialize<List<String>>(
        jsonSerialization['supportedLanguages'],
      ),
      supportedVoices: _ig612gln.Protocol().deserialize<List<String>>(
        jsonSerialization['supportedVoices'],
      ),
    );
  }

  bool gnaniConfigured;

  String providerName;

  String model;

  List<String> supportedLanguages;

  List<String> supportedVoices;

  /// Returns a shallow copy of this [VoiceStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VoiceStatus copyWith({
    bool? gnaniConfigured,
    String? providerName,
    String? model,
    List<String>? supportedLanguages,
    List<String>? supportedVoices,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceStatus',
      'gnaniConfigured': gnaniConfigured,
      'providerName': providerName,
      'model': model,
      'supportedLanguages': supportedLanguages.toJson(),
      'supportedVoices': supportedVoices.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceStatus',
      'gnaniConfigured': gnaniConfigured,
      'providerName': providerName,
      'model': model,
      'supportedLanguages': supportedLanguages.toJson(),
      'supportedVoices': supportedVoices.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _VoiceStatusImpl extends VoiceStatus {
  _VoiceStatusImpl({
    required bool gnaniConfigured,
    required String providerName,
    required String model,
    required List<String> supportedLanguages,
    required List<String> supportedVoices,
  }) : super._(
         gnaniConfigured: gnaniConfigured,
         providerName: providerName,
         model: model,
         supportedLanguages: supportedLanguages,
         supportedVoices: supportedVoices,
       );

  /// Returns a shallow copy of this [VoiceStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VoiceStatus copyWith({
    bool? gnaniConfigured,
    String? providerName,
    String? model,
    List<String>? supportedLanguages,
    List<String>? supportedVoices,
  }) {
    return VoiceStatus(
      gnaniConfigured: gnaniConfigured ?? this.gnaniConfigured,
      providerName: providerName ?? this.providerName,
      model: model ?? this.model,
      supportedLanguages:
          supportedLanguages ??
          this.supportedLanguages.map((e0) => e0).toList(),
      supportedVoices:
          supportedVoices ?? this.supportedVoices.map((e0) => e0).toList(),
    );
  }
}
