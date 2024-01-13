import 'package:cavair_descktop/core/enums/order_type.dart';


import 'package:cavair_descktop/core/extensions/context.dart';


import 'package:cavair_descktop/core/extensions/widget.dart';


import 'package:cavair_descktop/features/home/domain/entities/article.dart';


import 'package:cavair_descktop/features/home/domain/entities/order/order.dart';


import 'package:cavair_descktop/widgets/clickable_animation.dart';


import 'package:cavair_descktop/widgets/default_shadow.dart';


import 'package:flutter/material.dart';


import 'package:flutter_gutter/flutter_gutter.dart';


class RealTimeOrdersSideBar extends StatelessWidget {

  const RealTimeOrdersSideBar(

      {required this.onOrderSelected,

      required this.onManualOrderClick,

      super.key});


  final ValueChanged<Order> onOrderSelected;


  final VoidCallback onManualOrderClick;


  static Article fakeArticle = const Article(

    label: 'Beef dumpling in hot and sour soup',

    price: 2.99,

    imageUrl:

        'https://images.chinahighlights.com/allpicture/2019/11/62745d5a726045e4a99a3885_cut_750x400_39.webp',

  );


  static OrderArticle fakeOrderArticle = OrderArticle(

    id: 1,

    article: fakeArticle,

    quantity: 2,

    price: 2.99,

    total: 5.99,

    note: 'Extra cheese',

  );


  static Order fakeOrder = Order(

    id: 114343,

    orderArticles: {

      fakeOrderArticle,

      fakeOrderArticle,

      fakeOrderArticle,

      fakeOrderArticle,

      fakeOrderArticle,

      fakeOrderArticle,

    },

    discount: 0,

    total: 21,

    note: '',

    orderType: OrderType.dineIn,

  );


  @override

  Widget build(BuildContext context) {

    return DecoratedBox(

      decoration: ShapeDecoration(

        color: context.colorScheme.surface,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

        shadows: defaultShadow(),

      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Padding(

            padding: const EdgeInsets.only(top: 24, left: 24, right: 24),

            child: Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text('Orders', style: context.textTheme.titleMedium),

                ClickableAnimation(

                  onTap: onManualOrderClick,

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

                      padding: const EdgeInsets.all(8),

                      child: Text(

                        'Manual Order',

                        style: context.textTheme.bodyMedium?.copyWith(

                          color: Colors.black,

                        ),

                      ),

                    ),

                  ),

                ),

              ],

            ),

          ),

          const Gutter(),

          Expanded(

            child: SingleChildScrollView(

              child: Column(

                children: <Widget>[

                  for (var i = 0; i < 10; i++)

                    Padding(

                      padding: const EdgeInsets.only(bottom: 15),

                      child: DecoratedBox(

                        decoration: ShapeDecoration(

                          color: context.theme.scaffoldBackgroundColor,

                          shape: RoundedRectangleBorder(

                            borderRadius: BorderRadius.circular(16),

                          ),

                          shadows: defaultShadow(),

                        ),

                        child: Padding(

                          padding: const EdgeInsets.all(14),

                          child: Column(

                            children: [

                              Row(

                                mainAxisAlignment:

                                    MainAxisAlignment.spaceBetween,

                                children: <Widget>[

                                  Text(

                                    '#2456675',

                                    style: context.textTheme.bodyMedium,

                                  ),

                                  Text(

                                    'Items: 4',

                                    style: context.textTheme.bodyMedium,

                                  ),

                                ],

                              ),

                              const Gutter(),

                              Row(

                                mainAxisAlignment:

                                    MainAxisAlignment.spaceBetween,

                                children: [

                                  Text(

                                    'Ali Toonsi',

                                    style: context.textTheme.bodyMedium,

                                  ),

                                  Text(

                                    '14dt',

                                    style: context.textTheme.bodyMedium,

                                  ),

                                ],

                              ),

                              const Gutter(),

                              Row(

                                mainAxisAlignment:

                                    MainAxisAlignment.spaceBetween,

                                children: [

                                  Text(

                                    'Dine in',

                                    style:

                                        context.textTheme.bodyMedium?.copyWith(

                                      color: const Color(0xFFFCBD12),

                                    ),

                                  ),

                                  ClickableAnimation(

                                    onTap: () => onOrderSelected(fakeOrder),

                                    borderRadius: BorderRadius.circular(12),

                                    child: DecoratedBox(

                                      decoration: ShapeDecoration(

                                        color: context.colorScheme.secondary,

                                        shape: RoundedRectangleBorder(

                                          borderRadius:

                                              BorderRadius.circular(12),

                                        ),

                                        shadows: defaultShadow(),

                                      ),

                                      child: Padding(

                                        padding: const EdgeInsets.symmetric(

                                          vertical: 8,

                                          horizontal: 16,

                                        ),

                                        child: Text(

                                          'Open',

                                          style: context.textTheme.bodyMedium,

                                        ),

                                      ),

                                    ),

                                  ),

                                ],

                              ),

                            ],

                          ),

                        ),

                      ),

                    ),

                ],

              ).hPadding(24),

            ),

          ),

        ],

      ),

    );

  }

}

