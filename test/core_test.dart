import 'dart:io';

import 'package:bs23/core/config/network/api_exception.dart';
import 'package:bs23/core/config/network/auth_interceptor.dart';
import 'package:bs23/core/config/network/custom_interceptor.dart';
import 'package:bs23/core/global/util/global_function.dart';
import 'package:bs23/features/sign_in/repository/sign_in_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formatNumber keeps the value', () {
    expect(formatNumber(1234.5), '1,234.50');
  });

  test('colorToHex keeps leading zeros', () {
    expect(colorToHex(const Color(0xFF00A86B)), '#00A86B');
  });

  test('ApiException handles errors without a response', () {
    for (final type in DioExceptionType.values) {
      final error = DioException(requestOptions: RequestOptions(), type: type);
      expect(ApiException.fromDio(error).message, isNotEmpty);
    }
  });

  test('sign in fails when demo login is off', () {
    expect(
      const SignInRepository(isDemo: false)
          .signIn(email: 'a@b.co', pin: '123456'),
      throwsA(isA<ApiException>()),
    );
  });

  test('sends the token, hides it in the log, and reports a 401', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    late HttpHeaders sent;
    server.listen((request) {
      sent = request.headers;
      request.response
        ..statusCode = 401
        ..close();
    });

    final log = <String>[];
    var expired = 0;
    final dio = Dio()
      ..interceptors.addAll([
        AuthInterceptor(
          readToken: () => 'tok123',
          onUnauthorized: () => expired++,
        ),
        CustomInterceptor(
          requestHeader: true,
          requestBody: true,
          logPrint: (line) => log.add('$line'),
        ),
      ]);

    await expectLater(
      dio.post<dynamic>(
        'http://127.0.0.1:${server.port}/',
        data: {'pin': '987654'},
      ),
      throwsA(isA<DioException>()),
    );
    expect(sent.value('authorization'), 'Bearer tok123');
    expect(sent.value('responsetype'), isNull);
    expect(expired, 1);
    expect(log.join(), isNot(anyOf(contains('tok123'), contains('987654'))));
  });
}
