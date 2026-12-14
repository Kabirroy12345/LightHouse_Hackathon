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

abstract class Room
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Room._({
    this.id,
    required this.code,
    required this.title,
    required this.hostName,
    String? activeMode,
    int? energyScore,
    bool? isActive,
    String? voiceLanguage,
    String? voiceName,
    DateTime? createdAt,
  }) : activeMode = activeMode ?? 'canvas',
       energyScore = energyScore ?? 0,
       isActive = isActive ?? true,
       voiceLanguage = voiceLanguage ?? 'en-IN',
       voiceName = voiceName ?? 'Shivani',
       createdAt = createdAt ?? DateTime.now();

  factory Room({
    int? id,
    required String code,
    required String title,
    required String hostName,
    String? activeMode,
    int? energyScore,
    bool? isActive,
    String? voiceLanguage,
    String? voiceName,
    DateTime? createdAt,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      hostName: jsonSerialization['hostName'] as String,
      activeMode: jsonSerialization['activeMode'] as String?,
      energyScore: jsonSerialization['energyScore'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      voiceLanguage: jsonSerialization['voiceLanguage'] as String?,
      voiceName: jsonSerialization['voiceName'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String title;

  String hostName;

  String activeMode;

  int energyScore;

  bool isActive;

  String voiceLanguage;

  String voiceName;

  DateTime createdAt;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Room copyWith({
    int? id,
    String? code,
    String? title,
    String? hostName,
    String? activeMode,
    int? energyScore,
    bool? isActive,
    String? voiceLanguage,
    String? voiceName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'hostName': hostName,
      'activeMode': activeMode,
      'energyScore': energyScore,
      'isActive': isActive,
      'voiceLanguage': voiceLanguage,
      'voiceName': voiceName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'hostName': hostName,
      'activeMode': activeMode,
      'energyScore': energyScore,
      'isActive': isActive,
      'voiceLanguage': voiceLanguage,
      'voiceName': voiceName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    int? id,
    required String code,
    required String title,
    required String hostName,
    String? activeMode,
    int? energyScore,
    bool? isActive,
    String? voiceLanguage,
    String? voiceName,
    DateTime? createdAt,
  }) : super._(
         id: id,
         code: code,
         title: title,
         hostName: hostName,
         activeMode: activeMode,
         energyScore: energyScore,
         isActive: isActive,
         voiceLanguage: voiceLanguage,
         voiceName: voiceName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? code,
    String? title,
    String? hostName,
    String? activeMode,
    int? energyScore,
    bool? isActive,
    String? voiceLanguage,
    String? voiceName,
    DateTime? createdAt,
  }) {
    return Room(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      hostName: hostName ?? this.hostName,
      activeMode: activeMode ?? this.activeMode,
      energyScore: energyScore ?? this.energyScore,
      isActive: isActive ?? this.isActive,
      voiceLanguage: voiceLanguage ?? this.voiceLanguage,
      voiceName: voiceName ?? this.voiceName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
