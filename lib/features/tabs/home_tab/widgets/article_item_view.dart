import 'package:cached_network_image/cached_network_image.dart';


import 'package:cavair_descktop/core/extensions/context.dart';


import 'package:cavair_descktop/core/extensions/widget.dart';


import 'package:cavair_descktop/features/home/domain/entities/article.dart';


import 'package:cavair_descktop/widgets/clickable_animation.dart';


import 'package:cavair_descktop/widgets/custom_form_field.dart';


import 'package:cavair_descktop/widgets/default_button.dart';


import 'package:cavair_descktop/widgets/default_shadow.dart';


import 'package:flutter/material.dart';


import 'package:flutter_gutter/flutter_gutter.dart';


class ArticleItemView extends StatelessWidget {

  const ArticleItemView({

    required this.availabilityIsAutomatic,

    required this.article,

    super.key,

  });


  final Article article;


  final bool availabilityIsAutomatic;


  Future<void> automateButtonClick(BuildContext context) async {

    await showDialog<String>(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: Text(

            'Automate ${article.label}?',

            style: context.textTheme.titleLarge,

          ),

          backgroundColor: context.colorScheme.surface,

          surfaceTintColor: context.colorScheme.surface,

          icon: Row(

            mainAxisAlignment: MainAxisAlignment.end,

            children: [

              ClickableAnimation(

                onTap: () => Navigator.pop(context),

                child: DecoratedBox(

                  decoration: BoxDecoration(

                    shape: BoxShape.circle,

                    color: context.colorScheme.secondary,

                  ),

                  child: const Padding(

                    padding: EdgeInsets.all(8),

                    child: Icon(Icons.close, color: Colors.black),

                  ),

                ),

              ),

            ],

          ),

          content: const SizedBox(

            height: 55,

            child: CustomFormField(

              hint: '12',

              keyboardType: TextInputType.number,

            ),

          ),

          actions: [

            TextButton(

              onPressed: () => Navigator.pop(context),

              child: Text('Cancel', style: context.textTheme.bodyMedium),

            ),

            ClickableAnimation(

              onTap: () {},

              borderRadius: BorderRadius.circular(8),

              child: const DefaultButton(text: 'Automate'),

            ),

          ],

        );

      },

    );

  }


  Future<void> editAutomationButtonClick(BuildContext context) async {

    await showDialog<String>(

      context: context,

      builder: (context) {

        final width = context.width;


        final height = context.height;


        return AlertDialog(

          title: Text(

            'Automate ${article.label}?',

            style: context.textTheme.titleLarge,

          ),

          backgroundColor: context.colorScheme.surface,

          surfaceTintColor: context.colorScheme.surface,

          icon: Row(

            mainAxisAlignment: MainAxisAlignment.end,

            children: [

              ClickableAnimation(

                onTap: () => Navigator.pop(context),

                child: DecoratedBox(

                  decoration: BoxDecoration(

                    shape: BoxShape.circle,

                    color: context.colorScheme.secondary,

                  ),

                  child: const Padding(

                    padding: EdgeInsets.all(8),

                    child: Icon(Icons.close, color: Colors.black),

                  ),

                ),

              ),

            ],

          ),

          content: SizedBox(

            height: height * .2, // 55,


            width: width * .5,


            child: Row(

              children: [

                Text(

                  'Current Remaining',

                  style: context.textTheme.bodyMedium,

                ),

                const Gutter(),

                const Expanded(

                  child: CustomFormField(

                    hint: '12',

                    keyboardType: TextInputType.number,

                  ),

                ),

              ],

            ),

          ),

          actions: [

            TextButton(

              onPressed: () => Navigator.pop(context),

              child: Text(

                'Disable Automation',

                style: context.textTheme.bodyMedium,

              ),

            ),

            ClickableAnimation(

              onTap: () {},

              borderRadius: BorderRadius.circular(8),

              child: const DefaultButton(text: 'Automate'),

            ),

          ],

        );

      },

    );

  }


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

          if (!availabilityIsAutomatic)

            ClickableAnimation(

              onTap: () => automateButtonClick(context),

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

                  padding:

                      const EdgeInsets.symmetric(vertical: 8, horizontal: 15),

                  child: Text(

                    'Automate',

                    textAlign: TextAlign.center,

                    style: context.textTheme.bodySmall?.copyWith(

                      color: Colors.black,

                    ),

                  ),

                ),

              ),

            ),

          if (availabilityIsAutomatic)

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: <Widget>[

                Text(

                  '11 Bowls available',

                  textAlign: TextAlign.center,

                  style: context.textTheme.bodySmall,

                ),

                ClickableAnimation(

                  onTap: () => editAutomationButtonClick(context),

                  child: DecoratedBox(

                    decoration: BoxDecoration(

                      shape: BoxShape.circle,

                      color: context.colorScheme.secondary,

                    ),

                    child: const Padding(

                      padding: EdgeInsets.all(8),

                      child: Icon(

                        Icons.edit,

                        color: Colors.black,

                      ),

                    ),

                  ),

                ),

              ],

            ).hPadding(15),

        ],

      ),

    );

  }

}

