import 'dart:math' as math;

import 'package:crowdpulse_client/crowdpulse_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme.dart';
import '../providers/room_provider.dart';

class PulseStageCanvas extends ConsumerStatefulWidget {
  const PulseStageCanvas({super.key});

  @override
  ConsumerState<PulseStageCanvas> createState() => _PulseStageCanvasState();
}

class _PulseStageCanvasState extends ConsumerState<PulseStageCanvas>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ticker;
  String _selectedTool = 'ripple'; // ripple | stroke | spark | boost
  Offset? _lastDragNorm;
  int _lastSuperPulseSeen = 0;
  DateTime? _superPulseFlashUntil;

  @override
  void initState() {
    super.initState();
    _ticker = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  Offset _normalize(Offset local, Size size) {
    final nx = (local.dx / (size.width <= 0 ? 1 : size.width)).clamp(0.0, 1.0);
    final ny = (local.dy / (size.height <= 0 ? 1 : size.height)).clamp(
      0.0,
      1.0,
    );
    return Offset(nx, ny);
  }

  void _triggerQuickBurst(String kind) {
    final rng = math.Random();
    final x = 0.18 + rng.nextDouble() * 0.64;
    final y = 0.20 + rng.nextDouble() * 0.60;
    ref.read(roomProvider.notifier).sendPulseMark(kind: kind, x: x, y: y);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(roomProvider);
    final room = state.room;
    if (room == null) return const SizedBox.shrink();

    if (state.superPulseCount > _lastSuperPulseSeen) {
      _lastSuperPulseSeen = state.superPulseCount;
      _superPulseFlashUntil = DateTime.now().add(
        const Duration(milliseconds: 1600),
      );
    }

    final isSuperFlash =
        _superPulseFlashUntil != null &&
        DateTime.now().isBefore(_superPulseFlashUntil!);

    final nextMilestone = ((room.energyScore ~/ 25) + 1) * 25;
    final milestoneProgress = (room.energyScore % 25) / 25.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Collective Energy Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: CrowdPalette.carbon,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSuperFlash ? CrowdPalette.lime : CrowdPalette.hairline,
              width: isSuperFlash ? 1.8 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                isSuperFlash ? Icons.bolt_rounded : Icons.waves_rounded,
                color: isSuperFlash
                    ? CrowdPalette.lime
                    : CrowdPalette.vermilion,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isSuperFlash
                              ? 'SUPERPULSE SURGE!'
                              : 'COLLECTIVE CROWD ENERGY',
                          style: monoStyle(
                            size: 11,
                            color: isSuperFlash
                                ? CrowdPalette.lime
                                : CrowdPalette.muted,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text(
                          '${room.energyScore} / $nextMilestone',
                          style: monoStyle(
                            size: 12,
                            color: CrowdPalette.lime,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: isSuperFlash ? 1.0 : milestoneProgress,
                        minHeight: 7,
                        backgroundColor: CrowdPalette.slate,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isSuperFlash
                              ? CrowdPalette.lime
                              : CrowdPalette.vermilion,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (state.isHost) ...[
                const SizedBox(width: 12),
                IconButton.outlined(
                  tooltip: 'Clear shared canvas',
                  onPressed: () =>
                      ref.read(roomProvider.notifier).clearCanvas(),
                  icon: const Icon(Icons.layers_clear_rounded, size: 18),
                  style: IconButton.styleFrom(
                    side: const BorderSide(color: CrowdPalette.hairline),
                    foregroundColor: CrowdPalette.muted,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Interactive Live Stage Canvas
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final stageSize = Size(
                constraints.maxWidth,
                constraints.maxHeight,
              );
              return ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0, -0.15),
                      radius: 1.05,
                      colors: [
                        isSuperFlash
                            ? CrowdPalette.lime.withValues(alpha: 0.16)
                            : const Color(0xFF171E30),
                        CrowdPalette.obsidian,
                      ],
                    ),
                    border: Border.all(
                      color: isSuperFlash
                          ? CrowdPalette.lime
                          : CrowdPalette.hairline,
                      width: isSuperFlash ? 2 : 1.2,
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (details) {
                      if (!room.isActive) return;
                      final norm = _normalize(details.localPosition, stageSize);
                      final kind = _selectedTool == 'stroke'
                          ? 'ripple'
                          : _selectedTool;
                      ref
                          .read(roomProvider.notifier)
                          .sendPulseMark(kind: kind, x: norm.dx, y: norm.dy);
                    },
                    onPanStart: (details) {
                      if (!room.isActive || _selectedTool != 'stroke') return;
                      _lastDragNorm = _normalize(
                        details.localPosition,
                        stageSize,
                      );
                    },
                    onPanUpdate: (details) {
                      if (!room.isActive || _selectedTool != 'stroke') return;
                      final next = _normalize(details.localPosition, stageSize);
                      final prev = _lastDragNorm;
                      if (prev != null && (next - prev).distance > 0.012) {
                        ref
                            .read(roomProvider.notifier)
                            .sendPulseMark(
                              kind: 'stroke',
                              x: prev.dx,
                              y: prev.dy,
                              endX: next.dx,
                              endY: next.dy,
                            );
                        _lastDragNorm = next;
                      }
                    },
                    onPanEnd: (_) => _lastDragNorm = null,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AnimatedBuilder(
                          animation: _ticker,
                          builder: (context, _) {
                            return CustomPaint(
                              painter: _PulseWallPainter(
                                marks: state.marks,
                                nowUtc: DateTime.now().toUtc(),
                                isSuperFlash: isSuperFlash,
                              ),
                            );
                          },
                        ),
                        if (state.marks.isEmpty)
                          Center(
                            child: IgnorePointer(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: CrowdPalette.carbon.withValues(
                                    alpha: 0.82,
                                  ),
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: CrowdPalette.hairline,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.touch_app_rounded,
                                      size: 30,
                                      color: CrowdPalette.cyan,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'TAP OR DRAW TOGETHER',
                                      style: monoStyle(
                                        size: 13,
                                        color: CrowdPalette.ink,
                                        letterSpacing: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Every phone in room ${room.code} sees your live pulse instantaneously.',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        // Top-left mode hint pill
                        Positioned(
                          top: 12,
                          left: 12,
                          child: IgnorePointer(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: CrowdPalette.obsidian.withValues(
                                  alpha: 0.78,
                                ),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: CrowdPalette.hairline,
                                ),
                              ),
                              child: Text(
                                _selectedTool == 'stroke'
                                    ? 'DRAG TO PAINT LIVE LIGHT TRAILS'
                                    : 'TAP ANYWHERE TO FIRE ${_selectedTool.toUpperCase()}',
                                style: monoStyle(
                                  size: 10,
                                  color: CrowdPalette.muted,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        // Bottom Tactile Stage Dock
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _ToolChip(
                  label: 'Pulse Tap',
                  icon: Icons.radio_button_checked_rounded,
                  selected: _selectedTool == 'ripple',
                  accent: CrowdPalette.vermilion,
                  onTap: () => setState(() => _selectedTool = 'ripple'),
                ),
                _ToolChip(
                  label: 'Draw Trail',
                  icon: Icons.gesture_rounded,
                  selected: _selectedTool == 'stroke',
                  accent: CrowdPalette.cyan,
                  onTap: () => setState(() => _selectedTool = 'stroke'),
                ),
                _ToolChip(
                  label: 'Spark',
                  icon: Icons.auto_awesome_rounded,
                  selected: _selectedTool == 'spark',
                  accent: CrowdPalette.amber,
                  onTap: () => setState(() => _selectedTool = 'spark'),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                OutlinedButton.icon(
                  onPressed: room.isActive
                      ? () => _triggerQuickBurst('clap')
                      : null,
                  icon: const Icon(
                    Icons.front_hand_rounded,
                    size: 16,
                    color: CrowdPalette.amber,
                  ),
                  label: const Text('CLAP'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: room.isActive
                      ? () => _triggerQuickBurst('boost')
                      : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: CrowdPalette.lime,
                    foregroundColor: CrowdPalette.obsidian,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  icon: const Icon(Icons.bolt_rounded, size: 18),
                  label: const Text('SURGE +5'),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _ToolChip extends StatelessWidget {
  const _ToolChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: 0.16)
              : CrowdPalette.carbon,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? accent : CrowdPalette.hairline,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: selected ? accent : CrowdPalette.muted),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? CrowdPalette.ink : CrowdPalette.muted,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseWallPainter extends CustomPainter {
  _PulseWallPainter({
    required this.marks,
    required this.nowUtc,
    required this.isSuperFlash,
  });

  final List<PulseMark> marks;
  final DateTime nowUtc;
  final bool isSuperFlash;

  @override
  void paint(Canvas canvas, Size size) {
    // Architectural dot matrix grid
    final gridPaint = Paint()
      ..color = CrowdPalette.hairline.withValues(alpha: 0.42)
      ..style = PaintingStyle.fill;
    const spacing = 28.0;
    for (double x = spacing; x < size.width; x += spacing) {
      for (double y = spacing; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.15, gridPaint);
      }
    }

    if (isSuperFlash) {
      final flashPaint = Paint()
        ..color = CrowdPalette.lime.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.shortestSide * 0.42,
        flashPaint,
      );
    }

    // Draw strokes and live animated pulse rings
    for (final mark in marks) {
      final color = CrowdPalette.parseHex(mark.colorHex);
      final p1 = Offset(mark.x * size.width, mark.y * size.height);

      if (mark.kind == 'stroke' && mark.endX != null && mark.endY != null) {
        final p2 = Offset(mark.endX! * size.width, mark.endY! * size.height);
        final halo = Paint()
          ..color = color.withValues(alpha: 0.25)
          ..strokeWidth = 10
          ..strokeCap = StrokeCap.round;
        final core = Paint()
          ..color = color
          ..strokeWidth = 3.2
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(p1, p2, halo);
        canvas.drawLine(p1, p2, core);
        continue;
      }

      final ageMs = nowUtc.difference(mark.createdAt.toUtc()).inMilliseconds;
      final clampedAge = ageMs < 0 ? 0 : ageMs;
      final isFresh = clampedAge < 3200;

      if (isFresh) {
        final progress = (clampedAge / 3200.0).clamp(0.0, 1.0);
        final fade = (1.0 - progress).clamp(0.0, 1.0);
        final maxRadius = mark.kind == 'boost' ? 120.0 : 84.0;
        final radius = 10.0 + progress * maxRadius;

        final ringPaint = Paint()
          ..color = color.withValues(alpha: fade * 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = mark.kind == 'boost' ? 3.8 : 2.4;
        canvas.drawCircle(p1, radius, ringPaint);

        if (mark.kind == 'spark' || mark.kind == 'boost') {
          final innerRing = Paint()
            ..color = CrowdPalette.ink.withValues(alpha: fade * 0.65)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6;
          canvas.drawCircle(p1, radius * 0.55, innerRing);
        }

        // Participant name tag on fresh pulses
        final label = mark.kind == 'clap'
            ? '${mark.participantName} · CLAP'
            : (mark.kind == 'boost'
                  ? '${mark.participantName} · SURGE!'
                  : mark.participantName);
        final tp = TextPainter(
          text: TextSpan(
            text: label,
            style: TextStyle(
              color: CrowdPalette.ink.withValues(alpha: fade),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              shadows: [
                Shadow(
                  color: CrowdPalette.obsidian.withValues(alpha: fade),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(
          canvas,
          Offset(
            (p1.dx - tp.width / 2).clamp(
              8.0,
              math.max(8.0, size.width - tp.width - 8),
            ),
            (p1.dy - 24 - progress * 16).clamp(8.0, size.height - 22),
          ),
        );
      }

      // Persistent glowing ember dot left behind on the shared wall
      final emberHalo = Paint()
        ..color = color.withValues(alpha: 0.22)
        ..style = PaintingStyle.fill;
      final emberCore = Paint()
        ..color = color.withValues(alpha: 0.88)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(p1, mark.kind == 'boost' ? 10 : 7, emberHalo);
      canvas.drawCircle(p1, mark.kind == 'boost' ? 4.5 : 3.2, emberCore);
    }
  }

  @override
  bool shouldRepaint(covariant _PulseWallPainter oldDelegate) => true;
}
