import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/string.dart';
import 'package:cavair_descktop/core/extensions/widget.dart';
import 'package:dotted_border/dotted_border.dart';

import 'package:flutter/material.dart';

import 'package:flutter_gutter/flutter_gutter.dart';

class AddArticleManagementItem extends StatelessWidget {
  const AddArticleManagementItem({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DottedBorder(
        color: Colors.white,
        borderType: BorderType.RRect,
        radius: const Radius.circular(16),
        dashPattern: const [6],
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.add_rounded,
                size: 45,
              ),
              const Gutter(),
              Text(
                'Add item'.hardcoded,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium,
              ).hPadding(14),
            ],
          ),
        ),
      ),
    );
  }
}
