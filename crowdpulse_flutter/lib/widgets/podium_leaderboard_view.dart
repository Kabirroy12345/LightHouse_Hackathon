import 'package:crowdpulse_client/crowdpulse_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme.dart';
import '../providers/room_provider.dart';

class PodiumLeaderboardView extends ConsumerWidget {
  const PodiumLeaderboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomProvider);
    final players = state.participants;
    final meId = state.me?.id;

    if (players.isEmpty) {
      return Center(
        child: Text(
          'No participants in the room yet.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    final top3 = players.take(3).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  CrowdPalette.slate,
                  CrowdPalette.carbon,
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: CrowdPalette.hairline),
            ),
            child: Column(
              children: [
                Text(
                  'LIVE STAGE PODIUM',
                  style: monoStyle(
                    size: 12,
                    color: CrowdPalette.amber,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (top3.length >= 2)
                      Expanded(
                        child: _PodiumColumn(
                          rank: 2,
                          player: top3[1],
                          height: 108,
                          accent: CrowdPalette.cyan,
                        ),
                      ),
                    Expanded(
                      child: _PodiumColumn(
                        rank: 1,
                        player: top3[0],
                        height: 142,
                        accent: CrowdPalette.amber,
                      ),
                    ),
                    if (top3.length >= 3)
                      Expanded(
                        child: _PodiumColumn(
                          rank: 3,
                          player: top3[2],
                          height: 86,
                          accent: CrowdPalette.vermilion,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: CrowdPalette.carbon,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: CrowdPalette.hairline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ALL DEVICES IN ROOM (${players.length})',
                  style: monoStyle(
                    size: 11,
                    color: CrowdPalette.muted,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                for (var i = 0; i < players.length; i++) ...[
                  _ParticipantRow(
                    rank: i + 1,
                    player: players[i],
                    isMe: players[i].id == meId,
                  ),
                  if (i < players.length - 1)
                    const Divider(color: CrowdPalette.hairline, height: 14),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  const _PodiumColumn({
    required this.rank,
    required this.player,
    required this.height,
    required this.accent,
  });

  final int rank;
  final RoomParticipant player;
  final double height;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final playerColor = CrowdPalette.parseHex(player.colorHex);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: rank == 1 ? 26 : 21,
            backgroundColor: playerColor.withValues(alpha: 0.24),
            child: Text(
              player.displayName.isNotEmpty
                  ? player.displayName[0].toUpperCase()
                  : '?',
              style: monoStyle(
                size: rank == 1 ? 20 : 16,
                color: playerColor,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            player.displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: CrowdPalette.ink,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${player.score} pts',
            style: monoStyle(size: 12, color: accent),
          ),
          const SizedBox(height: 8),
          Container(
            height: height,
            width: double.infinity,
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  accent.withValues(alpha: 0.30),
                  accent.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14),
              ),
              border: Border.all(color: accent.withValues(alpha: 0.65)),
            ),
            child: Text(
              '#$rank',
              style: monoStyle(size: 20, color: accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _ParticipantRow extends StatelessWidget {
  const _ParticipantRow({
    required this.rank,
    required this.player,
    required this.isMe,
  });

  final int rank;
  final RoomParticipant player;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final color = CrowdPalette.parseHex(player.colorHex);
    return Row(
      children: [
        SizedBox(
          width: 28,
          child: Text(
            '#$rank',
            style: monoStyle(
              size: 12,
              color: rank <= 3 ? CrowdPalette.amber : CrowdPalette.muted,
            ),
          ),
        ),
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  player.displayName,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: CrowdPalette.ink,
                    fontWeight: isMe ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
              ),
              if (player.isHost) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: CrowdPalette.vermilion.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'HOST',
                    style: monoStyle(size: 9, color: CrowdPalette.vermilion),
                  ),
                ),
              ],
              if (isMe) ...[
                const SizedBox(width: 6),
                Text(
                  '(you)',
                  style: monoStyle(size: 10, color: CrowdPalette.cyan),
                ),
              ],
            ],
          ),
        ),
        Text(
          '${player.pulseCount} pulses',
          style: monoStyle(size: 11, color: CrowdPalette.muted),
        ),
        const SizedBox(width: 14),
        Text(
          '${player.score} pts',
          style: monoStyle(size: 13, color: CrowdPalette.lime),
        ),
      ],
    );
  }
}
