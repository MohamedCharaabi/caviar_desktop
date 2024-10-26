import 'package:cavair_descktop/core/constants/defaults.dart';
import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/responsive_size.dart';
import 'package:cavair_descktop/widgets/default_shadow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconTile extends StatefulWidget {
  const IconTile({
    super.key,
    this.activeIconSrc,
    this.inactiveIconSrc,
    required this.onPressed,
    this.isActive = false,
    this.isSubmenu = false,
  });

  final String? inactiveIconSrc, activeIconSrc;
  final VoidCallback onPressed;
  final bool isActive, isSubmenu;

  @override
  State<IconTile> createState() => _IconTileState();
}

class _IconTileState extends State<IconTile> {
  bool _isHover = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onPressed,
      onHover: (value) {
        setState(() {
          _isHover = value;
        });
      },
      child: Container(
        width: 48,
        height: 48,
        padding: const EdgeInsets.all(AppDefaults.padding * 0.25),
        decoration: BoxDecoration(
            color: widget.isActive
                ? context.colorScheme.secondary
                : _isHover
                    ? Colors.grey.shade200
                    : null,
            borderRadius: BorderRadius.circular(AppDefaults.borderRadius),
            boxShadow: widget.isActive ? defaultShadow() : null),
        child: widget.activeIconSrc != null
            ? Center(
                child: SvgPicture.asset(
                  (widget.isActive || widget.inactiveIconSrc == null)
                      ? widget.activeIconSrc!
                      : widget.inactiveIconSrc!,
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                      widget.isActive
                          ? Theme.of(context).iconTheme.color!
                          : Theme.of(context).textTheme.bodyMedium!.color!,
                      BlendMode.srcIn),
                ),
              )
            : null,
      ),
    );
  }
}
