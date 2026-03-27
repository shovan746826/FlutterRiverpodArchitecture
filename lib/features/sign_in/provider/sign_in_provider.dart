import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/sign_in_controller.dart';

var signInControllerProvider = ChangeNotifierProvider((ref) {
  SignInController controller = SignInController();
  return controller;
});

var showPasswordProvider = StateProvider.autoDispose<bool>((ref) => false);
var signInValidationProvider = StateProvider.autoDispose<bool>((ref) => false);


