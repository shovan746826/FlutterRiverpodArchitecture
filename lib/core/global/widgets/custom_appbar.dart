import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../config/color_config.dart';

enum TitleAlignment { left, center }

class GlobalAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlobalAppBar({
    super.key,
    this.title,
    this.titleColor = ColorConfig.textColorDark,
    this.titleAlignment = TitleAlignment.center,
    this.titleFontWeight = FontWeight.normal,
    this.iconThemeColor = Colors.white,
    this.backgroundColor = Colors.transparent,
    this.customIcon,
    this.onBackPressed,
  });

  final String? title;
  final Color titleColor;
  final TitleAlignment titleAlignment;
  final FontWeight titleFontWeight;
  final Color iconThemeColor;
  final Color backgroundColor;
  final Widget? customIcon;
  final VoidCallback? onBackPressed;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      iconTheme: IconThemeData(color: iconThemeColor),
      automaticallyImplyLeading: false,
      leading: Navigator.canPop(context)
          ? IconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
              onPressed: onBackPressed ?? () => Navigator.maybePop(context),
            )
          : null,
      centerTitle: titleAlignment == TitleAlignment.center,
      title: Text(
        title ?? '',
        style: TextStyle(
          fontSize: 16.sp,
          color: titleColor,
          fontWeight: titleFontWeight,
        ),
      ),
      actions: [?customIcon],
    );
  }
}
