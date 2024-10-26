import 'package:cached_network_image/cached_network_image.dart';

import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/string.dart';

import 'package:cavair_descktop/core/extensions/widget.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';

import 'package:cavair_descktop/widgets/clickable_animation.dart';

import 'package:cavair_descktop/widgets/default_button.dart';

import 'package:cavair_descktop/widgets/default_shadow.dart';

import 'package:flutter/material.dart';

import 'package:flutter_gutter/flutter_gutter.dart';

class ArticleManagementItemView extends StatelessWidget {
  const ArticleManagementItemView({
    required this.article,
    super.key,
    this.onTap,
  });

  final Article article;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final height = context.height;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: context.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        shadows: defaultShadow(),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: CachedNetworkImage(
              imageUrl: article.imageUrl,
              height: height * .15,
              width: double.infinity,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => const Icon(Icons.error),
              placeholder: (context, url) => const SizedBox.square(
                dimension: 30,
                child: CircularProgressIndicator(),
              ),
            ),
          ),
          const Gutter(),
          Text(
            article.label,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall,
          ).hPadding(14),
          const Gutter(),
          Text(
            '${article.price} dt',
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge,
          ).hPadding(14),
          const Gutter(),
          if (onTap != null)
            ClickableAnimation(
              onTap: onTap,
              child: DefaultButton(
                text: 'Edit'.hardcoded,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
              ),
            ),
        ],
      ),
    );
  }
}
