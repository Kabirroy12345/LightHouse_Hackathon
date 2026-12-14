// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/presets.dart';
import '../core/theme.dart';
import '../providers/room_provider.dart';

Future<void> showVoiceAnnouncerSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: CrowdPalette.carbon,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      side: BorderSide(color: CrowdPalette.hairline),
    ),
    builder: (_) => const _VoiceAnnouncerBody(),
  );
}

class _VoiceAnnouncerBody extends ConsumerStatefulWidget {
  const _VoiceAnnouncerBody();

  @override
  ConsumerState<_VoiceAnnouncerBody> createState() =>
      _VoiceAnnouncerBodyState();
}

class _VoiceAnnouncerBodyState extends ConsumerState<_VoiceAnnouncerBody> {
  final _textCtrl = TextEditingController(
    text:
        'Welcome to CrowdPulse! Tap the Pulse Wall together to trigger SuperPulse!',
  );
  late String _selectedLang;
  late String _selectedVoice;

  @override
  void initState() {
    super.initState();
    final room = ref.read(roomProvider).room;
    _selectedLang = room?.voiceLanguage ?? 'en-IN';
    _selectedVoice = room?.voiceName ?? 'Shivani';
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(roomProvider);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.graphic_eq_rounded,
                color: CrowdPalette.cyan,
                size: 22,
              ),
              const SizedBox(width: 10),
              Text(
                'GNANI VOICE STAGE',
                style: monoStyle(
                  size: 14,
                  color: CrowdPalette.ink,
                  letterSpacing: 1.3,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color:
                      (state.gnaniConfigured
                              ? CrowdPalette.lime
                              : CrowdPalette.amber)
                          .withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  state.gnaniConfigured
                      ? 'GNANI TIMBRE v3.0 ACTIVE'
                      : 'DEVICE VOICE FALLBACK',
                  style: monoStyle(
                    size: 10,
                    color: state.gnaniConfigured
                        ? CrowdPalette.lime
                        : CrowdPalette.amber,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            state.gnaniConfigured
                ? 'Serverpod Cloud secret `gnaniApiKey` is active. Broadcasts synthesize real Indic/English audio via Gnani Timbre v3.0.'
                : 'Add your Gnani key via `serverpod cloud password set gnaniApiKey` to stream Gnani Timbre v3.0 audio. Until then, devices narrate via built-in browser speech.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedLang,
                  dropdownColor: CrowdPalette.slate,
                  decoration: const InputDecoration(labelText: 'Language'),
                  items: kLanguageLabels.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ),
                      )
                      .toList(),
                  onChanged: state.isHost
                      ? (v) {
                          if (v == null) return;
                          setState(() => _selectedLang = v);
                          ref
                              .read(roomProvider.notifier)
                              .updateVoiceConfig(
                                languageCode: _selectedLang,
                                voiceName: _selectedVoice,
                              );
                        }
                      : null,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _selectedVoice,
                  dropdownColor: CrowdPalette.slate,
                  decoration: const InputDecoration(labelText: 'Timbre Voice'),
                  items: const ['Shivani', 'Avinash']
                      .map(
                        (v) => DropdownMenuItem(value: v, child: Text(v)),
                      )
                      .toList(),
                  onChanged: state.isHost
                      ? (v) {
                          if (v == null) return;
                          setState(() => _selectedVoice = v);
                          ref
                              .read(roomProvider.notifier)
                              .updateVoiceConfig(
                                languageCode: _selectedLang,
                                voiceName: _selectedVoice,
                              );
                        }
                      : null,
                ),
              ),
            ],
          ),
          if (state.isHost) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _textCtrl,
              maxLines: 2,
              maxLength: 280,
              decoration: const InputDecoration(
                labelText: 'Live Stage Announcement',
                hintText: 'Broadcast a voice cue to every phone in this room',
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: state.isSubmitting
                  ? null
                  : () async {
                      final text = _textCtrl.text.trim();
                      if (text.isEmpty) return;
                      final res = await ref
                          .read(roomProvider.notifier)
                          .narrateToRoom(
                            text,
                            languageCode: _selectedLang,
                            voiceName: _selectedVoice,
                          );
                      if (res != null && context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
              style: FilledButton.styleFrom(
                backgroundColor: CrowdPalette.cyan,
                foregroundColor: CrowdPalette.obsidian,
              ),
              icon: const Icon(Icons.campaign_rounded, size: 18),
              label: Text(
                state.isSubmitting
                    ? 'BROADCASTING...'
                    : 'ANNOUNCE TO ALL DEVICES',
              ),
            ),
          ] else ...[
            const SizedBox(height: 14),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Play live host voice announcements'),
              subtitle: const Text('Requires at least one tap on mobile web.'),
              value: state.soundEnabled,
              onChanged: (_) => ref.read(roomProvider.notifier).toggleSound(),
            ),
          ],
        ],
      ),
    );
  }
}
