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
import 'package:crowdpulse_server/src/generated/protocol.dart' as _ig612gln;
import 'package:serverpod/serverpod.dart' as _is;
import 'copilot_log.dart' as _ipqhoeos;
import 'pulse_mark.dart' as _iqdn9dpw;
import 'room_participant.dart' as _iw8zamkd;
import 'round_tally.dart' as _imfs6hw9;

abstract class RoomEvent
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RoomEvent._({
    required this.type,
    required this.roomCode,
    this.energyScore,
    this.participant,
    this.pulseMark,
    this.roundTally,
    this.participants,
    this.activeMode,
    this.voiceText,
    this.voiceLanguage,
    this.voiceAudioBase64,
    this.voiceProvider,
    this.copilotLog,
    required this.emittedAt,
  });

  factory RoomEvent({
    required String type,
    required String roomCode,
    int? energyScore,
    _iw8zamkd.RoomParticipant? participant,
    _iqdn9dpw.PulseMark? pulseMark,
    _imfs6hw9.RoundTally? roundTally,
    List<_iw8zamkd.RoomParticipant>? participants,
    String? activeMode,
    String? voiceText,
    String? voiceLanguage,
    String? voiceAudioBase64,
    String? voiceProvider,
    _ipqhoeos.CopilotLog? copilotLog,
    required DateTime emittedAt,
  }) = _RoomEventImpl;

  factory RoomEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomEvent(
      type: jsonSerialization['type'] as String,
      roomCode: jsonSerialization['roomCode'] as String,
      energyScore: jsonSerialization['energyScore'] as int?,
      participant: jsonSerialization['participant'] == null
          ? null
          : _ig612gln.Protocol().deserialize<_iw8zamkd.RoomParticipant>(
              jsonSerialization['participant'],
            ),
      pulseMark: jsonSerialization['pulseMark'] == null
          ? null
          : _ig612gln.Protocol().deserialize<_iqdn9dpw.PulseMark>(
              jsonSerialization['pulseMark'],
            ),
      roundTally: jsonSerialization['roundTally'] == null
          ? null
          : _ig612gln.Protocol().deserialize<_imfs6hw9.RoundTally>(
              jsonSerialization['roundTally'],
            ),
      participants: jsonSerialization['participants'] == null
          ? null
          : _ig612gln.Protocol().deserialize<List<_iw8zamkd.RoomParticipant>>(
              jsonSerialization['participants'],
            ),
      activeMode: jsonSerialization['activeMode'] as String?,
      voiceText: jsonSerialization['voiceText'] as String?,
      voiceLanguage: jsonSerialization['voiceLanguage'] as String?,
      voiceAudioBase64: jsonSerialization['voiceAudioBase64'] as String?,
      voiceProvider: jsonSerialization['voiceProvider'] as String?,
      copilotLog: jsonSerialization['copilotLog'] == null
          ? null
          : _ig612gln.Protocol().deserialize<_ipqhoeos.CopilotLog>(
              jsonSerialization['copilotLog'],
            ),
      emittedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['emittedAt'],
      ),
    );
  }

  String type;

  String roomCode;

  int? energyScore;

  _iw8zamkd.RoomParticipant? participant;

  _iqdn9dpw.PulseMark? pulseMark;

  _imfs6hw9.RoundTally? roundTally;

  List<_iw8zamkd.RoomParticipant>? participants;

  String? activeMode;

  String? voiceText;

  String? voiceLanguage;

  String? voiceAudioBase64;

  String? voiceProvider;

  _ipqhoeos.CopilotLog? copilotLog;

  DateTime emittedAt;

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomEvent copyWith({
    String? type,
    String? roomCode,
    int? energyScore,
    _iw8zamkd.RoomParticipant? participant =
        const _UndefinedRoomEvent$participant(),
    _iqdn9dpw.PulseMark? pulseMark = const _UndefinedRoomEvent$pulseMark(),
    _imfs6hw9.RoundTally? roundTally = const _UndefinedRoomEvent$roundTally(),
    List<_iw8zamkd.RoomParticipant>? participants =
        const _is.$UndefinedList<_iw8zamkd.RoomParticipant>(),
    String? activeMode,
    String? voiceText,
    String? voiceLanguage,
    String? voiceAudioBase64,
    String? voiceProvider,
    _ipqhoeos.CopilotLog? copilotLog = const _UndefinedRoomEvent$copilotLog(),
    DateTime? emittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomEvent',
      'type': type,
      'roomCode': roomCode,
      if (energyScore != null) 'energyScore': energyScore,
      if (participant != null) 'participant': participant?.toJson(),
      if (pulseMark != null) 'pulseMark': pulseMark?.toJson(),
      if (roundTally != null) 'roundTally': roundTally?.toJson(),
      if (participants != null)
        'participants': participants?.toJson(valueToJson: (v) => v.toJson()),
      if (activeMode != null) 'activeMode': activeMode,
      if (voiceText != null) 'voiceText': voiceText,
      if (voiceLanguage != null) 'voiceLanguage': voiceLanguage,
      if (voiceAudioBase64 != null) 'voiceAudioBase64': voiceAudioBase64,
      if (voiceProvider != null) 'voiceProvider': voiceProvider,
      if (copilotLog != null) 'copilotLog': copilotLog?.toJson(),
      'emittedAt': emittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomEvent',
      'type': type,
      'roomCode': roomCode,
      if (energyScore != null) 'energyScore': energyScore,
      if (participant != null) 'participant': participant?.toJsonForProtocol(),
      if (pulseMark != null) 'pulseMark': pulseMark?.toJsonForProtocol(),
      if (roundTally != null) 'roundTally': roundTally?.toJsonForProtocol(),
      if (participants != null)
        'participants': participants?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (activeMode != null) 'activeMode': activeMode,
      if (voiceText != null) 'voiceText': voiceText,
      if (voiceLanguage != null) 'voiceLanguage': voiceLanguage,
      if (voiceAudioBase64 != null) 'voiceAudioBase64': voiceAudioBase64,
      if (voiceProvider != null) 'voiceProvider': voiceProvider,
      if (copilotLog != null) 'copilotLog': copilotLog?.toJsonForProtocol(),
      'emittedAt': emittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRoomEvent$participant extends _is.UndefinedSentinel
    implements _iw8zamkd.RoomParticipant {
  const _UndefinedRoomEvent$participant();
}

class _UndefinedRoomEvent$pulseMark extends _is.UndefinedSentinel
    implements _iqdn9dpw.PulseMark {
  const _UndefinedRoomEvent$pulseMark();
}

class _UndefinedRoomEvent$roundTally extends _is.UndefinedSentinel
    implements _imfs6hw9.RoundTally {
  const _UndefinedRoomEvent$roundTally();
}

class _UndefinedRoomEvent$copilotLog extends _is.UndefinedSentinel
    implements _ipqhoeos.CopilotLog {
  const _UndefinedRoomEvent$copilotLog();
}

class _RoomEventImpl extends RoomEvent {
  _RoomEventImpl({
    required String type,
    required String roomCode,
    int? energyScore,
    _iw8zamkd.RoomParticipant? participant,
    _iqdn9dpw.PulseMark? pulseMark,
    _imfs6hw9.RoundTally? roundTally,
    List<_iw8zamkd.RoomParticipant>? participants,
    String? activeMode,
    String? voiceText,
    String? voiceLanguage,
    String? voiceAudioBase64,
    String? voiceProvider,
    _ipqhoeos.CopilotLog? copilotLog,
    required DateTime emittedAt,
  }) : super._(
         type: type,
         roomCode: roomCode,
         energyScore: energyScore,
         participant: participant,
         pulseMark: pulseMark,
         roundTally: roundTally,
         participants: participants,
         activeMode: activeMode,
         voiceText: voiceText,
         voiceLanguage: voiceLanguage,
         voiceAudioBase64: voiceAudioBase64,
         voiceProvider: voiceProvider,
         copilotLog: copilotLog,
         emittedAt: emittedAt,
       );

  /// Returns a shallow copy of this [RoomEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomEvent copyWith({
    String? type,
    String? roomCode,
    Object? energyScore = _Undefined,
    _iw8zamkd.RoomParticipant? participant =
        const _UndefinedRoomEvent$participant(),
    _iqdn9dpw.PulseMark? pulseMark = const _UndefinedRoomEvent$pulseMark(),
    _imfs6hw9.RoundTally? roundTally = const _UndefinedRoomEvent$roundTally(),
    List<_iw8zamkd.RoomParticipant>? participants =
        const _is.$UndefinedList<_iw8zamkd.RoomParticipant>(),
    Object? activeMode = _Undefined,
    Object? voiceText = _Undefined,
    Object? voiceLanguage = _Undefined,
    Object? voiceAudioBase64 = _Undefined,
    Object? voiceProvider = _Undefined,
    _ipqhoeos.CopilotLog? copilotLog = const _UndefinedRoomEvent$copilotLog(),
    DateTime? emittedAt,
  }) {
    return RoomEvent(
      type: type ?? this.type,
      roomCode: roomCode ?? this.roomCode,
      energyScore: energyScore is int? ? energyScore : this.energyScore,
      participant: participant is _is.UndefinedSentinel
          ? this.participant?.copyWith()
          : participant,
      pulseMark: pulseMark is _is.UndefinedSentinel
          ? this.pulseMark?.copyWith()
          : pulseMark,
      roundTally: roundTally is _is.UndefinedSentinel
          ? this.roundTally?.copyWith()
          : roundTally,
      participants: participants is _is.UndefinedSentinel
          ? this.participants?.map((e0) => e0.copyWith()).toList()
          : participants,
      activeMode: activeMode is String? ? activeMode : this.activeMode,
      voiceText: voiceText is String? ? voiceText : this.voiceText,
      voiceLanguage: voiceLanguage is String?
          ? voiceLanguage
          : this.voiceLanguage,
      voiceAudioBase64: voiceAudioBase64 is String?
          ? voiceAudioBase64
          : this.voiceAudioBase64,
      voiceProvider: voiceProvider is String?
          ? voiceProvider
          : this.voiceProvider,
      copilotLog: copilotLog is _is.UndefinedSentinel
          ? this.copilotLog?.copyWith()
          : copilotLog,
      emittedAt: emittedAt ?? this.emittedAt,
    );
  }
}
