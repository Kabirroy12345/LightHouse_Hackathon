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
import 'package:crowdpulse_server/src/generated/copilot_log.dart' as _i0bhsg9j;
import 'package:crowdpulse_server/src/generated/room.dart' as _i2tmg6rw;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ins12te9.CopilotActionResult>,
          _is.getType<_ipqhoeos.CopilotLog>,
          _is.getType<_iomftu0u.CrowdPulseException>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i2fajtwe.JoinRoomResponse>,
          _is.getType<_iqdn9dpw.PulseMark>,
          _is.getType<_ieflxecy.Room>,
          _is.getType<_iruib8ha.RoomEvent>,
          _is.getType<_iw8zamkd.RoomParticipant>,
          _is.getType<_ihbric4e.RoomRound>,
          _is.getType<_idho5v64.RoomSnapshot>,
          _is.getType<_imfs6hw9.RoundTally>,
          _is.getType<_i8717v6z.RoundVote>,
          _is.getType<_i57764iy.VoiceNarrationResult>,
          _is.getType<_iiepmy64.VoiceStatus>,
          _is.getType<_ins12te9.CopilotActionResult?>,
          _is.getType<_ipqhoeos.CopilotLog?>,
          _is.getType<_iomftu0u.CrowdPulseException?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i2fajtwe.JoinRoomResponse?>,
          _is.getType<_iqdn9dpw.PulseMark?>,
          _is.getType<_ieflxecy.Room?>,
          _is.getType<_iruib8ha.RoomEvent?>,
          _is.getType<_iw8zamkd.RoomParticipant?>,
          _is.getType<_ihbric4e.RoomRound?>,
          _is.getType<_idho5v64.RoomSnapshot?>,
          _is.getType<_imfs6hw9.RoundTally?>,
          _is.getType<_i8717v6z.RoundVote?>,
          _is.getType<_i57764iy.VoiceNarrationResult?>,
          _is.getType<_iiepmy64.VoiceStatus?>,
          _is.getType<List<_iw8zamkd.RoomParticipant>>,
          _is.getType<List<_iw8zamkd.RoomParticipant>?>,
          _is.getType<List<_iqdn9dpw.PulseMark>>,
          _is.getType<List<_ipqhoeos.CopilotLog>>,
          _is.getType<List<_ipqhoeos.CopilotLog>?>,
          _is.getType<List<String>>,
          _is.getType<List<int>>,
          _is.getType<List<_i0bhsg9j.CopilotLog>>,
          _is.getType<List<_i2tmg6rw.Room>>,
          _is.getType<List<String>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'crowd_copilot_log',
      dartName: 'CopilotLog',
      schema: 'public',
      module: 'crowdpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'goalPrompt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'observedSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toolsUsed',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reasoning',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actionType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'generatedPrompt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'voiceCue',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'provider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'autoExecuted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_copilot_log_fk_0',
          columns: ['roomId'],
          referenceTable: 'crowd_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crowd_copilot_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crowd_participant',
      dartName: 'RoomParticipant',
      schema: 'public',
      module: 'crowdpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'joinToken',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'pulseCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isHost',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_participant_fk_0',
          columns: ['roomId'],
          referenceTable: 'crowd_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crowd_participant_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'crowd_participant_token_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'joinToken',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crowd_pulse_mark',
      dartName: 'PulseMark',
      schema: 'public',
      module: 'crowdpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'ripple\'',
        ),
        _isp.ColumnDefinition(
          name: 'x',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'y',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'endX',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'endY',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_pulse_mark_fk_0',
          columns: ['roomId'],
          referenceTable: 'crowd_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_pulse_mark_fk_1',
          columns: ['participantId'],
          referenceTable: 'crowd_participant',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crowd_pulse_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crowd_room',
      dartName: 'Room',
      schema: 'public',
      module: 'crowdpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostUserId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'hostName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'activeMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'canvas\'',
        ),
        _isp.ColumnDefinition(
          name: 'energyScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'voiceLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'en-IN\'',
        ),
        _isp.ColumnDefinition(
          name: 'voiceName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Shivani\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crowd_room_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crowd_round',
      dartName: 'RoomRound',
      schema: 'public',
      module: 'crowdpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'prompt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'roundType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'quiz\'',
        ),
        _isp.ColumnDefinition(
          name: 'optionsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'correctOptionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'durationSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '20',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endsAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_round_fk_0',
          columns: ['roomId'],
          referenceTable: 'crowd_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crowd_round_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crowd_round_vote',
      dartName: 'RoundVote',
      schema: 'public',
      module: 'crowdpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roundId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'optionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pointsAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'votedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_round_vote_fk_0',
          columns: ['roundId'],
          referenceTable: 'crowd_round',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'crowd_round_vote_fk_1',
          columns: ['participantId'],
          referenceTable: 'crowd_participant',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crowd_vote_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roundId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ins12te9.CopilotActionResult?>()) {
      return (data != null
              ? _ins12te9.CopilotActionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipqhoeos.CopilotLog?>()) {
      return (data != null ? _ipqhoeos.CopilotLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iomftu0u.CrowdPulseException?>()) {
      return (data != null
              ? _iomftu0u.CrowdPulseException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2fajtwe.JoinRoomResponse?>()) {
      return (data != null ? _i2fajtwe.JoinRoomResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqdn9dpw.PulseMark?>()) {
      return (data != null ? _iqdn9dpw.PulseMark.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iruib8ha.RoomEvent?>()) {
      return (data != null ? _iruib8ha.RoomEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw8zamkd.RoomParticipant?>()) {
      return (data != null ? _iw8zamkd.RoomParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihbric4e.RoomRound?>()) {
      return (data != null ? _ihbric4e.RoomRound.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idho5v64.RoomSnapshot?>()) {
      return (data != null ? _idho5v64.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imfs6hw9.RoundTally?>()) {
      return (data != null ? _imfs6hw9.RoundTally.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8717v6z.RoundVote?>()) {
      return (data != null ? _i8717v6z.RoundVote.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i57764iy.VoiceNarrationResult?>()) {
      return (data != null
              ? _i57764iy.VoiceNarrationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iiepmy64.VoiceStatus?>()) {
      return (data != null ? _iiepmy64.VoiceStatus.fromJson(data) : null) as T;
    }
    if (t == List<_iw8zamkd.RoomParticipant>) {
      return (data as List)
              .map((e) => deserialize<_iw8zamkd.RoomParticipant>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_iw8zamkd.RoomParticipant>?>()) {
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
    if (t == _is.getType<List<_ipqhoeos.CopilotLog>?>()) {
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
    if (t == List<_i0bhsg9j.CopilotLog>) {
      return (data as List)
              .map((e) => deserialize<_i0bhsg9j.CopilotLog>(e))
              .toList()
          as T;
    }
    if (t == List<_i2tmg6rw.Room>) {
      return (data as List).map((e) => deserialize<_i2tmg6rw.Room>(e)).toList()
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('crowdpulse', this);
    _iacs.Protocol().registerHostProtocol('crowdpulse', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ipqhoeos.CopilotLog:
        return _ipqhoeos.CopilotLog.t;
      case _iqdn9dpw.PulseMark:
        return _iqdn9dpw.PulseMark.t;
      case _ieflxecy.Room:
        return _ieflxecy.Room.t;
      case _iw8zamkd.RoomParticipant:
        return _iw8zamkd.RoomParticipant.t;
      case _ihbric4e.RoomRound:
        return _ihbric4e.RoomRound.t;
      case _i8717v6z.RoundVote:
        return _i8717v6z.RoundVote.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
