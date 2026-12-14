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

abstract class RoomRound
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomRound._({
    this.id,
    required this.roomId,
    required this.prompt,
    String? roundType,
    required this.optionsJson,
    this.correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    required this.endsAt,
  }) : roundType = roundType ?? 'quiz',
       status = status ?? 'active',
       durationSeconds = durationSeconds ?? 20,
       startedAt = startedAt ?? DateTime.now();

  factory RoomRound({
    int? id,
    required int roomId,
    required String prompt,
    String? roundType,
    required String optionsJson,
    int? correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    required DateTime endsAt,
  }) = _RoomRoundImpl;

  factory RoomRound.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomRound(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      prompt: jsonSerialization['prompt'] as String,
      roundType: jsonSerialization['roundType'] as String?,
      optionsJson: jsonSerialization['optionsJson'] as String,
      correctOptionIndex: jsonSerialization['correctOptionIndex'] as int?,
      status: jsonSerialization['status'] as String?,
      durationSeconds: jsonSerialization['durationSeconds'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endsAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String prompt;

  String roundType;

  String optionsJson;

  int? correctOptionIndex;

  String status;

  int durationSeconds;

  DateTime startedAt;

  DateTime endsAt;

  /// Returns a shallow copy of this [RoomRound]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomRound copyWith({
    int? id,
    int? roomId,
    String? prompt,
    String? roundType,
    String? optionsJson,
    int? correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    DateTime? endsAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomRound',
      if (id != null) 'id': id,
      'roomId': roomId,
      'prompt': prompt,
      'roundType': roundType,
      'optionsJson': optionsJson,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      'status': status,
      'durationSeconds': durationSeconds,
      'startedAt': startedAt.toJson(),
      'endsAt': endsAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomRound',
      if (id != null) 'id': id,
      'roomId': roomId,
      'prompt': prompt,
      'roundType': roundType,
      'optionsJson': optionsJson,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      'status': status,
      'durationSeconds': durationSeconds,
      'startedAt': startedAt.toJson(),
      'endsAt': endsAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomRoundImpl extends RoomRound {
  _RoomRoundImpl({
    int? id,
    required int roomId,
    required String prompt,
    String? roundType,
    required String optionsJson,
    int? correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    required DateTime endsAt,
  }) : super._(
         id: id,
         roomId: roomId,
         prompt: prompt,
         roundType: roundType,
         optionsJson: optionsJson,
         correctOptionIndex: correctOptionIndex,
         status: status,
         durationSeconds: durationSeconds,
         startedAt: startedAt,
         endsAt: endsAt,
       );

  /// Returns a shallow copy of this [RoomRound]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomRound copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? prompt,
    String? roundType,
    String? optionsJson,
    Object? correctOptionIndex = _Undefined,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    DateTime? endsAt,
  }) {
    return RoomRound(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      prompt: prompt ?? this.prompt,
      roundType: roundType ?? this.roundType,
      optionsJson: optionsJson ?? this.optionsJson,
      correctOptionIndex: correctOptionIndex is int?
          ? correctOptionIndex
          : this.correctOptionIndex,
      status: status ?? this.status,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      startedAt: startedAt ?? this.startedAt,
      endsAt: endsAt ?? this.endsAt,
    );
  }
}
