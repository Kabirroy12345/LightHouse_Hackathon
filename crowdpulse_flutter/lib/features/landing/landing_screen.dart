// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/audio_player.dart';
import '../../core/presets.dart';
import '../../core/theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/room_provider.dart';

class LandingScreen extends ConsumerStatefulWidget {
  const LandingScreen({super.key});

  @override
  ConsumerState<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends ConsumerState<LandingScreen> {
  final _joinCodeCtrl = TextEditingController();
  final _joinNameCtrl = TextEditingController();
  final _roomTitleCtrl = TextEditingController(text: 'LightHouse Live Stage');
  final _hostNameCtrl = TextEditingController();

  String _joinColorHex = CrowdPalette.playerHexColors[1];
  String _hostColorHex = CrowdPalette.playerHexColors[0];
  String _voiceLang = 'en-IN';

  @override
  void initState() {
    super.initState();
    final initialCode = readInitialRoomCodeFromUrl();
    if (initialCode != null) {
      _joinCodeCtrl.text = initialCode;
    }
  }

  @override
  void dispose() {
    _joinCodeCtrl.dispose();
    _joinNameCtrl.dispose();
    _roomTitleCtrl.dispose();
    _hostNameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitJoin() async {
    final code = _joinCodeCtrl.text.trim().toUpperCase();
    final name = _joinNameCtrl.text.trim();
    if (code.length != 6) {
      _showToast('Enter a valid 6-character room code.');
      return;
    }
    if (name.isEmpty) {
      _showToast('Pick a display name so the room can see your pulses.');
      return;
    }
    await ref
        .read(roomProvider.notifier)
        .joinRoom(
          roomCode: code,
          displayName: name,
          colorHex: _joinColorHex,
        );
  }

  Future<void> _submitCreateRoom() async {
    final title = _roomTitleCtrl.text.trim();
    final hostName = _hostNameCtrl.text.trim().isEmpty
        ? 'Stage Host'
        : _hostNameCtrl.text.trim();
    if (title.length < 2) {
      _showToast('Give your stage a title (at least 2 characters).');
      return;
    }
    await ref
        .read(roomProvider.notifier)
        .createRoom(
          title: title,
          hostDisplayName: hostName,
          hostColorHex: _hostColorHex,
          voiceLanguage: _voiceLang,
        );
  }

  void _showToast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authLobbyProvider);
    final roomState = ref.watch(roomProvider);
    final voiceStatus = authState.voiceStatus;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(-0.7, -0.8),
            radius: 1.4,
            colors: [
              Color(0xFF1A2034),
              CrowdPalette.obsidian,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Hero Header
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 12,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: CrowdPalette.vermilion,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.waves_rounded,
                                color: CrowdPalette.obsidian,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CROWDPULSE',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineMedium,
                                ),
                                Text(
                                  'TRACK 01 · HERE, TOGETHER',
                                  style: monoStyle(
                                    size: 11,
                                    color: CrowdPalette.cyan,
                                    letterSpacing: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _TelemetryPill(
                              icon: Icons.bolt_rounded,
                              label: 'SERVERPOD STREAMS',
                              color: CrowdPalette.lime,
                            ),
                            _TelemetryPill(
                              icon: Icons.auto_awesome_rounded,
                              label: 'AGENTIC AI CO-PILOT',
                              color: CrowdPalette.violet,
                            ),
                            _TelemetryPill(
                              icon: Icons.graphic_eq_rounded,
                              label: voiceStatus?.gnaniConfigured == true
                                  ? 'GNANI TIMBRE v3.0'
                                  : 'VOICE CUE READY',
                              color: CrowdPalette.cyan,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Many phones.\nOne synchronized live stage.',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: Text(
                        'Launch a PostgreSQL room on Device 1, scan or type the 6-character code on Device 2+, and fire synchronized neon pulse waves, live light trails, rapid-fire Blitz quizzes, and multilingual Gnani Voice cues together.',
                        style:
                            Theme.of(
                              context,
                            ).textTheme.bodyLarge?.copyWith(
                              color: CrowdPalette.muted,
                            ),
                      ),
                    ),
                    if (roomState.errorMessage != null) ...[
                      const SizedBox(height: 16),
                      _ErrorBanner(
                        message: roomState.errorMessage!,
                        onDismiss: () =>
                            ref.read(roomProvider.notifier).dismissError(),
                      ),
                    ],
                    const SizedBox(height: 26),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 820;
                        final joinCard = _buildJoinCard(roomState.isLoading);
                        final hostCard = _buildHostCard(
                          authState,
                          roomState.isLoading,
                        );
                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 5, child: joinCard),
                              const SizedBox(width: 20),
                              Expanded(flex: 6, child: hostCard),
                            ],
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            joinCard,
                            const SizedBox(height: 20),
                            hostCard,
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJoinCard(bool isLoading) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: CrowdPalette.cyan.withValues(alpha: 0.45),
          width: 1.3,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.qr_code_scanner_rounded,
                color: CrowdPalette.cyan,
              ),
              const SizedBox(width: 10),
              Text(
                'JOIN A LIVE STAGE',
                style: monoStyle(
                  size: 13,
                  color: CrowdPalette.cyan,
                  letterSpacing: 1.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Jump in from any phone in 2 seconds — no waiting.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _joinCodeCtrl,
            textCapitalization: TextCapitalization.characters,
            maxLength: 6,
            style: monoStyle(size: 22, letterSpacing: 5),
            decoration: const InputDecoration(
              labelText: '6-Character Room Code',
              hintText: 'K7P9M2',
              counterText: '',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _joinNameCtrl,
            maxLength: 28,
            decoration: const InputDecoration(
              labelText: 'Your Stage Nickname',
              hintText: 'e.g., Priya, Arjun, Team Alpha',
              counterText: '',
            ),
            onSubmitted: (_) => _submitJoin(),
          ),
          const SizedBox(height: 14),
          Text(
            'PICK YOUR PULSE COLOR',
            style: monoStyle(size: 11, color: CrowdPalette.muted),
          ),
          const SizedBox(height: 8),
          _ColorPickerRow(
            selectedHex: _joinColorHex,
            onSelect: (hex) => setState(() => _joinColorHex = hex),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: isLoading ? null : _submitJoin,
            style: FilledButton.styleFrom(
              backgroundColor: CrowdPalette.cyan,
              foregroundColor: CrowdPalette.obsidian,
            ),
            icon: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: CrowdPalette.obsidian,
                    ),
                  )
                : const Icon(Icons.login_rounded, size: 19),
            label: Text(isLoading ? 'CONNECTING...' : 'ENTER LIVE STAGE'),
          ),
        ],
      ),
    );
  }

  Widget _buildHostCard(AuthLobbyState authState, bool isLoading) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: CrowdPalette.carbon,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: CrowdPalette.vermilion.withValues(alpha: 0.45),
          width: 1.3,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.podcasts_rounded,
                color: CrowdPalette.vermilion,
              ),
              const SizedBox(width: 10),
              Text(
                'HOST A STAGE',
                style: monoStyle(
                  size: 13,
                  color: CrowdPalette.vermilion,
                  letterSpacing: 1.4,
                ),
              ),
              const Spacer(),
              if (authState.isAuthenticated)
                TextButton.icon(
                  onPressed: () =>
                      ref.read(authLobbyProvider.notifier).signOut(),
                  icon: const Icon(Icons.logout_rounded, size: 16),
                  label: const Text('Sign Out'),
                ),
            ],
          ),
          const SizedBox(height: 6),
          if (!authState.isAuthenticated) ...[
            Text(
              'Sign in with Serverpod Auth to create rooms, control rounds, and trigger live voice announcements. On local dev, your 6-digit OTP appears in the server logs; on Serverpod Cloud, it is emailed automatically.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                color: CrowdPalette.slate,
                padding: const EdgeInsets.all(12),
                child: SignInWidget(
                  client: client,
                  onAuthenticated: () {
                    _showToast('Signed in! You can now launch a live stage.');
                  },
                  onError: (err) {
                    _showToast('Sign-in failed: $err');
                  },
                ),
              ),
            ),
          ] else ...[
            Text(
              'Authenticated host ready. Launch a new room or jump back into an active stage.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _roomTitleCtrl,
              maxLength: 60,
              decoration: const InputDecoration(
                labelText: 'Room / Event Title',
                hintText: 'e.g., LightHouse Demo Night',
                counterText: '',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _hostNameCtrl,
                    maxLength: 28,
                    decoration: const InputDecoration(
                      labelText: 'Host Name',
                      hintText: 'e.g., Kabir',
                      counterText: '',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _voiceLang,
                    dropdownColor: CrowdPalette.slate,
                    decoration: const InputDecoration(
                      labelText: 'Voice Language',
                    ),
                    items: kLanguageLabels.entries
                        .map(
                          (e) => DropdownMenuItem(
                            value: e.key,
                            child: Text(
                              e.value,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _voiceLang = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _ColorPickerRow(
              selectedHex: _hostColorHex,
              onSelect: (hex) => setState(() => _hostColorHex = hex),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: isLoading ? null : _submitCreateRoom,
              icon: isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: CrowdPalette.obsidian,
                      ),
                    )
                  : const Icon(Icons.add_circle_outline_rounded, size: 19),
              label: Text(
                isLoading ? 'CREATING...' : 'CREATE & OPEN LIVE STAGE',
              ),
            ),
            const SizedBox(height: 18),
            const Divider(color: CrowdPalette.hairline),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'YOUR HOSTED ROOMS',
                  style: monoStyle(size: 11, color: CrowdPalette.muted),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Refresh rooms',
                  onPressed: () =>
                      ref.read(authLobbyProvider.notifier).refreshHostedRooms(),
                  icon: const Icon(
                    Icons.refresh_rounded,
                    size: 18,
                    color: CrowdPalette.muted,
                  ),
                ),
              ],
            ),
            if (authState.isLoadingHostedRooms)
              const Padding(
                padding: EdgeInsets.all(14),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (authState.error != null)
              Text(
                authState.error!,
                style: const TextStyle(color: Color(0xFFFF5C77)),
              )
            else if (authState.hostedRooms.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'No rooms created yet. Launch your first stage above!',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              Column(
                children: [
                  for (final room in authState.hostedRooms.take(5))
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: CrowdPalette.slate,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: CrowdPalette.hairline),
                        ),
                        child: Text(
                          room.code,
                          style: monoStyle(size: 12, color: CrowdPalette.lime),
                        ),
                      ),
                      title: Text(
                        room.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: CrowdPalette.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        '${room.isActive ? "LIVE" : "ENDED"} · ${room.energyScore} energy',
                        style: monoStyle(
                          size: 11,
                          color: room.isActive
                              ? CrowdPalette.cyan
                              : CrowdPalette.muted,
                        ),
                      ),
                      trailing: OutlinedButton(
                        onPressed: isLoading
                            ? null
                            : () => ref
                                  .read(roomProvider.notifier)
                                  .rejoinAsHost(room.code),
                        child: const Text('OPEN'),
                      ),
                    ),
                ],
              ),
          ],
        ],
      ),
    );
  }
}

class _ColorPickerRow extends StatelessWidget {
  const _ColorPickerRow({
    required this.selectedHex,
    required this.onSelect,
  });

  final String selectedHex;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: [
        for (final hex in CrowdPalette.playerHexColors)
          GestureDetector(
            onTap: () => onSelect(hex),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: CrowdPalette.parseHex(hex),
                shape: BoxShape.circle,
                border: Border.all(
                  color: selectedHex == hex
                      ? CrowdPalette.ink
                      : Colors.transparent,
                  width: 2.8,
                ),
                boxShadow: selectedHex == hex
                    ? [
                        BoxShadow(
                          color: CrowdPalette.parseHex(
                            hex,
                          ).withValues(alpha: 0.5),
                          blurRadius: 10,
                        ),
                      ]
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}

class _TelemetryPill extends StatelessWidget {
  const _TelemetryPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(label, style: monoStyle(size: 11, color: color)),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({
    required this.message,
    required this.onDismiss,
  });

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFF5C77).withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFF5C77)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: Color(0xFFFF5C77),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: CrowdPalette.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: const Icon(Icons.close_rounded, size: 18),
          ),
        ],
      ),
    );
  }
}
