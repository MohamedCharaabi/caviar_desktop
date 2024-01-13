import 'package:cavair_descktop/core/enums/order_type.dart';


import 'package:cavair_descktop/features/home/domain/entities/article.dart';


class Order {

  Order({

    required this.id,

    required this.orderArticles,

    required this.discount,

    required this.total,

    required this.note,

    required this.orderType,

  });


  final int id;


  final Set<OrderArticle> orderArticles;


  final double discount;


  final double total;


  final String note;


  final OrderType orderType;

}


class OrderArticle {

  OrderArticle({

    required this.id,

    required this.article,

    required this.quantity,

    required this.price,

    required this.total,

    required this.note,

  });


  final int id;


  final Article article;


  final int quantity;


  final double price;


  final double total;


  final String note;

}

