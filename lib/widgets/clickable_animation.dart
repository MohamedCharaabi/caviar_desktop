import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ClickableAnimation extends HookWidget {
  const ClickableAnimation({
    required this.child,
    this.enabled = true,
    super.key,
    this.onTap,
    this.borderRadius,
    this.useInkWell = true,
  });

  final VoidCallback? onTap;
  final bool enabled;
  final Widget child;
  final BorderRadius? borderRadius;
  final bool useInkWell;

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 200),
    );
    final animation =
        Tween<double>(begin: 1, end: .95).animate(animationController);

    void onClick() {
      if (!enabled) return;
      if (enabled) {
        animationController.forward().whenComplete(animationController.reverse);

        onTap?.call();
      }
    }

    if (useInkWell) {
      return InkWell(
        borderRadius: borderRadius,
        onTap: onClick,
        child: ScaleTransition(
          scale: animation,
          child: child,
        ),
      );
    }
    return GestureDetector(
      onTap: onClick,
      child: ScaleTransition(
        scale: animation,
        child: child,
      ),
    );
  }
}
