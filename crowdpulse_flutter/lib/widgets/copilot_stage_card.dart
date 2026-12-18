import 'package:crowdpulse_client/crowdpulse_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme.dart';
import '../providers/room_provider.dart';

class CopilotStageCard extends ConsumerStatefulWidget {
  const CopilotStageCard({super.key});

  @override
  ConsumerState<CopilotStageCard> createState() => _CopilotStageCardState();
}

class _CopilotStageCardState extends ConsumerState<CopilotStageCard> {
  final _goalCtrl = TextEditingController();
  bool _autoExecute = true;
  bool _announceWithVoice = true;

  static const _quickGoals = [
    'Run an Agentic AI quiz',
    'Boost crowd energy with a live poll',
    'Cloud security blitz challenge',
    'Spotlight podium & hype the leader',
  ];

  @override
  void dispose() {
    _goalCtrl.dispose();
    super.dispose();
  }

  Future<void> _triggerCopilot([String? overrideGoal]) async {
    final goal = (overrideGoal ?? _goalCtrl.text).trim();
    if (overrideGoal != null) {
      _goalCtrl.text = overrideGoal;
    }
    await ref
        .read(roomProvider.notifier)
        .runStageCopilot(
          goalPrompt: goal,
          autoExecute: _autoExecute,
          announceWithVoice: _announceWithVoice,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(roomProvider);
    final latestLog = state.copilotLogs.firstOrNull;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF141E2F),
            CrowdPalette.carbon,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: CrowdPalette.violet.withValues(alpha: 0.65),
          width: 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: CrowdPalette.violet.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: CrowdPalette.violet,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AGENTIC AI STAGE CO-PILOT',
                      style: monoStyle(
                        size: 12,
                        color: CrowdPalette.violet,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      state.aiConfigured
                          ? 'Observe -> LLM Reason -> Auto-Execute on Stage'
                          : 'Observe Telemetry -> Policy Reason -> Auto-Execute on Stage',
                      style: const TextStyle(
                        fontSize: 12,
                        color: CrowdPalette.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: CrowdPalette.lime.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  state.aiConfigured ? 'LLM + TOOLS' : 'TELEMETRY AGENT',
                  style: monoStyle(size: 10, color: CrowdPalette.lime),
                ),
              ),
            ],
          ),
          if (state.isHost) ...[
            const SizedBox(height: 14),
            TextField(
              controller: _goalCtrl,
              maxLength: 200,
              decoration: const InputDecoration(
                labelText: 'Co-Pilot Stage Goal (optional)',
                hintText:
                    'e.g., Challenge the crowd on Serverpod architecture or hype the leader',
                counterText: '',
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final goal in _quickGoals)
                  ActionChip(
                    onPressed: state.isCopilotRunning
                        ? null
                        : () => _triggerCopilot(goal),
                    backgroundColor: CrowdPalette.slate,
                    side: BorderSide(
                      color: CrowdPalette.violet.withValues(alpha: 0.45),
                    ),
                    label: Text(
                      goal,
                      style: const TextStyle(
                        color: CrowdPalette.ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 14,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Wrap(
                  spacing: 14,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _autoExecute,
                          activeThumbColor: CrowdPalette.violet,
                          onChanged: (v) => setState(() => _autoExecute = v),
                        ),
                        const Text(
                          'Auto-Execute',
                          style: TextStyle(
                            fontSize: 12,
                            color: CrowdPalette.muted,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: _announceWithVoice,
                          activeThumbColor: CrowdPalette.cyan,
                          onChanged: (v) =>
                              setState(() => _announceWithVoice = v),
                        ),
                        const Text(
                          'Speak Cue',
                          style: TextStyle(
                            fontSize: 12,
                            color: CrowdPalette.muted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FilledButton.icon(
                  onPressed: state.isCopilotRunning
                      ? null
                      : () => _triggerCopilot(),
                  style: FilledButton.styleFrom(
                    backgroundColor: CrowdPalette.violet,
                    foregroundColor: CrowdPalette.obsidian,
                  ),
                  icon: state.isCopilotRunning
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: CrowdPalette.obsidian,
                          ),
                        )
                      : const Icon(Icons.psychology_rounded, size: 18),
                  label: Text(
                    state.isCopilotRunning ? 'PLANNING...' : 'RUN AI CO-PILOT',
                  ),
                ),
              ],
            ),
          ],
          if (latestLog != null) ...[
            const SizedBox(height: 14),
            _AgentTraceCard(log: latestLog),
          ],
        ],
      ),
    );
  }
}

class _AgentTraceCard extends StatelessWidget {
  const _AgentTraceCard({required this.log});

  final CopilotLog log;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CrowdPalette.obsidian,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CrowdPalette.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'LATEST AGENT TRACE',
                style: monoStyle(
                  size: 10,
                  color: CrowdPalette.cyan,
                  letterSpacing: 1.1,
                ),
              ),
              const Spacer(),
              Text(
                log.provider,
                style: monoStyle(size: 10, color: CrowdPalette.muted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _TraceLine(label: 'OBSERVED', value: log.observedSummary),
          const SizedBox(height: 4),
          _TraceLine(label: 'TOOLS', value: log.toolsUsed),
          const SizedBox(height: 4),
          _TraceLine(label: 'REASONING', value: log.reasoning),
          const SizedBox(height: 4),
          _TraceLine(
            label: 'ACTION',
            value:
                '${log.actionType}${log.generatedPrompt != null ? " — ${log.generatedPrompt}" : ""}',
            accent: CrowdPalette.lime,
          ),
        ],
      ),
    );
  }
}

class _TraceLine extends StatelessWidget {
  const _TraceLine({
    required this.label,
    required this.value,
    this.accent = CrowdPalette.ink,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label: ',
            style: monoStyle(size: 11, color: CrowdPalette.violet),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              color: accent,
              fontSize: 12.5,
              height: 1.35,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
