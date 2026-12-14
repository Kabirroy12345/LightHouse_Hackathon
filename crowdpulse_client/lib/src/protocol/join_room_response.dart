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
import 'room.dart' as _ieflxecy;
import 'room_participant.dart' as _iw8zamkd;
import 'room_snapshot.dart' as _idho5v64;

abstract class JoinRoomResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JoinRoomResponse._({
    required this.room,
    required this.participant,
    required this.joinToken,
    required this.snapshot,
  });

  factory JoinRoomResponse({
    required _ieflxecy.Room room,
    required _iw8zamkd.RoomParticipant participant,
    required String joinToken,
    required _idho5v64.RoomSnapshot snapshot,
  }) = _JoinRoomResponseImpl;

  factory JoinRoomResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return JoinRoomResponse(
      room: _iwh480qd.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['room'],
      ),
      participant: _iwh480qd.Protocol().deserialize<_iw8zamkd.RoomParticipant>(
        jsonSerialization['participant'],
      ),
      joinToken: jsonSerialization['joinToken'] as String,
      snapshot: _iwh480qd.Protocol().deserialize<_idho5v64.RoomSnapshot>(
        jsonSerialization['snapshot'],
      ),
    );
  }

  _ieflxecy.Room room;

  _iw8zamkd.RoomParticipant participant;

  String joinToken;

  _idho5v64.RoomSnapshot snapshot;

  /// Returns a shallow copy of this [JoinRoomResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JoinRoomResponse copyWith({
    _ieflxecy.Room? room,
    _iw8zamkd.RoomParticipant? participant,
    String? joinToken,
    _idho5v64.RoomSnapshot? snapshot,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JoinRoomResponse',
      'room': room.toJson(),
      'participant': participant.toJson(),
      'joinToken': joinToken,
      'snapshot': snapshot.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JoinRoomResponse',
      'room': room.toJsonForProtocol(),
      'participant': participant.toJsonForProtocol(),
      'joinToken': joinToken,
      'snapshot': snapshot.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _JoinRoomResponseImpl extends JoinRoomResponse {
  _JoinRoomResponseImpl({
    required _ieflxecy.Room room,
    required _iw8zamkd.RoomParticipant participant,
    required String joinToken,
    required _idho5v64.RoomSnapshot snapshot,
  }) : super._(
         room: room,
         participant: participant,
         joinToken: joinToken,
         snapshot: snapshot,
       );

  /// Returns a shallow copy of this [JoinRoomResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JoinRoomResponse copyWith({
    _ieflxecy.Room? room,
    _iw8zamkd.RoomParticipant? participant,
    String? joinToken,
    _idho5v64.RoomSnapshot? snapshot,
  }) {
    return JoinRoomResponse(
      room: room ?? this.room.copyWith(),
      participant: participant ?? this.participant.copyWith(),
      joinToken: joinToken ?? this.joinToken,
      snapshot: snapshot ?? this.snapshot.copyWith(),
    );
  }
}
