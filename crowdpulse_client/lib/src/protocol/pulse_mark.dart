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

abstract class PulseMark
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PulseMark._({
    this.id,
    required this.roomId,
    required this.participantId,
    required this.participantName,
    required this.colorHex,
    String? kind,
    required this.x,
    required this.y,
    this.endX,
    this.endY,
    DateTime? createdAt,
  }) : kind = kind ?? 'ripple',
       createdAt = createdAt ?? DateTime.now();

  factory PulseMark({
    int? id,
    required int roomId,
    required int participantId,
    required String participantName,
    required String colorHex,
    String? kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
    DateTime? createdAt,
  }) = _PulseMarkImpl;

  factory PulseMark.fromJson(Map<String, dynamic> jsonSerialization) {
    return PulseMark(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      participantName: jsonSerialization['participantName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      kind: jsonSerialization['kind'] as String?,
      x: (jsonSerialization['x'] as num).toDouble(),
      y: (jsonSerialization['y'] as num).toDouble(),
      endX: (jsonSerialization['endX'] as num?)?.toDouble(),
      endY: (jsonSerialization['endY'] as num?)?.toDouble(),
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

  int participantId;

  String participantName;

  String colorHex;

  String kind;

  double x;

  double y;

  double? endX;

  double? endY;

  DateTime createdAt;

  /// Returns a shallow copy of this [PulseMark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PulseMark copyWith({
    int? id,
    int? roomId,
    int? participantId,
    String? participantName,
    String? colorHex,
    String? kind,
    double? x,
    double? y,
    double? endX,
    double? endY,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PulseMark',
      if (id != null) 'id': id,
      'roomId': roomId,
      'participantId': participantId,
      'participantName': participantName,
      'colorHex': colorHex,
      'kind': kind,
      'x': x,
      'y': y,
      if (endX != null) 'endX': endX,
      if (endY != null) 'endY': endY,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PulseMark',
      if (id != null) 'id': id,
      'roomId': roomId,
      'participantId': participantId,
      'participantName': participantName,
      'colorHex': colorHex,
      'kind': kind,
      'x': x,
      'y': y,
      if (endX != null) 'endX': endX,
      if (endY != null) 'endY': endY,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PulseMarkImpl extends PulseMark {
  _PulseMarkImpl({
    int? id,
    required int roomId,
    required int participantId,
    required String participantName,
    required String colorHex,
    String? kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         participantId: participantId,
         participantName: participantName,
         colorHex: colorHex,
         kind: kind,
         x: x,
         y: y,
         endX: endX,
         endY: endY,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PulseMark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PulseMark copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? participantId,
    String? participantName,
    String? colorHex,
    String? kind,
    double? x,
    double? y,
    Object? endX = _Undefined,
    Object? endY = _Undefined,
    DateTime? createdAt,
  }) {
    return PulseMark(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      participantId: participantId ?? this.participantId,
      participantName: participantName ?? this.participantName,
      colorHex: colorHex ?? this.colorHex,
      kind: kind ?? this.kind,
      x: x ?? this.x,
      y: y ?? this.y,
      endX: endX is double? ? endX : this.endX,
      endY: endY is double? ? endY : this.endY,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
