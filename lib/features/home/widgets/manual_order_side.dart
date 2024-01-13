import 'package:cached_network_image/cached_network_image.dart';


import 'package:cavair_descktop/core/enums/order_type.dart';


import 'package:cavair_descktop/core/extensions/context.dart';


import 'package:cavair_descktop/core/extensions/string.dart';


import 'package:cavair_descktop/core/extensions/widget.dart';


import 'package:cavair_descktop/features/home/domain/entities/order/order.dart';


import 'package:cavair_descktop/widgets/clickable_animation.dart';


import 'package:cavair_descktop/widgets/custom_form_field.dart';


import 'package:cavair_descktop/widgets/default_button.dart';


import 'package:cavair_descktop/widgets/default_shadow.dart';


import 'package:flutter/material.dart';


import 'package:flutter_gutter/flutter_gutter.dart';


class ManualOrderSide extends StatelessWidget {

  const ManualOrderSide({

    required this.order,

    required this.width,

    required this.onCancelClick,

    super.key,

  });


  final Order order;


  final double width;


  final VoidCallback onCancelClick;


  @override

  Widget build(BuildContext context) {

    return DecoratedBox(

      decoration: ShapeDecoration(

        color: context.colorScheme.surface,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

        shadows: defaultShadow(),

      ),

      child: Stack(

        children: [

          Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Padding(

                padding: const EdgeInsets.only(top: 24, left: 24, right: 24),

                child: Row(

                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Text(

                      'Order #${order.id}',

                      style: context.textTheme.titleSmall,

                    ),

                    TextButton(

                        onPressed: onCancelClick,

                        child: Text(

                          'Cancel',

                          style: context.textTheme.bodyMedium,

                        )),

                  ],

                ),

              ),

              const Gutter(),

              Row(

                children: <Widget>[

                  DefaultButton(

                    text: 'Dine In',

                    padding:

                        const EdgeInsets.symmetric(vertical: 7, horizontal: 12),

                    color: order.orderType == OrderType.dineIn

                        ? null

                        : Colors.transparent,

                    textColor: order.orderType == OrderType.dineIn

                        ? context.colorScheme.surface

                        : context.theme.primaryColor,

                  ),

                  const Gutter(),

                  DefaultButton(

                    text: 'To Go',

                    padding:

                        const EdgeInsets.symmetric(vertical: 7, horizontal: 12),

                    color: order.orderType == OrderType.takeAway

                        ? null

                        : Colors.transparent,

                    textColor: order.orderType == OrderType.takeAway

                        ? context.colorScheme.surface

                        : context.theme.primaryColor,

                  ),

                  const Gutter(),

                  DefaultButton(

                    text: 'Delivery',

                    padding:

                        const EdgeInsets.symmetric(vertical: 7, horizontal: 12),

                    color: order.orderType == OrderType.delivery

                        ? null

                        : Colors.transparent,

                    textColor: order.orderType == OrderType.delivery

                        ? context.colorScheme.surface

                        : context.theme.primaryColor,

                  ),

                ],

              ).hPadding(24),

              const Gutter(),

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: <Widget>[

                  Flexible(

                    flex: 4,

                    fit: FlexFit.tight,

                    child: Text(

                      'Item',

                      style: context.textTheme.bodyMedium,

                    ),

                  ),

                  Flexible(

                    child: Text(

                      'Qty',

                      style: context.textTheme.bodyMedium,

                    ),

                  ),

                  Flexible(

                    child: Text(

                      'Price',

                      style: context.textTheme.bodyMedium,

                    ),

                  ),

                ],

              ).hPadding(24),

              const Gutter(),

              const Divider(

                thickness: .3,

                height: 1,

              ).hPadding(24),

              const Gutter(),

              Expanded(

                child: ListView.builder(

                  itemCount: order.orderArticles.length,

                  padding: const EdgeInsets.symmetric(horizontal: 24),

                  itemBuilder: (context, index) {

                    final orderArticle = order.orderArticles.elementAt(index);


                    return Padding(

                      padding: const EdgeInsets.only(bottom: 24),

                      child: OrderArticleView(

                        orderArticle: orderArticle,

                        width: width,

                      ),

                    );

                  },

                ),

              ),

            ],

          ),

          Align(

            alignment: Alignment.bottomCenter,

            child: DecoratedBox(

              decoration: ShapeDecoration(

                color: context.colorScheme.surface,

                shape: RoundedRectangleBorder(

                  borderRadius: BorderRadius.circular(8),

                ),

                shadows: defaultShadow(),

              ),

              child: Padding(

                padding: const EdgeInsets.all(24),

                child: Column(

                  mainAxisSize: MainAxisSize.min,

                  children: [

                    Row(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [

                        Text(

                          'Discount',

                          style: context.textTheme.bodySmall,

                        ),

                        Text(

                          '0 dt',

                          style: context.textTheme.bodyMedium,

                        ),

                      ],

                    ),


                    const Gutter(),


                    Row(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [

                        Text(

                          'Sub Total',

                          style: context.textTheme.bodySmall,

                        ),

                        Text(

                          '${order.total} dt',

                          style: context.textTheme.bodyMedium,

                        ),

                      ],

                    ),


                    const Gutter(),


                    // const Gutter(),


                    ClickableAnimation(

                      onTap: () {},

                      child: const DefaultButton(

                        text: 'Show Qrcode',

                        padding: EdgeInsets.symmetric(

                          vertical: 15,

                          horizontal: 80,

                        ),

                      ),

                    ),


                    const Gutter(),

                  ],

                ),

              ),

            ),

          ),

        ],

      ),

    );

  }

}


class OrderArticleView extends StatelessWidget {

  const OrderArticleView({

    required this.orderArticle,

    required this.width,

    super.key,

  });


  final OrderArticle orderArticle;


  final double width;


  @override

  Widget build(BuildContext context) {

    return SizedBox(

      // height: 60,


      width: width,


      child: Column(

        mainAxisSize: MainAxisSize.min,

        children: <Widget>[

          Row(

            children: <Widget>[

              Expanded(

                child: Row(

                  children: [

                    ClipRRect(

                      borderRadius: BorderRadius.circular(08),

                      child: CachedNetworkImage(

                        imageUrl: orderArticle.article.imageUrl,

                        height: width * .15,

                        width: width * .15,

                        fit: BoxFit.cover,

                      ),

                    ),

                    const Gutter(),

                    Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(

                          orderArticle.article.label.threeDots(13),

                          style: context.textTheme.bodyMedium,

                        ),

                        Text(

                          '${orderArticle.price} dt',

                          style: context.textTheme.bodySmall?.copyWith(

                            color: const Color(0xFFABBBC2),

                          ),

                        ),

                      ],

                    ),

                  ],

                ),

              ),

              Column(

                children: <Widget>[

                  RoundedIconButton(

                    onClick: () {},

                    icon: Icons.add,

                  ),

                  const SizedBox(height: 10),

                  RoundedIconButton(

                    onClick: () {},

                    icon: Icons.remove,

                  )

                ],

              ),

              const SizedBox(width: 10),

              DecoratedBox(

                decoration: ShapeDecoration(

                  color: context.theme.scaffoldBackgroundColor,

                  shape: RoundedRectangleBorder(

                    side: BorderSide(

                      color: context.theme.scaffoldBackgroundColor,

                    ),

                    borderRadius: BorderRadius.circular(8),

                  ),

                ),

                child: Padding(

                  padding:

                      const EdgeInsets.symmetric(vertical: 14, horizontal: 22),

                  child: Text(

                    orderArticle.quantity.toString(),

                    style: context.textTheme.bodyMedium,

                  ),

                ),

              ),

              const Gutter(),

              Text(

                '${orderArticle.article.price} dt',

                style: context.textTheme.bodyMedium,

              ),

            ],

          ),

          const Gutter(),

          Row(

            children: <Widget>[

              SizedBox(

                width: width * .7,


                height: 24 + 30, // delete button height


                child: const CustomFormField(hint: 'Description....'),

              ),

              const Gutter(),

              ClickableAnimation(

                borderRadius: BorderRadius.circular(8),

                child: DecoratedBox(

                  decoration: ShapeDecoration(

                    shape: RoundedRectangleBorder(

                      side: BorderSide(

                        color: context.colorScheme.secondary,

                      ),

                      borderRadius: BorderRadius.circular(8),

                    ),

                  ),

                  child: Padding(

                    padding: const EdgeInsets.all(15),

                    child: Icon(

                      Icons.delete_outline_rounded,

                      color: context.colorScheme.secondary,

                    ),

                  ),

                ),

              ),

            ],

          ),

        ],

      ),

    );

  }

}


class RoundedIconButton extends StatelessWidget {

  const RoundedIconButton({

    super.key,

    this.onClick,

    required this.icon,

  });


  final VoidCallback? onClick;


  final IconData icon;


  @override

  Widget build(BuildContext context) {

    return ClickableAnimation(

      onTap: onClick,

      borderRadius: BorderRadius.circular(12),

      child: DecoratedBox(

        decoration: BoxDecoration(

          color: context.colorScheme.secondary,

          borderRadius: BorderRadius.circular(12),

        ),

        child: Padding(

          padding: const EdgeInsets.symmetric(horizontal: 10),

          child: Icon(

            icon,

            color: context.colorScheme.surface,

          ),

        ),

      ),

    );

  }

}

