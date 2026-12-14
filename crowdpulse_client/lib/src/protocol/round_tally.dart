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
import 'package:crowdpulse_client/src/protocol/protocol.dart' as _iwh480qd;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RoundTally
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoundTally._({
    required this.roundId,
    required this.prompt,
    required this.roundType,
    required this.options,
    required this.counts,
    required this.totalVotes,
    required this.status,
    this.correctOptionIndex,
    required this.durationSeconds,
    required this.startedAt,
    required this.endsAt,
    required this.serverNow,
  });

  factory RoundTally({
    required int roundId,
    required String prompt,
    required String roundType,
    required List<String> options,
    required List<int> counts,
    required int totalVotes,
    required String status,
    int? correctOptionIndex,
    required int durationSeconds,
    required DateTime startedAt,
    required DateTime endsAt,
    required DateTime serverNow,
  }) = _RoundTallyImpl;

  factory RoundTally.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoundTally(
      roundId: jsonSerialization['roundId'] as int,
      prompt: jsonSerialization['prompt'] as String,
      roundType: jsonSerialization['roundType'] as String,
      options: _iwh480qd.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      counts: _iwh480qd.Protocol().deserialize<List<int>>(
        jsonSerialization['counts'],
      ),
      totalVotes: jsonSerialization['totalVotes'] as int,
      status: jsonSerialization['status'] as String,
      correctOptionIndex: jsonSerialization['correctOptionIndex'] as int?,
      durationSeconds: jsonSerialization['durationSeconds'] as int,
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      endsAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
      serverNow: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverNow'],
      ),
    );
  }

  int roundId;

  String prompt;

  String roundType;

  List<String> options;

  List<int> counts;

  int totalVotes;

  String status;

  int? correctOptionIndex;

  int durationSeconds;

  DateTime startedAt;

  DateTime endsAt;

  DateTime serverNow;

  /// Returns a shallow copy of this [RoundTally]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoundTally copyWith({
    int? roundId,
    String? prompt,
    String? roundType,
    List<String>? options,
    List<int>? counts,
    int? totalVotes,
    String? status,
    int? correctOptionIndex,
    int? durationSeconds,
    DateTime? startedAt,
    DateTime? endsAt,
    DateTime? serverNow,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoundTally',
      'roundId': roundId,
      'prompt': prompt,
      'roundType': roundType,
      'options': options.toJson(),
      'counts': counts.toJson(),
      'totalVotes': totalVotes,
      'status': status,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      'durationSeconds': durationSeconds,
      'startedAt': startedAt.toJson(),
      'endsAt': endsAt.toJson(),
      'serverNow': serverNow.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoundTally',
      'roundId': roundId,
      'prompt': prompt,
      'roundType': roundType,
      'options': options.toJson(),
      'counts': counts.toJson(),
      'totalVotes': totalVotes,
      'status': status,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      'durationSeconds': durationSeconds,
      'startedAt': startedAt.toJson(),
      'endsAt': endsAt.toJson(),
      'serverNow': serverNow.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoundTallyImpl extends RoundTally {
  _RoundTallyImpl({
    required int roundId,
    required String prompt,
    required String roundType,
    required List<String> options,
    required List<int> counts,
    required int totalVotes,
    required String status,
    int? correctOptionIndex,
    required int durationSeconds,
    required DateTime startedAt,
    required DateTime endsAt,
    required DateTime serverNow,
  }) : super._(
         roundId: roundId,
         prompt: prompt,
         roundType: roundType,
         options: options,
         counts: counts,
         totalVotes: totalVotes,
         status: status,
         correctOptionIndex: correctOptionIndex,
         durationSeconds: durationSeconds,
         startedAt: startedAt,
         endsAt: endsAt,
         serverNow: serverNow,
       );

  /// Returns a shallow copy of this [RoundTally]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoundTally copyWith({
    int? roundId,
    String? prompt,
    String? roundType,
    List<String>? options,
    List<int>? counts,
    int? totalVotes,
    String? status,
    Object? correctOptionIndex = _Undefined,
    int? durationSeconds,
    DateTime? startedAt,
    DateTime? endsAt,
    DateTime? serverNow,
  }) {
    return RoundTally(
      roundId: roundId ?? this.roundId,
      prompt: prompt ?? this.prompt,
      roundType: roundType ?? this.roundType,
      options: options ?? this.options.map((e0) => e0).toList(),
      counts: counts ?? this.counts.map((e0) => e0).toList(),
      totalVotes: totalVotes ?? this.totalVotes,
      status: status ?? this.status,
      correctOptionIndex: correctOptionIndex is int?
          ? correctOptionIndex
          : this.correctOptionIndex,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      startedAt: startedAt ?? this.startedAt,
      endsAt: endsAt ?? this.endsAt,
      serverNow: serverNow ?? this.serverNow,
    );
  }
}
