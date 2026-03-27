import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class LocalAuth {
  static final _auth = LocalAuthentication();

  /// Checks if device supports biometrics and has them enrolled
  static Future<bool> _isBiometricAvailable() async {
    try {
      final isDeviceSupported = await _auth.isDeviceSupported();
      final canCheckBiometrics = await _auth.canCheckBiometrics;
      final biometrics = await _auth.getAvailableBiometrics();
      return isDeviceSupported && canCheckBiometrics && biometrics.isNotEmpty;
    } catch (e) {
      print("Error checking biometrics: $e");
      return false;
    }
  }

  /// Gets list of available biometrics
  static Future<List<BiometricType>> getBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      print("Error getting biometrics: $e");
      return <BiometricType>[];
    }
  }

  /// Authenticates user using biometrics
  static Future<bool> authenticate() async {
    final isAvailable = await _isBiometricAvailable();
    print("Is biometric available: $isAvailable");

    if (!isAvailable) return false;

    try {
      return await _auth.authenticate(
        localizedReason: 'Scan your fingerprint to authenticate',
        options: const AuthenticationOptions(
          biometricOnly: true,
          useErrorDialogs: true,
          stickyAuth: false,
          sensitiveTransaction: true,
        ),
      );
    } on PlatformException catch (e) {
      print("Authentication failed: $e");
      return false;
    }
  }
}

