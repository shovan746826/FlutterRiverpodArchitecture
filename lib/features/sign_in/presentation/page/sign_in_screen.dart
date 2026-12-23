import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/config/network/api_exception.dart';
import '../../../../core/config/asset_config.dart';
import '../../../../core/config/color_config.dart';
import '../../../../core/global/util/global_function.dart';
import '../../../../core/global/util/global_validation.dart';
import '../../../../core/global/widgets/app_background_view.dart';
import '../../../../core/global/widgets/common_widgets.dart';
import '../../../../core/global/widgets/custom_image_view.dart';
import '../../../../core/global/widgets/input_text_field.dart';
import '../../../../core/global/widgets/primary_button.dart';
import '../../provider/sign_in_provider.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  // Form objects belong to the screen, so they are disposed along with it.
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _pinController = TextEditingController();
  bool _showPin = false;

  @override
  void dispose() {
    _emailController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;
    hideKeyboard();
    ref
        .read(signInControllerProvider.notifier)
        .signIn(email: _emailController.text.trim(), pin: _pinController.text);
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(signInControllerProvider).isLoading;

    ref.listen(signInControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showMessage(context, errorMessage(next.error!));
      }
    });

    return BackgroundView(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: ColorConfig.transparentColor,
          body: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 24.h),

                          Container(
                            width: 72.w,
                            height: 72.h,
                            decoration: BoxDecoration(
                              gradient: ColorConfig.backgroundGradientColor,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: CustomImageView(
                              imagePath: AssetConfig.appIcon,
                              width: 48.w,
                              height: 48.h,
                              color: ColorConfig.whiteColor,
                            ),
                          ),

                          SizedBox(height: 24.h),

                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Welcome To BS-23',
                              style: TextStyle(
                                fontSize: 36.sp,
                                fontWeight: FontWeight.bold,
                                color: ColorConfig.whiteColor,
                              ),
                            ),
                          ),

                          SizedBox(height: 8.h),

                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Using your email & pin to continue',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.normal,
                                color: ColorConfig.whiteColor,
                              ),
                            ),
                          ),

                          SizedBox(height: 24.h),

                          glassView(
                            padding: EdgeInsets.symmetric(
                              vertical: 16.h,
                              horizontal: 16.w,
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  InputTextField(
                                    controller: _emailController,
                                    labelText: 'Email',
                                    hintText: 'Enter your email',
                                    inputType: TextInputType.emailAddress,
                                    prefixIcon: Icon(
                                      Icons.alternate_email,
                                      color: ColorConfig.greyColor,
                                      size: 14.sp,
                                    ),
                                    validator: isValidEmail,
                                  ),

                                  SizedBox(height: 12.h),

                                  InputTextField(
                                    controller: _pinController,
                                    labelText: 'PIN',
                                    hintText: 'Enter your 6 digit pin',
                                    maxLength: 6,
                                    inputType: TextInputType.number,
                                    obscureText: !_showPin,
                                    prefixIcon: Icon(
                                      Icons.password,
                                      color: ColorConfig.greyColor,
                                      size: 14.sp,
                                    ),
                                    suffixIcon: GestureDetector(
                                      onTap: () {
                                        setState(() => _showPin = !_showPin);
                                      },
                                      child: Icon(
                                        _showPin
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        color: ColorConfig.greyColor,
                                        size: 16.sp,
                                      ),
                                    ),
                                    validator: isValidPassword,
                                  ),

                                  SizedBox(height: 36.h),

                                  ListenableBuilder(
                                    listenable: Listenable.merge([
                                      _emailController,
                                      _pinController,
                                    ]),
                                    builder: (context, _) {
                                      final canSubmit =
                                          !isLoading &&
                                          _emailController.text.isNotEmpty &&
                                          _pinController.text.isNotEmpty;
                                      return PrimaryButton(
                                        isPrimaryButton: canSubmit,
                                        btnTextColor: ColorConfig.whiteColor,
                                        btnColor: canSubmit
                                            ? null
                                            : ColorConfig.greyColor.withValues(
                                                alpha: .2,
                                              ),
                                        borderColor: canSubmit
                                            ? null
                                            : ColorConfig.transparentColor,
                                        btnText: isLoading
                                            ? 'Signing In...'
                                            : 'Sign In',
                                        onPressed: canSubmit ? _signIn : null,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 24.h),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
