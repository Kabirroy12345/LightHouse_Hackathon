import 'package:crowdpulse_client/crowdpulse_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

class AuthLobbyState {
  const AuthLobbyState({
    required this.isAuthenticated,
    this.isLoadingHostedRooms = false,
    this.hostedRooms = const [],
    this.voiceStatus,
    this.error,
  });

  final bool isAuthenticated;
  final bool isLoadingHostedRooms;
  final List<Room> hostedRooms;
  final VoiceStatus? voiceStatus;
  final String? error;

  AuthLobbyState copyWith({
    bool? isAuthenticated,
    bool? isLoadingHostedRooms,
    List<Room>? hostedRooms,
    VoiceStatus? voiceStatus,
    String? error,
    bool clearError = false,
  }) {
    return AuthLobbyState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoadingHostedRooms: isLoadingHostedRooms ?? this.isLoadingHostedRooms,
      hostedRooms: hostedRooms ?? this.hostedRooms,
      voiceStatus: voiceStatus ?? this.voiceStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthLobbyController extends Notifier<AuthLobbyState> {
  @override
  AuthLobbyState build() {
    client.auth.authInfoListenable.addListener(_onAuthChanged);
    ref.onDispose(() {
      client.auth.authInfoListenable.removeListener(_onAuthChanged);
    });

    final authed = client.auth.isAuthenticated;
    Future.microtask(() async {
      await loadVoiceStatus();
      if (authed) {
        await refreshHostedRooms();
      }
    });

    return AuthLobbyState(isAuthenticated: authed);
  }

  void _onAuthChanged() {
    final authed = client.auth.isAuthenticated;
    state = state.copyWith(
      isAuthenticated: authed,
      hostedRooms: authed ? state.hostedRooms : const [],
      clearError: true,
    );
    if (authed) {
      refreshHostedRooms();
    }
  }

  Future<void> loadVoiceStatus() async {
    try {
      final status = await client.voice.getVoiceStatus();
      state = state.copyWith(voiceStatus: status);
    } catch (_) {
      // Non-fatal; room view shows fallback status if server is unreachable.
    }
  }

  Future<void> refreshHostedRooms() async {
    if (!client.auth.isAuthenticated) return;
    state = state.copyWith(isLoadingHostedRooms: true, clearError: true);
    try {
      final rooms = await client.room.listMyHostedRooms();
      state = state.copyWith(
        isLoadingHostedRooms: false,
        hostedRooms: rooms,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingHostedRooms: false,
        error: _friendlyError(e),
      );
    }
  }

  Future<void> signOut() async {
    await client.auth.signOutDevice();
  }

  String _friendlyError(Object e) {
    if (e is CrowdPulseException) return e.message;
    return 'Could not reach server. Check your connection and retry.';
  }
}

final authLobbyProvider = NotifierProvider<AuthLobbyController, AuthLobbyState>(
  AuthLobbyController.new,
);
