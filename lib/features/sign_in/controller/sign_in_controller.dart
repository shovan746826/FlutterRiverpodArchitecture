import 'dart:convert';

import 'package:bs23/core/global/util/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/config/router_config.dart';
import '../../../core/global/global_features/controller/base_controller.dart';

class SignInController extends BaseController{


  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();


  Future<bool> generateBasicAuthToken({
    required BuildContext context,
    required String email,
    required String password,
  }) async{
    final credentials = '$email:$password';
    final encoded = base64Encode(utf8.encode(credentials));
    SharedPreference.storeAccessToken(encoded);
    context.pushReplacement(RouterPath.dashboardScreenPath);
    return true;
  }
}
