import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';

import '../../../../core/config/asset_config.dart';
import '../../../../core/config/color_config.dart';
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


  @override
  Widget build(BuildContext context) {

    var controller = ref.watch(signInControllerProvider);
    var showPassword = ref.watch(showPasswordProvider);
    var signInValidation = ref.watch(signInValidationProvider);

    return BackgroundView(
        child: SafeArea(
            child: Scaffold(
              backgroundColor: ColorConfig.transparentColor,
              body: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              SizedBox(
                                height: 24.h,
                              ),

                              Container(
                                width: 72.w,
                                height: 72.h,
                                decoration: BoxDecoration(
                                  gradient: ColorConfig.backgroundGradientColor,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: CustomImageView(
                                  imagePath: AssetConfig.app_icon,
                                  width: 48.w,
                                  height: 48.h,
                                  color: ColorConfig.whiteColor,
                                ),
                              ),

                              SizedBox(
                                height: 24.h,
                              ),

                              Align(
                                alignment: Alignment.center,
                                child: Text('Welcome To BS-23',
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
                                child: Text('Using your email & pin to continue',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.normal,
                                    color: ColorConfig.whiteColor,
                                  ),
                                ),
                              ),

                              SizedBox(
                                height: 24.h,
                              ),

                              glassView(
                                  padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                                  child: Form(
                                    key: controller.formKey,
                                    child: Column(
                                      children: [
                                        InputTextField(
                                          controller: controller.emailController,
                                          labelText: 'Email',
                                          hintText: 'Enter your email',
                                          inputType: TextInputType.emailAddress,
                                          prefixIcon: Icon(Icons.alternate_email,
                                            color: ColorConfig.greyColor,
                                            size: 14.sp,
                                          ),
                                          validator: (value) => isValidEmail(value),
                                          onChanged: (value) {
                                            if (controller.emailController.text.isNotEmpty && controller.passwordController.text.isNotEmpty) {
                                              ref.read(signInValidationProvider.notifier).state = true;
                                            }else{
                                              ref.read(signInValidationProvider.notifier).state = false;
                                            }
                                          }
                                        ),

                                        SizedBox(height: 12.h),

                                        InputTextField(
                                          controller: controller.passwordController,
                                          labelText: 'PIN',
                                          hintText: 'Enter your 6 digit pin',
                                          maxLength: 6,
                                          inputType: TextInputType.number,
                                          obscureText: !showPassword,
                                          prefixIcon: Icon(Icons.password,
                                            color: ColorConfig.greyColor,
                                            size: 14.sp,
                                          ),
                                          suffixIcon: GestureDetector(
                                            onTap: (){
                                              ref.read(showPasswordProvider.notifier).state = !showPassword;
                                            },
                                            child: Icon(showPassword
                                                ? Icons.visibility_outlined
                                                : Icons.visibility_off_outlined,
                                              color: ColorConfig.greyColor,
                                              size: 16.sp,
                                            ),
                                          ),
                                          validator: (value) => isValidPassword(value),
                                          onChanged: (value) {
                                            if (controller.emailController.text.isNotEmpty && controller.passwordController.text.isNotEmpty) {
                                              ref.read(signInValidationProvider.notifier).state = true;
                                            }else{
                                              ref.read(signInValidationProvider.notifier).state = false;
                                            }
                                          },
                                        ),



                                        SizedBox(height: 36.h),

                                        PrimaryButton(
                                            isPrimaryButton: signInValidation,
                                            btnColor: signInValidation ? null : ColorConfig.greyColor.withValues(alpha: .2),
                                            borderColor: signInValidation ? null : ColorConfig.transparentColor,
                                            btnText: "Sign In",
                                            onPressed: (){
                                              if (controller.formKey.currentState!.validate()) {
                                                controller.generateBasicAuthToken(context: context, email: controller.emailController.text, password: controller.passwordController.text);
                                              }
                                            }
                                        ),
                                      ],
                                    ),
                                  )
                              ),

                              SizedBox(
                                height: 24.h,
                              ),
                            ],
                          ).paddingSymmetric(horizontal: 16.w),
                        ),
                      ),
                    ),
                  );
                },
              ),

        )
    )
    );
  }
}
