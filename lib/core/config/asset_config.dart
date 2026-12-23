class AssetConfig {
  const AssetConfig._();

  static const String splashScreen = 'assets/images/splash.svg';

  /// Small, already blurred copy of `bg.jpg`. Blurring at build time avoids a
  /// full-screen blur on every frame.
  static const String bgBlurred = 'assets/images/bg_blurred.jpg';
  static const String serviceNotAvailable =
      'assets/images/service_not_available.png';
  static const String onboardingBg1 = 'assets/images/onboarding_bg_1.png';
  static const String onboardingBg2 = 'assets/images/onboarding_bg_2.png';
  static const String onboardingBg3 = 'assets/images/onboarding_bg_3.png';

  static const String appIcon = 'assets/icons/app_icon.svg';
  static const String icGoogle = 'assets/icons/ic_google.svg';
  static const String icFingerprint = 'assets/icons/ic_fingerprint.svg';

  static const String loadingAnimationAssetJson =
      'assets/animations/loading_animation.json';
}
