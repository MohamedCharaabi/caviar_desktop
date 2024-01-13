import 'package:cached_network_image/cached_network_image.dart';

import 'package:cavair_descktop/core/extensions/context.dart';

import 'package:cavair_descktop/features/home/domain/entities/category.dart';

import 'package:cavair_descktop/widgets/clickable_animation.dart';

import 'package:cavair_descktop/widgets/default_shadow.dart';

import 'package:flutter/material.dart';


class CategoryItemView extends StatelessWidget {

  const CategoryItemView({

    required this.category,

    super.key,

  });


  final Category category;


  @override

  Widget build(BuildContext context) {

    return Column(

      children: [

        ClickableAnimation(

          borderRadius: BorderRadius.circular(12),

          child: DecoratedBox(

            decoration: ShapeDecoration(

              color: const Color(0xFFFCBD12),

              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(12),

              ),

              shadows: defaultShadow(),

            ),

            child: Padding(

              padding: const EdgeInsets.all(15),

              child: CachedNetworkImage(

                imageUrl: category.imageUrl,

                height: 24,

                width: 24,

                errorWidget: (context, url, error) => const Icon(Icons.error),

                placeholder: (context, url) =>

                    const CircularProgressIndicator(),

              ),

            ),

          ),

        ),

        Text(

          category.label,

          style: context.textTheme.bodyMedium,

        ),

      ],

    );

  }

}

