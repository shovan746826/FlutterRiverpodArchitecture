import 'package:bs23/features/dashboard/presentation/page/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/model/response/TransactionListResponseModel.dart';
import '../../features/dashboard/presentation/page/transaction_details_screen.dart';
import '../../features/sign_in/presentation/page/sign_in_screen.dart';
import '../../features/splash/presentation/page/splash_screen.dart';
import '../global/widgets/custom_transition_page.dart';
import '../global/widgets/system_maintainence_screen.dart';


const String splashScreen = "/splashScreen";
const String signInScreen = "/signInScreen";
const String systemMaintenanceScreen = "/systemMaintenanceScreen";

const String dashboardScreen = "/dashboardScreen";
const String transactionDetailsScreen = "/transactionDetailsScreen";




var goRouter = GoRouter(
    navigatorKey: Get.key,
    debugLogDiagnostics: true,
    initialLocation: splashScreen,
    routes: [
      GoRoute(
          path: splashScreen,
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            transitionType: AppTransitionType.fade, // 👈 fade for splash
            child: SplashScreen(),
          ),
      ),

      GoRoute(
          path: signInScreen,
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            child: SignInScreen(),
          ),
      ),

      GoRoute(
          path: systemMaintenanceScreen,
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            child: SystemMaintenanceScreen(),
          ),
      ),

      GoRoute(
          path: dashboardScreen,
          pageBuilder: (context, state) => buildPageWithTransition(
            context: context,
            state: state,
            child: DashboardScreen(),
          ),
        routes: [
          GoRoute(
              path: transactionDetailsScreen,
              pageBuilder: (context, state) {
                final item = state.extra as TransactionListResponseModel;
                return buildPageWithTransition(
                  context: context,
                  state: state,
                  child: TransactionDetailsScreen(item: item,),
                );
              },
          ),
        ]
      ),

    ]
);

class RouterPath {
  static const String splashScreenPath = splashScreen;
  static const String signInScreenPath = signInScreen;
  static const String systemMaintenanceScreenPath = systemMaintenanceScreen;
  static const String dashboardScreenPath = dashboardScreen;
  static const String transactionDetailsPath = "$dashboardScreen$transactionDetailsScreen";

}
