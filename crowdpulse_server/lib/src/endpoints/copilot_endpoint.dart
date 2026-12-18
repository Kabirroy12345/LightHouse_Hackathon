import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/room_service.dart';
import '../services/stage_copilot_service.dart';

/// Host-authorized Agentic AI Stage Co-Pilot endpoint.
///
/// Observes live PostgreSQL room state, plans the highest-impact next action,
/// executes it autonomously across connected devices, and records an auditable
/// reasoning trace in `crowd_copilot_log`.
class CopilotEndpoint extends Endpoint {
  /// Host-only: runs one Observe -> Reason -> Act cycle for the room.
  Future<CopilotActionResult> runStageCopilot(
    Session session, {
    required String roomCode,
    String? goalPrompt,
    bool autoExecute = true,
    bool announceWithVoice = true,
  }) async {
    final room = await RoomService.requireAuthenticatedHost(session, roomCode);
    return StageCopilotService.run(
      session,
      room: room,
      goalPrompt: goalPrompt,
      autoExecute: autoExecute,
      announceWithVoice: announceWithVoice,
    );
  }

  /// Returns recent autonomous AI Co-Pilot decision traces for a room.
  Future<List<CopilotLog>> getCopilotLogs(
    Session session,
    String roomCode,
  ) async {
    final room = await RoomService.requireRoom(session, roomCode);
    return CopilotLog.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 15,
    );
  }
}
