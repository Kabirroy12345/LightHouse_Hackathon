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

abstract class CopilotLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CopilotLog._({
    this.id,
    required this.roomId,
    required this.goalPrompt,
    required this.observedSummary,
    required this.toolsUsed,
    required this.reasoning,
    required this.actionType,
    this.generatedPrompt,
    this.voiceCue,
    required this.provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) : autoExecuted = autoExecuted ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CopilotLog({
    int? id,
    required int roomId,
    required String goalPrompt,
    required String observedSummary,
    required String toolsUsed,
    required String reasoning,
    required String actionType,
    String? generatedPrompt,
    String? voiceCue,
    required String provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) = _CopilotLogImpl;

  factory CopilotLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return CopilotLog(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      goalPrompt: jsonSerialization['goalPrompt'] as String,
      observedSummary: jsonSerialization['observedSummary'] as String,
      toolsUsed: jsonSerialization['toolsUsed'] as String,
      reasoning: jsonSerialization['reasoning'] as String,
      actionType: jsonSerialization['actionType'] as String,
      generatedPrompt: jsonSerialization['generatedPrompt'] as String?,
      voiceCue: jsonSerialization['voiceCue'] as String?,
      provider: jsonSerialization['provider'] as String,
      autoExecuted: jsonSerialization['autoExecuted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['autoExecuted']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String goalPrompt;

  String observedSummary;

  String toolsUsed;

  String reasoning;

  String actionType;

  String? generatedPrompt;

  String? voiceCue;

  String provider;

  bool autoExecuted;

  DateTime createdAt;

  /// Returns a shallow copy of this [CopilotLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CopilotLog copyWith({
    int? id,
    int? roomId,
    String? goalPrompt,
    String? observedSummary,
    String? toolsUsed,
    String? reasoning,
    String? actionType,
    String? generatedPrompt,
    String? voiceCue,
    String? provider,
    bool? autoExecuted,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CopilotLog',
      if (id != null) 'id': id,
      'roomId': roomId,
      'goalPrompt': goalPrompt,
      'observedSummary': observedSummary,
      'toolsUsed': toolsUsed,
      'reasoning': reasoning,
      'actionType': actionType,
      if (generatedPrompt != null) 'generatedPrompt': generatedPrompt,
      if (voiceCue != null) 'voiceCue': voiceCue,
      'provider': provider,
      'autoExecuted': autoExecuted,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CopilotLog',
      if (id != null) 'id': id,
      'roomId': roomId,
      'goalPrompt': goalPrompt,
      'observedSummary': observedSummary,
      'toolsUsed': toolsUsed,
      'reasoning': reasoning,
      'actionType': actionType,
      if (generatedPrompt != null) 'generatedPrompt': generatedPrompt,
      if (voiceCue != null) 'voiceCue': voiceCue,
      'provider': provider,
      'autoExecuted': autoExecuted,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CopilotLogImpl extends CopilotLog {
  _CopilotLogImpl({
    int? id,
    required int roomId,
    required String goalPrompt,
    required String observedSummary,
    required String toolsUsed,
    required String reasoning,
    required String actionType,
    String? generatedPrompt,
    String? voiceCue,
    required String provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         goalPrompt: goalPrompt,
         observedSummary: observedSummary,
         toolsUsed: toolsUsed,
         reasoning: reasoning,
         actionType: actionType,
         generatedPrompt: generatedPrompt,
         voiceCue: voiceCue,
         provider: provider,
         autoExecuted: autoExecuted,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CopilotLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CopilotLog copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? goalPrompt,
    String? observedSummary,
    String? toolsUsed,
    String? reasoning,
    String? actionType,
    Object? generatedPrompt = _Undefined,
    Object? voiceCue = _Undefined,
    String? provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) {
    return CopilotLog(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      goalPrompt: goalPrompt ?? this.goalPrompt,
      observedSummary: observedSummary ?? this.observedSummary,
      toolsUsed: toolsUsed ?? this.toolsUsed,
      reasoning: reasoning ?? this.reasoning,
      actionType: actionType ?? this.actionType,
      generatedPrompt: generatedPrompt is String?
          ? generatedPrompt
          : this.generatedPrompt,
      voiceCue: voiceCue is String? ? voiceCue : this.voiceCue,
      provider: provider ?? this.provider,
      autoExecuted: autoExecuted ?? this.autoExecuted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
