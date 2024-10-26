import 'package:cavair_descktop/widgets/clickable_animation.dart';
import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  const RoundedButton({super.key, required this.onClick, this.child});

  final VoidCallback? onClick;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClickableAnimation(
      onTap: onClick,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ColoredBox(
          color: Theme.of(context).colorScheme.secondary,
          child: child,
        ),
      ),
    );
  }
}
