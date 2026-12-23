import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_image_view.dart';
import 'custom_widget_click_effect.dart';

class CustomImageButtonWithClickEffect extends StatelessWidget {
  const CustomImageButtonWithClickEffect({
    super.key,
    required this.onTap,
    required this.icon,
    this.size = 56,
    this.borderRadius,
  });

  final VoidCallback onTap;
  final String icon;
  final double size;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius;
    return CustomWidgetClickEffect(
      onTap: onTap,
      borderRadius: radius,
      child: SizedBox(
        height: size.h,
        width: size.w,
        child: CustomImageView(
          imagePath: icon,
          radius: radius == null ? null : BorderRadius.circular(radius),
          height: size.h,
          width: size.w,
        ),
      ),
    );
  }
}
