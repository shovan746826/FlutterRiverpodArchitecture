import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/config/color_config.dart';
import 'core/config/router_config.dart';
import 'core/config/theme_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // optional, usually just portraitUp
  ]);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    // Light icons, because every screen has a dark background.
    SystemUiOverlayStyle.light.copyWith(
      statusBarColor: ColorConfig.transparentColor,
    ),
  );

  await ScreenUtil.ensureScreenSize();

  runApp(
    const ProviderScope(
      // Failed loads show a Retry button instead of retrying in the background.
      retry: noAutomaticRetry,
      child: MyApp(),
    ),
  );
}

Duration? noAutomaticRetry(int retryCount, Object error) => null;

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);

    return ScreenUtilInit(
      designSize: const Size(375, 850),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: goRouter,
          title: 'BS23 Task',
          theme: theme(),
        );
      },
    );
  }
}
