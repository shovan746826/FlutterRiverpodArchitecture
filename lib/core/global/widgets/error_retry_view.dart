import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/asset_config.dart';
import '../../config/color_config.dart';
import 'primary_button.dart';

/// Shown in place of content that failed to load.
class ErrorRetryView extends StatelessWidget {
  const ErrorRetryView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 48.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AssetConfig.serviceNotAvailable, height: 160.h),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: ColorConfig.whiteColor),
            ),
            SizedBox(height: 16.h),
            PrimaryButton(btnText: 'Retry', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
