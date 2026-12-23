import 'package:flutter/material.dart';

/// Shrinks [child] slightly while it is pressed.
class CustomWidgetClickEffect extends StatefulWidget {
  const CustomWidgetClickEffect({
    super.key,
    required this.child,
    this.borderRadius,
    this.onTap,
    this.onLongPress,
  });

  final Widget child;
  final double? borderRadius;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  State<CustomWidgetClickEffect> createState() =>
      _CustomWidgetClickEffectState();
}

class _CustomWidgetClickEffectState extends State<CustomWidgetClickEffect> {
  bool _isPressed = false;

  void _setPressed(bool value) => setState(() => _isPressed = value);

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius;
    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.black.withAlpha(50),
            borderRadius: radius == null ? null : BorderRadius.circular(radius),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
