import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

enum AppTransitionType {
  fade,
  slideFromRight,
  slideFromLeft,
  slideFromBottom,
  scale,
}

Page<T> buildPageWithTransition<T>({
  required GoRouterState state,
  required Widget child,
  int durationMilliseconds = 300,
  AppTransitionType transitionType = AppTransitionType.slideFromRight,
}) {
  if (transitionType == AppTransitionType.slideFromRight) {
    // Moves the previous page along with it and supports swiping back.
    return CupertinoPage<T>(key: state.pageKey, child: child);
  }

  final duration = Duration(milliseconds: durationMilliseconds);
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = animation.drive(CurveTween(curve: Curves.easeOutCubic));

      Widget slideFrom(Offset begin) => SlideTransition(
        position: curved.drive(Tween(begin: begin, end: Offset.zero)),
        child: child,
      );

      return switch (transitionType) {
        AppTransitionType.fade => FadeTransition(opacity: curved, child: child),
        AppTransitionType.scale => ScaleTransition(scale: curved, child: child),
        AppTransitionType.slideFromRight => slideFrom(const Offset(1, 0)),
        AppTransitionType.slideFromLeft => slideFrom(const Offset(-1, 0)),
        AppTransitionType.slideFromBottom => slideFrom(const Offset(0, 1)),
      };
    },
  );
}
