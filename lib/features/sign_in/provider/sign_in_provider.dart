import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/sign_in_controller.dart';

final signInControllerProvider =
    AsyncNotifierProvider.autoDispose<SignInController, void>(
      SignInController.new,
    );
