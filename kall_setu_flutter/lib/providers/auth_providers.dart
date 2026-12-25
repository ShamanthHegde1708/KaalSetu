import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client_provider.dart';

/// Tracks whether the current session is authenticated against Serverpod.
class AuthStateNotifier extends Notifier<bool> {
  VoidCallback? _listener;

  @override
  bool build() {
    final client = ref.watch(serverpodClientProvider);
    final listenable = client.auth.authInfoListenable;

    void handleAuthChange() {
      state = client.auth.isAuthenticated;
    }

    _listener = handleAuthChange;
    listenable.addListener(handleAuthChange);
    ref.onDispose(() {
      if (_listener != null) {
        listenable.removeListener(_listener!);
      }
    });

    return client.auth.isAuthenticated;
  }

  /// Signs out from the current device and refreshes auth state.
  Future<void> signOut() async {
    final client = ref.read(serverpodClientProvider);
    await client.auth.signOutDevice();
    state = client.auth.isAuthenticated;
  }
}

final isSignedInProvider = NotifierProvider<AuthStateNotifier, bool>(
  AuthStateNotifier.new,
);
