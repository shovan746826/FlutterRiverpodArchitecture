import 'package:flutter/foundation.dart';

class AppConstantConfig {
  const AppConstantConfig._();

  /// Lets any well-formed email and PIN sign in, for development without a
  /// login API. Always off in release builds unless explicitly enabled with
  /// `--dart-define=DEMO_LOGIN=true`.
  static const bool demoLogin = bool.fromEnvironment(
    'DEMO_LOGIN',
    defaultValue: kDebugMode,
  );

  static const Duration minimumSplashDuration = Duration(milliseconds: 1200);
}
