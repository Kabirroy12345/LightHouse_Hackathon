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
import 'copilot_log.dart' as _ipqhoeos;
import 'room.dart' as _ieflxecy;
import 'round_tally.dart' as _imfs6hw9;

abstract class CopilotActionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CopilotActionResult._({
    required this.log,
    this.launchedRound,
    required this.updatedRoom,
  });

  factory CopilotActionResult({
    required _ipqhoeos.CopilotLog log,
    _imfs6hw9.RoundTally? launchedRound,
    required _ieflxecy.Room updatedRoom,
  }) = _CopilotActionResultImpl;

  factory CopilotActionResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return CopilotActionResult(
      log: _iwh480qd.Protocol().deserialize<_ipqhoeos.CopilotLog>(
        jsonSerialization['log'],
      ),
      launchedRound: jsonSerialization['launchedRound'] == null
          ? null
          : _iwh480qd.Protocol().deserialize<_imfs6hw9.RoundTally>(
              jsonSerialization['launchedRound'],
            ),
      updatedRoom: _iwh480qd.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['updatedRoom'],
      ),
    );
  }

  _ipqhoeos.CopilotLog log;

  _imfs6hw9.RoundTally? launchedRound;

  _ieflxecy.Room updatedRoom;

  /// Returns a shallow copy of this [CopilotActionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CopilotActionResult copyWith({
    _ipqhoeos.CopilotLog? log,
    _imfs6hw9.RoundTally? launchedRound =
        const _UndefinedCopilotActionResult$launchedRound(),
    _ieflxecy.Room? updatedRoom,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CopilotActionResult',
      'log': log.toJson(),
      if (launchedRound != null) 'launchedRound': launchedRound?.toJson(),
      'updatedRoom': updatedRoom.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CopilotActionResult',
      'log': log.toJsonForProtocol(),
      if (launchedRound != null)
        'launchedRound': launchedRound?.toJsonForProtocol(),
      'updatedRoom': updatedRoom.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCopilotActionResult$launchedRound extends _isc.UndefinedSentinel
    implements _imfs6hw9.RoundTally {
  const _UndefinedCopilotActionResult$launchedRound();
}

class _CopilotActionResultImpl extends CopilotActionResult {
  _CopilotActionResultImpl({
    required _ipqhoeos.CopilotLog log,
    _imfs6hw9.RoundTally? launchedRound,
    required _ieflxecy.Room updatedRoom,
  }) : super._(
         log: log,
         launchedRound: launchedRound,
         updatedRoom: updatedRoom,
       );

  /// Returns a shallow copy of this [CopilotActionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CopilotActionResult copyWith({
    _ipqhoeos.CopilotLog? log,
    _imfs6hw9.RoundTally? launchedRound =
        const _UndefinedCopilotActionResult$launchedRound(),
    _ieflxecy.Room? updatedRoom,
  }) {
    return CopilotActionResult(
      log: log ?? this.log.copyWith(),
      launchedRound: launchedRound is _isc.UndefinedSentinel
          ? this.launchedRound?.copyWith()
          : launchedRound,
      updatedRoom: updatedRoom ?? this.updatedRoom.copyWith(),
    );
  }
}
