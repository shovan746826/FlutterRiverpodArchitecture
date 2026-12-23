import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final appPreferencesProvider = Provider<AppPreferences>(
  (ref) => AppPreferences(),
);

/// Settings that are not secret. Tokens and passwords belong in `TokenStorage`.
class AppPreferences {
  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<String> _getString(String key) async =>
      (await _prefs).getString(key) ?? '';
  Future<bool> _getBool(String key) async =>
      (await _prefs).getBool(key) ?? false;
  Future<void> _setString(String key, String value) async =>
      (await _prefs).setString(key, value);
  Future<void> _setBool(String key, bool value) async =>
      (await _prefs).setBool(key, value);

  Future<String> getFullName() => _getString('full_name');
  Future<void> setFullName(String value) => _setString('full_name', value);

  Future<String> getNumber() => _getString('number');
  Future<void> setNumber(String value) => _setString('number', value);

  Future<String> getEmail() => _getString('email');
  Future<void> setEmail(String value) => _setString('email', value);

  Future<String> getAvatar() => _getString('avatar');
  Future<void> setAvatar(String value) => _setString('avatar', value);

  Future<bool> isOnboardingLoaded() => _getBool('isOnboardingLoaded');
  Future<void> setOnboardingLoaded(bool value) =>
      _setBool('isOnboardingLoaded', value);

  Future<bool> isAgreementAccepted() => _getBool('isAcceptAgreement');
  Future<void> setAgreementAccepted(bool value) =>
      _setBool('isAcceptAgreement', value);

  Future<void> clear() async => (await _prefs).clear();

  /// Older versions stored the email and PIN under these keys.
  Future<void> removeLegacyCredentials() async {
    final prefs = await _prefs;
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
  }
}
