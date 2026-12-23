import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../config/color_config.dart';
import '../../config/theme_config.dart';

class CustomPinView extends StatelessWidget {
  const CustomPinView({
    super.key,
    required this.validator,
    this.obsecureText = false,
    this.onCompleted,
    this.autoFocus = false,
    this.controller,
    this.enabled = true,
    this.readOnly = false,
    this.pinTheme,
    this.onChanged,
  });

  final TextEditingController? controller;
  final FormFieldValidator<String> validator;
  final Function(String)? onCompleted;
  final bool? obsecureText;
  final bool autoFocus;
  final Function(String)? onChanged;
  final bool enabled;
  final bool readOnly;
  final PinTheme? pinTheme;

  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      validator: validator,
      length: 6,
      readOnly: readOnly,
      autofocus: autoFocus,
      enabled: enabled,
      onChanged: onChanged,
      defaultPinTheme: pinTheme ?? defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      submittedPinTheme: submittedPinTheme,
      preFilledWidget: Text(
        "●",
        style: TextStyle(
          fontSize: 36,
          color: ColorConfig.whiteColor.withValues(alpha: 0.25),
        ),
      ),
      obscureText: obsecureText ?? false,
      showCursor: true,
      onCompleted: onCompleted,
    );
  }
}

class CustomPinViewBottomSheet extends StatefulWidget {
  const CustomPinViewBottomSheet({
    super.key,
    this.obsecureText = true,
    this.onCompleted,
    this.controller,
    this.onChange,
    this.isPinClearNeeded = true,
  });

  final TextEditingController? controller;
  final Function(String)? onCompleted;
  final bool? obsecureText;
  final Function(String)? onChange;
  final bool isPinClearNeeded;

  @override
  State<CustomPinViewBottomSheet> createState() =>
      _CustomPinViewBottomSheetState();
}

class _CustomPinViewBottomSheetState extends State<CustomPinViewBottomSheet> {
  @override
  void initState() {
    super.initState();
    // Once per opening; doing it in build would erase digits while typing.
    if (widget.isPinClearNeeded) widget.controller?.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Pinput(
      enabled: false,
      readOnly: true,
      controller: widget.controller,
      length: 6,
      defaultPinTheme: defaultPinThemeForPin,
      focusedPinTheme: focusedPinThemeForPin,
      submittedPinTheme: submittedPinThemeForPin,
      preFilledWidget: Text(
        "●",
        style: TextStyle(
          fontSize: 20,
          color: ColorConfig.textColorSecondary.withValues(alpha: 0.25),
        ),
      ),
      obscureText: widget.obsecureText ?? true,
      showCursor: false,
      onChanged: widget.onChange,
      onCompleted: widget.onCompleted,
    );
  }
}
