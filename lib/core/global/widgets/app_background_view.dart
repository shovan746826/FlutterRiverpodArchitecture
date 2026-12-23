import 'package:flutter/material.dart';

import '../../config/asset_config.dart';
import '../../config/color_config.dart';

class BackgroundView extends StatelessWidget {
  const BackgroundView({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ColorConfig.primaryColor,
        image: DecorationImage(
          image: const AssetImage(AssetConfig.bgBlurred),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            ColorConfig.backgroundGradientColor_2.withAlpha(30),
            BlendMode.srcOver,
          ),
        ),
      ),
      child: SizedBox.expand(child: child),
    );
  }
}
