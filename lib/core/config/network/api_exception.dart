import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// An error whose [message] can be shown to the user.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  factory ApiException.fromDio(DioException error) {
    final statusCode = error.response?.statusCode;
    return ApiException(switch (error.type) {
      DioExceptionType.cancel => 'The request was cancelled.',
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        'The server took too long to respond. Please try again.',
      DioExceptionType.connectionError =>
        'Could not connect. Please check your internet connection.',
      DioExceptionType.badResponse => _messageForResponse(
        statusCode,
        error.response?.data,
      ),
      _ => 'Something went wrong. Please try again.',
    }, statusCode: statusCode);
  }

  final String message;
  final int? statusCode;

  static String _messageForResponse(int? statusCode, dynamic data) {
    if (data is Map && data['message'] is String) {
      return data['message'] as String;
    }
    return switch (statusCode) {
      400 => 'The request was not valid.',
      401 => 'Your session has expired. Please sign in again.',
      403 => 'You do not have permission to do this.',
      404 => 'The requested information was not found.',
      final code? when code >= 500 =>
        'The service is unavailable right now. Please try again later.',
      _ => 'Something went wrong. Please try again.',
    };
  }

  @override
  String toString() => message;
}

/// Text for the user. Unexpected errors, such as a response in the wrong
/// format, are logged and shown as a general message.
String errorMessage(Object error) {
  if (error is ApiException) return error.message;
  debugPrint('Unexpected error: $error');
  return 'Something went wrong. Please try again.';
}
