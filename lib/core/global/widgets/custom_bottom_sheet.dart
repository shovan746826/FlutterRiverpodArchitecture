import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/color_config.dart';

class CustomBottomSheet {
  static Future<void> showSheet(
    BuildContext context,
    Widget widget, {
    double? height,
    Decoration? backgroundDecoration,
    bool? isDismissible,
    Function()? onSheetCloseCallBack,
  }) async {
    await showModalBottomSheet(
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      enableDrag: isDismissible ?? true,
      isDismissible: isDismissible ?? true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          topLeft: Radius.circular(16),
        ),
      ),
      context: context,
      builder: (context) {
        return Container(
          height: height,
          decoration:
              backgroundDecoration ??
              BoxDecoration(
                color: ColorConfig.backgroundColorPrimary,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(12.sp),
                  topLeft: Radius.circular(12.sp),
                ),
              ),

          padding: EdgeInsets.fromLTRB(
            16.sp,
            8.sp,
            16.sp,
            8.sp + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 4.sp,
                width: 32.sp,
                margin: EdgeInsets.only(bottom: 16.sp),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(8.sp),
                ),
              ),
              Flexible(child: SingleChildScrollView(child: widget)),
            ],
          ),
        );
      },
    );

    onSheetCloseCallBack?.call();
  }
}
