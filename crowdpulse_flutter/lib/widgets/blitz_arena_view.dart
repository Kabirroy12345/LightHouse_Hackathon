import 'dart:async';

import 'package:crowdpulse_client/crowdpulse_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/presets.dart';
import '../core/theme.dart';
import '../providers/room_provider.dart';
import 'copilot_stage_card.dart';

class BlitzArenaView extends ConsumerStatefulWidget {
  const BlitzArenaView({super.key});

  @override
  ConsumerState<BlitzArenaView> createState() => _BlitzArenaViewState();
}

class _BlitzArenaViewState extends ConsumerState<BlitzArenaView> {
  Timer? _countdownTimer;
  int _remainingSeconds = 0;
  int? _trackedRoundId;
  DateTime? _adjustedEndsAt;

  // Host custom composer state
  bool _showComposer = false;
  bool _announceWithVoice = true;
  String _customType = 'quiz';
  int _customCorrectIdx = 0;
  int _customDuration = 20;
  final _promptCtrl = TextEditingController();
  final _optCtrls = List.generate(4, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();
    _countdownTimer = Timer.periodic(
      const Duration(milliseconds: 250),
      (_) => _tickCountdown(),
    );
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _promptCtrl.dispose();
    for (final c in _optCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  void _syncRoundTimer(RoundTally? round) {
    if (round == null) {
      _trackedRoundId = null;
      _adjustedEndsAt = null;
      _remainingSeconds = 0;
      return;
    }
    if (_trackedRoundId != round.roundId) {
      _trackedRoundId = round.roundId;
      final remaining = round.endsAt.difference(round.serverNow);
      _adjustedEndsAt = DateTime.now().add(remaining);
      _remainingSeconds = remaining.inSeconds.clamp(0, round.durationSeconds);
    }
  }

  void _tickCountdown() {
    final end = _adjustedEndsAt;
    if (end == null || !mounted) return;
    final next = end.difference(DateTime.now()).inSeconds;
    final clamped = next < 0 ? 0 : next;
    if (clamped != _remainingSeconds) {
      setState(() => _remainingSeconds = clamped);
    }
  }

  Future<void> _launchPreset(BlitzPreset preset) async {
    await ref
        .read(roomProvider.notifier)
        .startRound(
          prompt: preset.prompt,
          roundType: preset.roundType,
          options: preset.options,
          correctOptionIndex: preset.correctOptionIndex,
          durationSeconds: preset.durationSeconds,
          announceWithVoice: _announceWithVoice,
        );
  }

  Future<void> _launchCustom() async {
    final prompt = _promptCtrl.text.trim();
    final options = _optCtrls
        .map((c) => c.text.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (prompt.length < 3 || options.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a question and at least 2 answer options.'),
        ),
      );
      return;
    }
    final safeCorrect = _customType == 'quiz'
        ? _customCorrectIdx.clamp(0, options.length - 1)
        : null;
    final ok = await ref
        .read(roomProvider.notifier)
        .startRound(
          prompt: prompt,
          roundType: _customType,
          options: options,
          correctOptionIndex: safeCorrect,
          durationSeconds: _customDuration,
          announceWithVoice: _announceWithVoice,
        );
    if (ok && mounted) {
      setState(() => _showComposer = false);
      _promptCtrl.clear();
      for (final c in _optCtrls) {
        c.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(roomProvider);
    final round = state.activeRound;
    _syncRoundTimer(round);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (round != null)
            _ActiveRoundCard(
              round: round,
              remainingSeconds: _remainingSeconds,
              myVote: state.currentVoteIndex,
              isHost: state.isHost,
              isSubmitting: state.isSubmitting,
              onVote: (idx) => ref.read(roomProvider.notifier).submitVote(idx),
              onReveal: () =>
                  ref.read(roomProvider.notifier).revealActiveRound(),
            )
          else
            _EmptyBlitzState(isHost: state.isHost),
          if (state.isHost || state.copilotLogs.isNotEmpty) ...[
            const SizedBox(height: 16),
            const CopilotStageCard(),
          ],
          if (state.isHost) ...[
            const SizedBox(height: 16),
            _HostRoundDeck(
              announceWithVoice: _announceWithVoice,
              gnaniConfigured: state.gnaniConfigured,
              showComposer: _showComposer,
              isSubmitting: state.isSubmitting,
              onToggleVoice: (v) => setState(() => _announceWithVoice = v),
              onToggleComposer: () =>
                  setState(() => _showComposer = !_showComposer),
              onLaunchPreset: _launchPreset,
              composerBody: _showComposer
                  ? _buildCustomComposer(state.isSubmitting)
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCustomComposer(bool isSubmitting) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CrowdPalette.obsidian,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CrowdPalette.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'quiz', label: Text('Scored Quiz')),
                  ButtonSegment(value: 'poll', label: Text('Live Poll')),
                ],
                selected: {_customType},
                onSelectionChanged: (v) =>
                    setState(() => _customType = v.first),
              ),
              const Spacer(),
              DropdownButton<int>(
                value: _customDuration,
                dropdownColor: CrowdPalette.slate,
                underline: const SizedBox.shrink(),
                items: const [15, 20, 30, 45]
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text('${s}s timer', style: monoStyle(size: 12)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _customDuration = v);
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _promptCtrl,
            decoration: const InputDecoration(
              labelText: 'Question or Live Poll Prompt',
              hintText: 'e.g., Which feature demo impressed you most?',
            ),
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < 4; i++) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  if (_customType == 'quiz')
                    IconButton(
                      tooltip: 'Mark as correct answer',
                      onPressed: () => setState(() => _customCorrectIdx = i),
                      icon: Icon(
                        _customCorrectIdx == i
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: _customCorrectIdx == i
                            ? CrowdPalette.lime
                            : CrowdPalette.muted,
                      ),
                    ),
                  Expanded(
                    child: TextField(
                      controller: _optCtrls[i],
                      decoration: InputDecoration(
                        hintText:
                            'Option ${String.fromCharCode(65 + i)}${i >= 2 ? " (optional)" : ""}',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 6),
          FilledButton.icon(
            onPressed: isSubmitting ? null : _launchCustom,
            icon: const Icon(Icons.rocket_launch_rounded, size: 18),
            label: Text(isSubmitting ? 'LAUNCHING...' : 'LAUNCH ROUND LIVE'),
          ),
        ],
      ),
    );
  }
}

class _ActiveRoundCard extends StatelessWidget {
  const _ActiveRoundCard({
    required this.round,
    required this.remainingSeconds,
    required this.myVote,
    required this.isHost,
    required this.isSubmitting,
    required this.onVote,
    required this.onReveal,
  });

  final RoundTally round;
  final int remainingSeconds;
  final int? myVote;
  final bool isHost;
  final bool isSubmitting;
  final ValueChanged<int> onVote;
  final VoidCallback onReveal;

  static const _optionAccents = [
    CrowdPalette.vermilion,
    CrowdPalette.cyan,
    CrowdPalette.lime,
    CrowdPalette.amber,
  ];

  @override
  Widget build(BuildContext context) {
    final isRevealed = round.status == 'revealed';
    final isActive = round.status == 'active';
    final canVote = isActive && myVote == null && remainingSeconds > 0;
    final timerRatio = round.durationSeconds > 0
        ? (remainingSeconds / round.durationSeconds).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isRevealed ? CrowdPalette.lime : CrowdPalette.hairline,
          width: isRevealed ? 1.6 : 1.1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color:
                      (round.roundType == 'quiz'
                              ? CrowdPalette.vermilion
                              : CrowdPalette.cyan)
                          .withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  round.roundType == 'quiz' ? 'SCORED QUIZ BLITZ' : 'LIVE POLL',
                  style: monoStyle(
                    size: 11,
                    color: round.roundType == 'quiz'
                        ? CrowdPalette.vermilion
                        : CrowdPalette.cyan,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${round.totalVotes} VOTES',
                style: monoStyle(size: 12, color: CrowdPalette.muted),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: CrowdPalette.slate,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: isRevealed
                        ? CrowdPalette.lime
                        : (remainingSeconds <= 5
                              ? CrowdPalette.vermilion
                              : CrowdPalette.hairline),
                  ),
                ),
                child: Text(
                  isRevealed
                      ? 'REVEALED'
                      : (remainingSeconds > 0
                            ? '${remainingSeconds}s LEFT'
                            : 'TIME UP'),
                  style: monoStyle(
                    size: 12,
                    color: isRevealed
                        ? CrowdPalette.lime
                        : (remainingSeconds <= 5
                              ? CrowdPalette.vermilion
                              : CrowdPalette.ink),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (isActive)
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: timerRatio,
                minHeight: 5,
                backgroundColor: CrowdPalette.slate,
                valueColor: AlwaysStoppedAnimation<Color>(
                  remainingSeconds <= 5
                      ? CrowdPalette.vermilion
                      : CrowdPalette.cyan,
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            round.prompt,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < round.options.length; i++) ...[
            Builder(
              builder: (context) {
                final count = i < round.counts.length ? round.counts[i] : 0;
                final pct = round.totalVotes > 0
                    ? count / round.totalVotes
                    : 0.0;
                final accent = _optionAccents[i % _optionAccents.length];
                final isSelected = myVote == i;
                final isCorrect = isRevealed && round.correctOptionIndex == i;
                final isWrongPick =
                    isRevealed &&
                    round.roundType == 'quiz' &&
                    isSelected &&
                    round.correctOptionIndex != i;

                final borderColor = isCorrect
                    ? CrowdPalette.lime
                    : (isWrongPick
                          ? const Color(0xFFFF5C77)
                          : (isSelected ? accent : CrowdPalette.hairline));

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: canVote && !isSubmitting ? () => onVote(i) : null,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: CrowdPalette.slate,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: borderColor,
                          width: (isCorrect || isSelected) ? 2 : 1,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: pct.clamp(0.0, 1.0),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                color: (isCorrect ? CrowdPalette.lime : accent)
                                    .withValues(alpha: 0.22),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color:
                                        (isCorrect ? CrowdPalette.lime : accent)
                                            .withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    String.fromCharCode(65 + i),
                                    style: monoStyle(
                                      size: 13,
                                      color: isCorrect
                                          ? CrowdPalette.lime
                                          : accent,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    round.options[i],
                                    style: const TextStyle(
                                      color: CrowdPalette.ink,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                if (isCorrect)
                                  const Icon(
                                    Icons.verified_rounded,
                                    color: CrowdPalette.lime,
                                    size: 20,
                                  ),
                                if (isSelected && !isRevealed)
                                  Icon(
                                    Icons.lock_rounded,
                                    color: accent,
                                    size: 16,
                                  ),
                                const SizedBox(width: 8),
                                Text(
                                  '${(pct * 100).round()}% ($count)',
                                  style: monoStyle(
                                    size: 12,
                                    color: CrowdPalette.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  myVote != null
                      ? (isRevealed
                            ? (round.roundType == 'quiz' &&
                                      round.correctOptionIndex == myVote
                                  ? 'Nailed it! Speed bonus added to your podium score.'
                                  : 'Round revealed — check the live leaderboard!')
                            : 'Answer locked in! Live votes are streaming in real time.')
                      : (isActive
                            ? 'Tap an option to lock in your response (faster answers earn bonus points!).'
                            : 'Waiting for the host to launch the next round.'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              if (isHost && isActive) ...[
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: isSubmitting ? null : onReveal,
                  style: FilledButton.styleFrom(
                    backgroundColor: CrowdPalette.lime,
                    foregroundColor: CrowdPalette.obsidian,
                  ),
                  icon: const Icon(Icons.visibility_rounded, size: 18),
                  label: const Text('REVEAL & SCORE'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyBlitzState extends StatelessWidget {
  const _EmptyBlitzState({required this.isHost});

  final bool isHost;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: CrowdPalette.hairline),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.flash_on_rounded,
            size: 38,
            color: CrowdPalette.amber,
          ),
          const SizedBox(height: 10),
          Text(
            isHost ? 'READY TO LAUNCH A BLITZ ROUND' : 'STANDING BY FOR HOST',
            style: monoStyle(size: 13, letterSpacing: 1.4),
          ),
          const SizedBox(height: 6),
          Text(
            isHost
                ? 'Pick a 1-tap starter round below or compose a custom quiz/poll to light up every device at once.'
                : 'As soon as the host starts a Quiz or Poll round, it appears here simultaneously with a synced timer.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _HostRoundDeck extends StatelessWidget {
  const _HostRoundDeck({
    required this.announceWithVoice,
    required this.gnaniConfigured,
    required this.showComposer,
    required this.isSubmitting,
    required this.onToggleVoice,
    required this.onToggleComposer,
    required this.onLaunchPreset,
    this.composerBody,
  });

  final bool announceWithVoice;
  final bool gnaniConfigured;
  final bool showComposer;
  final bool isSubmitting;
  final ValueChanged<bool> onToggleVoice;
  final VoidCallback onToggleComposer;
  final ValueChanged<BlitzPreset> onLaunchPreset;
  final Widget? composerBody;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CrowdPalette.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'HOST BLITZ DECK',
                style: monoStyle(
                  size: 12,
                  color: CrowdPalette.amber,
                  letterSpacing: 1.3,
                ),
              ),
              const Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.record_voice_over_rounded,
                    size: 16,
                    color: announceWithVoice
                        ? CrowdPalette.cyan
                        : CrowdPalette.muted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    gnaniConfigured ? 'Gnani Voice' : 'Voice Cue',
                    style: const TextStyle(
                      fontSize: 12,
                      color: CrowdPalette.muted,
                    ),
                  ),
                  Switch(
                    value: announceWithVoice,
                    activeTrackColor: CrowdPalette.cyan.withValues(alpha: 0.45),
                    activeThumbColor: CrowdPalette.cyan,
                    onChanged: onToggleVoice,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in kBlitzPresets)
                ActionChip(
                  onPressed: isSubmitting ? null : () => onLaunchPreset(preset),
                  backgroundColor: CrowdPalette.slate,
                  side: BorderSide(
                    color: preset.roundType == 'quiz'
                        ? CrowdPalette.vermilion.withValues(alpha: 0.55)
                        : CrowdPalette.cyan.withValues(alpha: 0.55),
                  ),
                  avatar: Icon(
                    preset.roundType == 'quiz'
                        ? Icons.quiz_rounded
                        : Icons.bar_chart_rounded,
                    size: 16,
                    color: preset.roundType == 'quiz'
                        ? CrowdPalette.vermilion
                        : CrowdPalette.cyan,
                  ),
                  label: Text(
                    preset.label,
                    style: const TextStyle(
                      color: CrowdPalette.ink,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              OutlinedButton.icon(
                onPressed: onToggleComposer,
                icon: Icon(
                  showComposer ? Icons.close_rounded : Icons.add_rounded,
                  size: 16,
                ),
                label: Text(showComposer ? 'Hide Custom' : 'Custom Round'),
              ),
            ],
          ),
          ?composerBody,
        ],
      ),
    );
  }
}
