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

abstract class RoundVote
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoundVote._({
    this.id,
    required this.roundId,
    required this.participantId,
    required this.optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) : pointsAwarded = pointsAwarded ?? 0,
       votedAt = votedAt ?? DateTime.now();

  factory RoundVote({
    int? id,
    required int roundId,
    required int participantId,
    required int optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) = _RoundVoteImpl;

  factory RoundVote.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoundVote(
      id: jsonSerialization['id'] as int?,
      roundId: jsonSerialization['roundId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      optionIndex: jsonSerialization['optionIndex'] as int,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int?,
      votedAt: jsonSerialization['votedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['votedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roundId;

  int participantId;

  int optionIndex;

  int pointsAwarded;

  DateTime votedAt;

  /// Returns a shallow copy of this [RoundVote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoundVote copyWith({
    int? id,
    int? roundId,
    int? participantId,
    int? optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoundVote',
      if (id != null) 'id': id,
      'roundId': roundId,
      'participantId': participantId,
      'optionIndex': optionIndex,
      'pointsAwarded': pointsAwarded,
      'votedAt': votedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoundVote',
      if (id != null) 'id': id,
      'roundId': roundId,
      'participantId': participantId,
      'optionIndex': optionIndex,
      'pointsAwarded': pointsAwarded,
      'votedAt': votedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoundVoteImpl extends RoundVote {
  _RoundVoteImpl({
    int? id,
    required int roundId,
    required int participantId,
    required int optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) : super._(
         id: id,
         roundId: roundId,
         participantId: participantId,
         optionIndex: optionIndex,
         pointsAwarded: pointsAwarded,
         votedAt: votedAt,
       );

  /// Returns a shallow copy of this [RoundVote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoundVote copyWith({
    Object? id = _Undefined,
    int? roundId,
    int? participantId,
    int? optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) {
    return RoundVote(
      id: id is int? ? id : this.id,
      roundId: roundId ?? this.roundId,
      participantId: participantId ?? this.participantId,
      optionIndex: optionIndex ?? this.optionIndex,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      votedAt: votedAt ?? this.votedAt,
    );
  }
}
