/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:crowdpulse_client/src/protocol/copilot_log.dart' as _i0v6nca4;
import 'package:crowdpulse_client/src/protocol/room.dart' as _ic59lxg0;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'copilot_action_result.dart' as _ins12te9;
import 'copilot_log.dart' as _ipqhoeos;
import 'crowd_pulse_exception.dart' as _iomftu0u;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'join_room_response.dart' as _i2fajtwe;
import 'pulse_mark.dart' as _iqdn9dpw;
import 'room.dart' as _ieflxecy;
import 'room_event.dart' as _iruib8ha;
import 'room_participant.dart' as _iw8zamkd;
import 'room_round.dart' as _ihbric4e;
import 'room_snapshot.dart' as _idho5v64;
import 'round_tally.dart' as _imfs6hw9;
import 'round_vote.dart' as _i8717v6z;
import 'voice_narration_result.dart' as _i57764iy;
import 'voice_status.dart' as _iiepmy64;
export 'copilot_action_result.dart';
export 'copilot_log.dart';
export 'crowd_pulse_exception.dart';
export 'greetings/greeting.dart';
export 'join_room_response.dart';
export 'pulse_mark.dart';
export 'room.dart';
export 'room_event.dart';
export 'room_participant.dart';
export 'room_round.dart';
export 'room_snapshot.dart';
export 'round_tally.dart';
export 'round_vote.dart';
export 'voice_narration_result.dart';
export 'voice_status.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ins12te9.CopilotActionResult>,
          _isc.getType<_ipqhoeos.CopilotLog>,
          _isc.getType<_iomftu0u.CrowdPulseException>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i2fajtwe.JoinRoomResponse>,
          _isc.getType<_iqdn9dpw.PulseMark>,
          _isc.getType<_ieflxecy.Room>,
          _isc.getType<_iruib8ha.RoomEvent>,
          _isc.getType<_iw8zamkd.RoomParticipant>,
          _isc.getType<_ihbric4e.RoomRound>,
          _isc.getType<_idho5v64.RoomSnapshot>,
          _isc.getType<_imfs6hw9.RoundTally>,
          _isc.getType<_i8717v6z.RoundVote>,
          _isc.getType<_i57764iy.VoiceNarrationResult>,
          _isc.getType<_iiepmy64.VoiceStatus>,
          _isc.getType<_ins12te9.CopilotActionResult?>,
          _isc.getType<_ipqhoeos.CopilotLog?>,
          _isc.getType<_iomftu0u.CrowdPulseException?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i2fajtwe.JoinRoomResponse?>,
          _isc.getType<_iqdn9dpw.PulseMark?>,
          _isc.getType<_ieflxecy.Room?>,
          _isc.getType<_iruib8ha.RoomEvent?>,
          _isc.getType<_iw8zamkd.RoomParticipant?>,
          _isc.getType<_ihbric4e.RoomRound?>,
          _isc.getType<_idho5v64.RoomSnapshot?>,
          _isc.getType<_imfs6hw9.RoundTally?>,
          _isc.getType<_i8717v6z.RoundVote?>,
          _isc.getType<_i57764iy.VoiceNarrationResult?>,
          _isc.getType<_iiepmy64.VoiceStatus?>,
          _isc.getType<List<_iw8zamkd.RoomParticipant>>,
          _isc.getType<List<_iw8zamkd.RoomParticipant>?>,
          _isc.getType<List<_iqdn9dpw.PulseMark>>,
          _isc.getType<List<_ipqhoeos.CopilotLog>>,
          _isc.getType<List<_ipqhoeos.CopilotLog>?>,
          _isc.getType<List<String>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_i0v6nca4.CopilotLog>>,
          _isc.getType<List<_ic59lxg0.Room>>,
          _isc.getType<List<String>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CopilotActionResult',
          'CopilotLog',
          'CrowdPulseException',
          'Greeting',
          'JoinRoomResponse',
          'PulseMark',
          'Room',
          'RoomEvent',
          'RoomParticipant',
          'RoomRound',
          'RoomSnapshot',
          'RoundTally',
          'RoundVote',
          'VoiceNarrationResult',
          'VoiceStatus',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ins12te9.CopilotActionResult) {
      return _ins12te9.CopilotActionResult.fromJson(data) as T;
    }
    if (t == _ipqhoeos.CopilotLog) {
      return _ipqhoeos.CopilotLog.fromJson(data) as T;
    }
    if (t == _iomftu0u.CrowdPulseException) {
      return _iomftu0u.CrowdPulseException.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i2fajtwe.JoinRoomResponse) {
      return _i2fajtwe.JoinRoomResponse.fromJson(data) as T;
    }
    if (t == _iqdn9dpw.PulseMark) {
      return _iqdn9dpw.PulseMark.fromJson(data) as T;
    }
    if (t == _ieflxecy.Room) {
      return _ieflxecy.Room.fromJson(data) as T;
    }
    if (t == _iruib8ha.RoomEvent) {
      return _iruib8ha.RoomEvent.fromJson(data) as T;
    }
    if (t == _iw8zamkd.RoomParticipant) {
      return _iw8zamkd.RoomParticipant.fromJson(data) as T;
    }
    if (t == _ihbric4e.RoomRound) {
      return _ihbric4e.RoomRound.fromJson(data) as T;
    }
    if (t == _idho5v64.RoomSnapshot) {
      return _idho5v64.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _imfs6hw9.RoundTally) {
      return _imfs6hw9.RoundTally.fromJson(data) as T;
    }
    if (t == _i8717v6z.RoundVote) {
      return _i8717v6z.RoundVote.fromJson(data) as T;
    }
    if (t == _i57764iy.VoiceNarrationResult) {
      return _i57764iy.VoiceNarrationResult.fromJson(data) as T;
    }
    if (t == _iiepmy64.VoiceStatus) {
      return _iiepmy64.VoiceStatus.fromJson(data) as T;
    }
    if (t == _isc.getType<_ins12te9.CopilotActionResult?>()) {
      return (data != null
              ? _ins12te9.CopilotActionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipqhoeos.CopilotLog?>()) {
      return (data != null ? _ipqhoeos.CopilotLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iomftu0u.CrowdPulseException?>()) {
      return (data != null
              ? _iomftu0u.CrowdPulseException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2fajtwe.JoinRoomResponse?>()) {
      return (data != null ? _i2fajtwe.JoinRoomResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqdn9dpw.PulseMark?>()) {
      return (data != null ? _iqdn9dpw.PulseMark.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iruib8ha.RoomEvent?>()) {
      return (data != null ? _iruib8ha.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw8zamkd.RoomParticipant?>()) {
      return (data != null ? _iw8zamkd.RoomParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihbric4e.RoomRound?>()) {
      return (data != null ? _ihbric4e.RoomRound.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idho5v64.RoomSnapshot?>()) {
      return (data != null ? _idho5v64.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imfs6hw9.RoundTally?>()) {
      return (data != null ? _imfs6hw9.RoundTally.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8717v6z.RoundVote?>()) {
      return (data != null ? _i8717v6z.RoundVote.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i57764iy.VoiceNarrationResult?>()) {
      return (data != null
              ? _i57764iy.VoiceNarrationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iiepmy64.VoiceStatus?>()) {
      return (data != null ? _iiepmy64.VoiceStatus.fromJson(data) : null) as T;
    }
    if (t == List<_iw8zamkd.RoomParticipant>) {
      return (data as List)
              .map((e) => deserialize<_iw8zamkd.RoomParticipant>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iw8zamkd.RoomParticipant>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iw8zamkd.RoomParticipant>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iqdn9dpw.PulseMark>) {
      return (data as List)
              .map((e) => deserialize<_iqdn9dpw.PulseMark>(e))
              .toList()
          as T;
    }
    if (t == List<_ipqhoeos.CopilotLog>) {
      return (data as List)
              .map((e) => deserialize<_ipqhoeos.CopilotLog>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ipqhoeos.CopilotLog>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ipqhoeos.CopilotLog>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i0v6nca4.CopilotLog>) {
      return (data as List)
              .map((e) => deserialize<_i0v6nca4.CopilotLog>(e))
              .toList()
          as T;
    }
    if (t == List<_ic59lxg0.Room>) {
      return (data as List).map((e) => deserialize<_ic59lxg0.Room>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ins12te9.CopilotActionResult => 'CopilotActionResult',
      _ipqhoeos.CopilotLog => 'CopilotLog',
      _iomftu0u.CrowdPulseException => 'CrowdPulseException',
      _izw8z7ou.Greeting => 'Greeting',
      _i2fajtwe.JoinRoomResponse => 'JoinRoomResponse',
      _iqdn9dpw.PulseMark => 'PulseMark',
      _ieflxecy.Room => 'Room',
      _iruib8ha.RoomEvent => 'RoomEvent',
      _iw8zamkd.RoomParticipant => 'RoomParticipant',
      _ihbric4e.RoomRound => 'RoomRound',
      _idho5v64.RoomSnapshot => 'RoomSnapshot',
      _imfs6hw9.RoundTally => 'RoundTally',
      _i8717v6z.RoundVote => 'RoundVote',
      _i57764iy.VoiceNarrationResult => 'VoiceNarrationResult',
      _iiepmy64.VoiceStatus => 'VoiceStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('crowdpulse.', '');
    }

    switch (data) {
      case _ins12te9.CopilotActionResult():
        return 'CopilotActionResult';
      case _ipqhoeos.CopilotLog():
        return 'CopilotLog';
      case _iomftu0u.CrowdPulseException():
        return 'CrowdPulseException';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i2fajtwe.JoinRoomResponse():
        return 'JoinRoomResponse';
      case _iqdn9dpw.PulseMark():
        return 'PulseMark';
      case _ieflxecy.Room():
        return 'Room';
      case _iruib8ha.RoomEvent():
        return 'RoomEvent';
      case _iw8zamkd.RoomParticipant():
        return 'RoomParticipant';
      case _ihbric4e.RoomRound():
        return 'RoomRound';
      case _idho5v64.RoomSnapshot():
        return 'RoomSnapshot';
      case _imfs6hw9.RoundTally():
        return 'RoundTally';
      case _i8717v6z.RoundVote():
        return 'RoundVote';
      case _i57764iy.VoiceNarrationResult():
        return 'VoiceNarrationResult';
      case _iiepmy64.VoiceStatus():
        return 'VoiceStatus';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CopilotActionResult') {
      return deserialize<_ins12te9.CopilotActionResult>(data['data']);
    }
    if (dataClassName == 'CopilotLog') {
      return deserialize<_ipqhoeos.CopilotLog>(data['data']);
    }
    if (dataClassName == 'CrowdPulseException') {
      return deserialize<_iomftu0u.CrowdPulseException>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'JoinRoomResponse') {
      return deserialize<_i2fajtwe.JoinRoomResponse>(data['data']);
    }
    if (dataClassName == 'PulseMark') {
      return deserialize<_iqdn9dpw.PulseMark>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_ieflxecy.Room>(data['data']);
    }
    if (dataClassName == 'RoomEvent') {
      return deserialize<_iruib8ha.RoomEvent>(data['data']);
    }
    if (dataClassName == 'RoomParticipant') {
      return deserialize<_iw8zamkd.RoomParticipant>(data['data']);
    }
    if (dataClassName == 'RoomRound') {
      return deserialize<_ihbric4e.RoomRound>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_idho5v64.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'RoundTally') {
      return deserialize<_imfs6hw9.RoundTally>(data['data']);
    }
    if (dataClassName == 'RoundVote') {
      return deserialize<_i8717v6z.RoundVote>(data['data']);
    }
    if (dataClassName == 'VoiceNarrationResult') {
      return deserialize<_i57764iy.VoiceNarrationResult>(data['data']);
    }
    if (dataClassName == 'VoiceStatus') {
      return deserialize<_iiepmy64.VoiceStatus>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('crowdpulse', this);
    _iacc.Protocol().registerHostProtocol('crowdpulse', this);
  }

  @override
  String getModuleName() => 'crowdpulse';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
