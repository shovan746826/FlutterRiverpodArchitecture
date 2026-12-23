import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/global/global_features/controller/auth_controller.dart';
import '../repository/sign_in_repository.dart';

class SignInController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// On success the router opens the dashboard by itself.
  Future<void> signIn({required String email, required String pin}) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final auth = ref.read(authControllerProvider.notifier);
    final result = await AsyncValue.guard(() async {
      final token = await ref
          .read(signInRepositoryProvider)
          .signIn(email: email, pin: pin);
      await auth.startSession(token);
    });
    if (ref.mounted) state = result;
  }
}
