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

abstract class RoomParticipant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomParticipant._({
    this.id,
    required this.roomId,
    required this.displayName,
    required this.colorHex,
    int? score,
    int? pulseCount,
    bool? isHost,
    DateTime? joinedAt,
  }) : score = score ?? 0,
       pulseCount = pulseCount ?? 0,
       isHost = isHost ?? false,
       joinedAt = joinedAt ?? DateTime.now();

  factory RoomParticipant({
    int? id,
    required int roomId,
    required String displayName,
    required String colorHex,
    int? score,
    int? pulseCount,
    bool? isHost,
    DateTime? joinedAt,
  }) = _RoomParticipantImpl;

  factory RoomParticipant.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomParticipant(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      displayName: jsonSerialization['displayName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      score: jsonSerialization['score'] as int?,
      pulseCount: jsonSerialization['pulseCount'] as int?,
      isHost: jsonSerialization['isHost'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String displayName;

  String colorHex;

  int score;

  int pulseCount;

  bool isHost;

  DateTime joinedAt;

  /// Returns a shallow copy of this [RoomParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomParticipant copyWith({
    int? id,
    int? roomId,
    String? displayName,
    String? colorHex,
    int? score,
    int? pulseCount,
    bool? isHost,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomParticipant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'displayName': displayName,
      'colorHex': colorHex,
      'score': score,
      'pulseCount': pulseCount,
      'isHost': isHost,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomParticipant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'displayName': displayName,
      'colorHex': colorHex,
      'score': score,
      'pulseCount': pulseCount,
      'isHost': isHost,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomParticipantImpl extends RoomParticipant {
  _RoomParticipantImpl({
    int? id,
    required int roomId,
    required String displayName,
    required String colorHex,
    int? score,
    int? pulseCount,
    bool? isHost,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         displayName: displayName,
         colorHex: colorHex,
         score: score,
         pulseCount: pulseCount,
         isHost: isHost,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [RoomParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomParticipant copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? displayName,
    String? colorHex,
    int? score,
    int? pulseCount,
    bool? isHost,
    DateTime? joinedAt,
  }) {
    return RoomParticipant(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      displayName: displayName ?? this.displayName,
      colorHex: colorHex ?? this.colorHex,
      score: score ?? this.score,
      pulseCount: pulseCount ?? this.pulseCount,
      isHost: isHost ?? this.isHost,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
