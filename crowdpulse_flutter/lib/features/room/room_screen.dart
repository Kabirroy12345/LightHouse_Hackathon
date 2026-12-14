// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme.dart';
import '../../providers/room_provider.dart';
import '../../widgets/blitz_arena_view.dart';
import '../../widgets/podium_leaderboard_view.dart';
import '../../widgets/pulse_stage_canvas.dart';
import '../../widgets/qr_share_dialog.dart';
import '../../widgets/voice_announcer_sheet.dart';

class RoomScreen extends ConsumerStatefulWidget {
  const RoomScreen({super.key});

  @override
  ConsumerState<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends ConsumerState<RoomScreen> {
  String? _guestPeekMode;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(roomProvider);
    final room = state.room;
    if (room == null) return const SizedBox.shrink();

    final effectiveMode = state.isHost
        ? room.activeMode
        : (_guestPeekMode ?? room.activeMode);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Stage Header
              _StageHeader(
                roomTitle: room.title,
                roomCode: room.code,
                isActive: room.isActive,
                isHost: state.isHost,
                isStreamLive: state.isStreamLive,
                participantCount: state.participants.length,
                soundEnabled: state.soundEnabled,
                gnaniConfigured: state.gnaniConfigured,
                onShowQr: () => showQrShareDialog(
                  context,
                  roomCode: room.code,
                  roomTitle: room.title,
                ),
                onOpenVoice: () => showVoiceAnnouncerSheet(context),
                onToggleSound: () =>
                    ref.read(roomProvider.notifier).toggleSound(),
                onLeave: () => ref.read(roomProvider.notifier).leaveRoom(),
                onCloseRoom: state.isHost && room.isActive
                    ? () => ref.read(roomProvider.notifier).closeRoom()
                    : null,
              ),
              const SizedBox(height: 12),
              // Synchronized Mode Bar
              _ModeSwitcherBar(
                activeRoomMode: room.activeMode,
                displayedMode: effectiveMode,
                isHost: state.isHost,
                onSelectMode: (mode) {
                  if (state.isHost) {
                    ref.read(roomProvider.notifier).setRoomMode(mode);
                  } else {
                    setState(() {
                      _guestPeekMode = mode == room.activeMode ? null : mode;
                    });
                  }
                },
              ),
              if (state.lastVoiceText != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: CrowdPalette.cyan.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: CrowdPalette.cyan),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.graphic_eq_rounded,
                        color: CrowdPalette.cyan,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (state.lastVoiceProvider ?? 'LIVE VOICE CUE')
                                  .toUpperCase(),
                              style: monoStyle(
                                size: 10,
                                color: CrowdPalette.cyan,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              state.lastVoiceText!,
                              style: const TextStyle(
                                color: CrowdPalette.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (state.errorMessage != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5C77).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFFF5C77)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: Color(0xFFFF5C77),
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          state.errorMessage!,
                          style: const TextStyle(
                            color: CrowdPalette.ink,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            ref.read(roomProvider.notifier).dismissError(),
                        icon: const Icon(Icons.close_rounded, size: 16),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              // Main Stage + Optional Wide Roster Rail
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final stageWidget = switch (effectiveMode) {
                      'blitz' => const BlitzArenaView(),
                      'podium' => const PodiumLeaderboardView(),
                      _ => const PulseStageCanvas(),
                    };

                    if (constraints.maxWidth >= 960) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 7, child: stageWidget),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 3,
                            child: _LiveCrowdSidebar(
                              onShowQr: () => showQrShareDialog(
                                context,
                                roomCode: room.code,
                                roomTitle: room.title,
                              ),
                              onOpenVoice: () =>
                                  showVoiceAnnouncerSheet(context),
                            ),
                          ),
                        ],
                      );
                    }
                    return stageWidget;
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StageHeader extends StatelessWidget {
  const _StageHeader({
    required this.roomTitle,
    required this.roomCode,
    required this.isActive,
    required this.isHost,
    required this.isStreamLive,
    required this.participantCount,
    required this.soundEnabled,
    required this.gnaniConfigured,
    required this.onShowQr,
    required this.onOpenVoice,
    required this.onToggleSound,
    required this.onLeave,
    this.onCloseRoom,
  });

  final String roomTitle;
  final String roomCode;
  final bool isActive;
  final bool isHost;
  final bool isStreamLive;
  final int participantCount;
  final bool soundEnabled;
  final bool gnaniConfigured;
  final VoidCallback onShowQr;
  final VoidCallback onOpenVoice;
  final VoidCallback onToggleSound;
  final VoidCallback onLeave;
  final VoidCallback? onCloseRoom;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Leave room',
              onPressed: onLeave,
              icon: const Icon(Icons.arrow_back_rounded),
              style: IconButton.styleFrom(
                backgroundColor: CrowdPalette.carbon,
                side: const BorderSide(color: CrowdPalette.hairline),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  roomTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: !isActive
                            ? CrowdPalette.muted
                            : (isStreamLive
                                  ? CrowdPalette.lime
                                  : CrowdPalette.amber),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      !isActive
                          ? 'ENDED'
                          : (isStreamLive ? 'LIVE SYNC' : 'CONNECTING...'),
                      style: monoStyle(
                        size: 10,
                        color: isStreamLive
                            ? CrowdPalette.lime
                            : CrowdPalette.amber,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '$participantCount ${participantCount == 1 ? "DEVICE" : "DEVICES"}',
                      style: monoStyle(size: 10, color: CrowdPalette.muted),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            InkWell(
              onTap: onShowQr,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: CrowdPalette.carbon,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: CrowdPalette.vermilion.withValues(alpha: 0.7),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.qr_code_2_rounded,
                      size: 18,
                      color: CrowdPalette.vermilion,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      roomCode,
                      style: monoStyle(size: 14, letterSpacing: 2),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: isHost ? 'Gnani Voice Announcer' : 'Voice info',
              onPressed: onOpenVoice,
              icon: Icon(
                Icons.record_voice_over_rounded,
                color: gnaniConfigured ? CrowdPalette.lime : CrowdPalette.cyan,
                size: 20,
              ),
              style: IconButton.styleFrom(
                backgroundColor: CrowdPalette.carbon,
                side: const BorderSide(color: CrowdPalette.hairline),
              ),
            ),
            IconButton(
              tooltip: soundEnabled ? 'Mute voice cues' : 'Enable voice cues',
              onPressed: onToggleSound,
              icon: Icon(
                soundEnabled
                    ? Icons.volume_up_rounded
                    : Icons.volume_off_rounded,
                color: soundEnabled ? CrowdPalette.ink : CrowdPalette.muted,
                size: 20,
              ),
              style: IconButton.styleFrom(
                backgroundColor: CrowdPalette.carbon,
                side: const BorderSide(color: CrowdPalette.hairline),
              ),
            ),
            if (onCloseRoom != null)
              OutlinedButton(
                onPressed: onCloseRoom,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFF5C77),
                  side: const BorderSide(color: Color(0xFFFF5C77)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
                child: const Text('END'),
              ),
          ],
        ),
      ],
    );
  }
}

class _ModeSwitcherBar extends StatelessWidget {
  const _ModeSwitcherBar({
    required this.activeRoomMode,
    required this.displayedMode,
    required this.isHost,
    required this.onSelectMode,
  });

  final String activeRoomMode;
  final String displayedMode;
  final bool isHost;
  final ValueChanged<String> onSelectMode;

  @override
  Widget build(BuildContext context) {
    final items = const [
      ('canvas', 'PULSE WALL', Icons.waves_rounded),
      ('blitz', 'BLITZ ARENA', Icons.flash_on_rounded),
      ('podium', 'PODIUM', Icons.emoji_events_rounded),
    ];

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: CrowdPalette.hairline),
      ),
      child: Row(
        children: [
          for (final (id, label, icon) in items)
            Expanded(
              child: InkWell(
                onTap: () => onSelectMode(id),
                borderRadius: BorderRadius.circular(11),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: displayedMode == id
                        ? CrowdPalette.vermilion
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        size: 16,
                        color: displayedMode == id
                            ? CrowdPalette.obsidian
                            : CrowdPalette.muted,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          label,
                          overflow: TextOverflow.ellipsis,
                          style: monoStyle(
                            size: 11,
                            color: displayedMode == id
                                ? CrowdPalette.obsidian
                                : CrowdPalette.muted,
                          ),
                        ),
                      ),
                      if (!isHost &&
                          activeRoomMode == id &&
                          displayedMode != id)
                        Container(
                          margin: const EdgeInsets.only(left: 5),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: CrowdPalette.lime,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LiveCrowdSidebar extends ConsumerWidget {
  const _LiveCrowdSidebar({
    required this.onShowQr,
    required this.onOpenVoice,
  });

  final VoidCallback onShowQr;
  final VoidCallback onOpenVoice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomProvider);
    final room = state.room;
    if (room == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: CrowdPalette.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'CROWD ROSTER',
                style: monoStyle(
                  size: 12,
                  color: CrowdPalette.cyan,
                  letterSpacing: 1.3,
                ),
              ),
              const Spacer(),
              Text(
                '${state.participants.length} LIVE',
                style: monoStyle(size: 11, color: CrowdPalette.lime),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: state.participants.length,
              separatorBuilder: (_, _) =>
                  const Divider(color: CrowdPalette.hairline, height: 12),
              itemBuilder: (context, index) {
                final p = state.participants[index];
                final color = CrowdPalette.parseHex(p.colorHex);
                return Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        p.isHost ? '${p.displayName} ★' : p.displayName,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: CrowdPalette.ink,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    Text(
                      '${p.score}p',
                      style: monoStyle(size: 12, color: CrowdPalette.lime),
                    ),
                  ],
                );
              },
            ),
          ),
          const Divider(color: CrowdPalette.hairline, height: 20),
          OutlinedButton.icon(
            onPressed: onShowQr,
            icon: const Icon(Icons.qr_code_2_rounded, size: 18),
            label: Text('INVITE · ${room.code}'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: onOpenVoice,
            icon: const Icon(
              Icons.graphic_eq_rounded,
              size: 18,
              color: CrowdPalette.cyan,
            ),
            label: Text(
              state.isHost ? 'GNANI VOICE CUE' : 'VOICE STATUS',
            ),
          ),
        ],
      ),
    );
  }
}
