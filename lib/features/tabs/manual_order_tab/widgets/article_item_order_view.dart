import 'package:cached_network_image/cached_network_image.dart';


import 'package:cavair_descktop/core/extensions/context.dart';


import 'package:cavair_descktop/core/extensions/widget.dart';


import 'package:cavair_descktop/features/home/domain/entities/article.dart';


import 'package:cavair_descktop/widgets/clickable_animation.dart';


import 'package:cavair_descktop/widgets/default_button.dart';


import 'package:cavair_descktop/widgets/default_shadow.dart';


import 'package:flutter/material.dart';


import 'package:flutter_gutter/flutter_gutter.dart';


class ArticleItemOrderView extends StatelessWidget {

  const ArticleItemOrderView({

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

              height: height * .1,

              width: double.infinity,

              fit: BoxFit.cover,

              errorWidget: (context, url, error) => const Icon(Icons.error),

              placeholder: (context, url) => const CircularProgressIndicator(),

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

            style: context.textTheme.bodySmall,

          ).hPadding(14),

          const Gutter(),

          if (onTap != null)

            ClickableAnimation(

              onTap: onTap,

              child: const DefaultButton(

                text: 'ADD',

                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),

              ),

            ),

        ],

      ),

    );

  }

}

