import 'package:cavair_descktop/core/enums/order_type.dart';
import 'package:cavair_descktop/core/fake/article.dart';
import 'package:cavair_descktop/features/home/domain/entities/order/order.dart';

OrderArticle fakeOrderArticle = OrderArticle(
  id: 1,
  article: fakeArticle,
  quantity: 2,
  price: 2.99,
  total: 5.99,
  note: 'Extra cheese',
);

Order fakeOrder = Order(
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
