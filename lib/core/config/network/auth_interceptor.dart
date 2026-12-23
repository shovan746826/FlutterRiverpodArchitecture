import 'package:dio/dio.dart';

/// Adds the access token to each request and reports expired sessions.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required this.readToken, required this.onUnauthorized});

  final String? Function() readToken;
  final void Function() onUnauthorized;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = readToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // A 401 while signed out is a failed login, not an expired session.
    if (err.response?.statusCode == 401 && readToken() != null) {
      onUnauthorized();
    }
    handler.next(err);
  }
}
