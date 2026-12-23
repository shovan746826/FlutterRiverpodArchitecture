import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/page/dashboard_screen.dart';
import '../../features/dashboard/presentation/page/transaction_details_screen.dart';
import '../../features/sign_in/presentation/page/sign_in_screen.dart';
import '../../features/splash/presentation/page/splash_screen.dart';
import '../global/global_features/controller/auth_controller.dart';
import '../global/widgets/custom_transition_page.dart';

class RouterPath {
  const RouterPath._();

  static const String splashScreenPath = '/splashScreen';
  static const String signInScreenPath = '/signInScreen';
  static const String dashboardScreenPath = '/dashboardScreen';

  static String transactionDetailsPath(num reference) =>
      '$dashboardScreenPath/transactionDetailsScreen/$reference';
}

final goRouterProvider = Provider<GoRouter>((ref) {
  // Makes the router run `redirect` again whenever the session changes.
  final authChanges = ValueNotifier(ref.read(authControllerProvider));
  ref.listen(authControllerProvider, (_, next) => authChanges.value = next);

  final router = GoRouter(
    debugLogDiagnostics: kDebugMode,
    initialLocation: RouterPath.splashScreenPath,
    refreshListenable: authChanges,
    // Unknown links lead to the start screen, which redirects by session.
    onException: (context, state, router) =>
        router.go(RouterPath.splashScreenPath),
    redirect: (context, state) {
      final location = state.matchedLocation;
      switch (ref.read(authControllerProvider)) {
        case AuthStatus.unknown:
          return RouterPath.splashScreenPath;
        case AuthStatus.signedOut:
          return RouterPath.signInScreenPath;
        case AuthStatus.signedIn:
          final isEntryScreen =
              location == RouterPath.splashScreenPath ||
              location == RouterPath.signInScreenPath;
          return isEntryScreen ? RouterPath.dashboardScreenPath : null;
      }
    },
    routes: [
      GoRoute(
        path: RouterPath.splashScreenPath,
        pageBuilder: (context, state) => buildPageWithTransition(
          state: state,
          transitionType: AppTransitionType.fade,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: RouterPath.signInScreenPath,
        pageBuilder: (context, state) => buildPageWithTransition(
          state: state,
          transitionType: AppTransitionType.fade,
          child: const SignInScreen(),
        ),
      ),
      GoRoute(
        path: RouterPath.dashboardScreenPath,
        pageBuilder: (context, state) => buildPageWithTransition(
          state: state,
          transitionType: AppTransitionType.fade,
          child: const DashboardScreen(),
        ),
        routes: [
          GoRoute(
            path: 'transactionDetailsScreen/:reference',
            pageBuilder: (context, state) => buildPageWithTransition(
              state: state,
              child: TransactionDetailsScreen(
                reference: num.tryParse(state.pathParameters['reference']!),
              ),
            ),
          ),
        ],
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    authChanges.dispose();
  });
  return router;
});
