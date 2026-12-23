import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/config/theme_config.dart';
import '../../../../core/global/global_features/controller/auth_controller.dart';
import '../../../../core/global/widgets/app_background_view.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});
  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // The router leaves this screen as soon as the session is known.
    Future.microtask(
      () => ref.read(authControllerProvider.notifier).restoreSession(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundView(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: DefaultTextStyle(
            style: TextStyle(fontSize: 48.sp, fontFamily: fontFamily),
            child: AnimatedTextKit(
              pause: const Duration(milliseconds: 5),
              repeatForever: false,
              isRepeatingAnimation: false,
              animatedTexts: [
                ScaleAnimatedText(
                  'BrainStation 23',
                  textAlign: TextAlign.center,
                  duration: const Duration(milliseconds: 50),
                ),
                WavyAnimatedText(
                  'BrainStation 23',
                  textAlign: TextAlign.center,
                  speed: const Duration(milliseconds: 60),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
