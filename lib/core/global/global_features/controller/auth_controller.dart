import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/app_constant_config.dart';
import '../repository/token_storage.dart';

enum AuthStatus { unknown, signedOut, signedIn }

final authControllerProvider = NotifierProvider<AuthController, AuthStatus>(
  AuthController.new,
);

/// Owns the session. The router watches it and picks the right screen, so
/// nothing else has to navigate on sign-in or sign-out.
class AuthController extends Notifier<AuthStatus> {
  String? _token;
  String? get token => _token;

  @override
  AuthStatus build() => AuthStatus.unknown;

  /// Restores the saved session. Called once from the splash screen.
  Future<void> restoreSession() async {
    final (token, _) = await (
      ref.read(tokenStorageProvider).read(),
      Future<void>.delayed(AppConstantConfig.minimumSplashDuration),
    ).wait;
    _token = token;
    state = token == null ? AuthStatus.signedOut : AuthStatus.signedIn;
  }

  Future<void> startSession(String token) async {
    await ref.read(tokenStorageProvider).write(token);
    _token = token;
    state = AuthStatus.signedIn;
  }

  Future<void> signOut() async {
    _token = null;
    state = AuthStatus.signedOut;
    try {
      await ref.read(tokenStorageProvider).clear();
    } catch (e) {
      debugPrint('Could not clear the saved session: $e');
    }
  }
}
