import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_constant_config.dart';
import '../../../core/config/network/api_exception.dart';

final signInRepositoryProvider = Provider<SignInRepository>(
  (ref) => const SignInRepository(),
);

class SignInRepository {
  const SignInRepository({this.isDemo = AppConstantConfig.demoLogin});

  final bool isDemo;

  /// Returns the access token.
  ///
  /// TODO: call the project's login API here, using `dioProvider`.
  Future<String> signIn({required String email, required String pin}) async {
    if (isDemo) return 'demo-session';
    throw const ApiException('Sign in is not available yet.');
  }
}
