import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../util/app_preferences.dart';

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => TokenStorage(ref.watch(appPreferencesProvider)),
);

/// Keeps the access token in the Keychain / Android Keystore.
class TokenStorage {
  TokenStorage(this._preferences);

  final AppPreferences _preferences;
  static const _key = 'access_token';
  final _storage = const FlutterSecureStorage();

  Future<String?> read() async {
    // Older versions kept the email and PIN here in readable form.
    await _preferences.removeLegacyCredentials();
    try {
      return await _storage.read(key: _key);
    } catch (e) {
      // For example a backup restored on a device without the original key.
      debugPrint('Could not read the saved session: $e');
      return null;
    }
  }

  Future<void> write(String token) => _storage.write(key: _key, value: token);

  Future<void> clear() async {
    await _storage.delete(key: _key);
    await _preferences.clear();
  }
}
