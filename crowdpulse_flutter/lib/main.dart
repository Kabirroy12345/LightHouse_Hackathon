// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'core/theme.dart';
import 'features/landing/landing_screen.dart';
import 'features/room/room_screen.dart';
import 'providers/room_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: CrowdPulseApp()));
}

class CrowdPulseApp extends ConsumerWidget {
  const CrowdPulseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inRoom = ref.watch(roomProvider.select((s) => s.inRoom));

    return MaterialApp(
      title: 'CrowdPulse · Here, Together',
      debugShowCheckedModeBanner: false,
      theme: buildCrowdPulseTheme(),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        child: inRoom
            ? const RoomScreen(key: ValueKey('room'))
            : const LandingScreen(key: ValueKey('landing')),
      ),
    );
  }
}
