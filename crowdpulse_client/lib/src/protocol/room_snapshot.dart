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
import 'pulse_mark.dart' as _iqdn9dpw;
import 'room.dart' as _ieflxecy;
import 'room_participant.dart' as _iw8zamkd;
import 'round_tally.dart' as _imfs6hw9;

abstract class RoomSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomSnapshot._({
    required this.room,
    required this.participants,
    this.activeRound,
    required this.recentMarks,
    required this.pastRoundCount,
    required this.gnaniConfigured,
  });

  factory RoomSnapshot({
    required _ieflxecy.Room room,
    required List<_iw8zamkd.RoomParticipant> participants,
    _imfs6hw9.RoundTally? activeRound,
    required List<_iqdn9dpw.PulseMark> recentMarks,
    required int pastRoundCount,
    required bool gnaniConfigured,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      room: _iwh480qd.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['room'],
      ),
      participants: _iwh480qd.Protocol()
          .deserialize<List<_iw8zamkd.RoomParticipant>>(
            jsonSerialization['participants'],
          ),
      activeRound: jsonSerialization['activeRound'] == null
          ? null
          : _iwh480qd.Protocol().deserialize<_imfs6hw9.RoundTally>(
              jsonSerialization['activeRound'],
            ),
      recentMarks: _iwh480qd.Protocol().deserialize<List<_iqdn9dpw.PulseMark>>(
        jsonSerialization['recentMarks'],
      ),
      pastRoundCount: jsonSerialization['pastRoundCount'] as int,
      gnaniConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['gnaniConfigured'],
      ),
    );
  }

  _ieflxecy.Room room;

  List<_iw8zamkd.RoomParticipant> participants;

  _imfs6hw9.RoundTally? activeRound;

  List<_iqdn9dpw.PulseMark> recentMarks;

  int pastRoundCount;

  bool gnaniConfigured;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomSnapshot copyWith({
    _ieflxecy.Room? room,
    List<_iw8zamkd.RoomParticipant>? participants,
    _imfs6hw9.RoundTally? activeRound =
        const _UndefinedRoomSnapshot$activeRound(),
    List<_iqdn9dpw.PulseMark>? recentMarks,
    int? pastRoundCount,
    bool? gnaniConfigured,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJson(),
      'participants': participants.toJson(valueToJson: (v) => v.toJson()),
      if (activeRound != null) 'activeRound': activeRound?.toJson(),
      'recentMarks': recentMarks.toJson(valueToJson: (v) => v.toJson()),
      'pastRoundCount': pastRoundCount,
      'gnaniConfigured': gnaniConfigured,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJsonForProtocol(),
      'participants': participants.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (activeRound != null) 'activeRound': activeRound?.toJsonForProtocol(),
      'recentMarks': recentMarks.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'pastRoundCount': pastRoundCount,
      'gnaniConfigured': gnaniConfigured,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedRoomSnapshot$activeRound extends _isc.UndefinedSentinel
    implements _imfs6hw9.RoundTally {
  const _UndefinedRoomSnapshot$activeRound();
}

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required _ieflxecy.Room room,
    required List<_iw8zamkd.RoomParticipant> participants,
    _imfs6hw9.RoundTally? activeRound,
    required List<_iqdn9dpw.PulseMark> recentMarks,
    required int pastRoundCount,
    required bool gnaniConfigured,
  }) : super._(
         room: room,
         participants: participants,
         activeRound: activeRound,
         recentMarks: recentMarks,
         pastRoundCount: pastRoundCount,
         gnaniConfigured: gnaniConfigured,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomSnapshot copyWith({
    _ieflxecy.Room? room,
    List<_iw8zamkd.RoomParticipant>? participants,
    _imfs6hw9.RoundTally? activeRound =
        const _UndefinedRoomSnapshot$activeRound(),
    List<_iqdn9dpw.PulseMark>? recentMarks,
    int? pastRoundCount,
    bool? gnaniConfigured,
  }) {
    return RoomSnapshot(
      room: room ?? this.room.copyWith(),
      participants:
          participants ?? this.participants.map((e0) => e0.copyWith()).toList(),
      activeRound: activeRound is _isc.UndefinedSentinel
          ? this.activeRound?.copyWith()
          : activeRound,
      recentMarks:
          recentMarks ?? this.recentMarks.map((e0) => e0.copyWith()).toList(),
      pastRoundCount: pastRoundCount ?? this.pastRoundCount,
      gnaniConfigured: gnaniConfigured ?? this.gnaniConfigured,
    );
  }
}
