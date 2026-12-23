import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

final localAuthProvider = Provider<LocalAuth>((ref) => LocalAuth());

enum LocalAuthResult { success, failed, unavailable }

class LocalAuth {
  final _auth = LocalAuthentication();

  Future<LocalAuthResult> authenticate() async {
    try {
      final isAuthenticated = await _auth.authenticate(
        localizedReason: 'Confirm your identity to continue',
        biometricOnly: true,
      );
      return isAuthenticated ? LocalAuthResult.success : LocalAuthResult.failed;
    } on LocalAuthException catch (e) {
      debugPrint('Biometric authentication failed: ${e.code}');
      return switch (e.code) {
        LocalAuthExceptionCode.noBiometricHardware ||
        LocalAuthExceptionCode.noBiometricsEnrolled ||
        LocalAuthExceptionCode.noCredentialsSet => LocalAuthResult.unavailable,
        _ => LocalAuthResult.failed,
      };
    }
  }
}
