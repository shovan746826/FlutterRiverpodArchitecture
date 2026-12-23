import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../global/global_features/controller/auth_controller.dart';
import '../api_config.dart';
import 'auth_interceptor.dart';
import 'custom_interceptor.dart';

/// The single [Dio] instance shared by every repository.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: UrlUtils.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      contentType: Headers.jsonContentType,
    ),
  );

  dio.interceptors.add(
    AuthInterceptor(
      readToken: () => ref.read(authControllerProvider.notifier).token,
      onUnauthorized: () => ref.read(authControllerProvider.notifier).signOut(),
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      CustomInterceptor(requestHeader: true, requestBody: true, maxWidth: 1000),
    );
  }

  ref.onDispose(dio.close);
  return dio;
});
