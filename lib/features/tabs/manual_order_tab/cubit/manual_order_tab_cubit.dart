import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:cavair_descktop/features/home/domain/entities/article.dart';
import 'package:cavair_descktop/features/home/domain/entities/order/order.dart';
import 'package:equatable/equatable.dart';
part 'manual_order_tab_state.dart';

class ManualOrderTabCubit extends Cubit<ManualOrderTabState> {
  ManualOrderTabCubit() : super(const ManualOrderTabInitial());

  void onManualOrderInitialization(Order order) {
    emit(state.copyWith(selectedOrder: order));
  }

  void onManualOrderCancelation() {
    emit(const ManualOrderTabInitial());
  }

  void addArticleToOrder(Article article) {
    final order = state.selectedOrder;
    if (order != null) {
      log('[ManualOrderTabCubit] order articles count: ${order.orderArticles.length}');
      final orderArticle = OrderArticle(
        id: 0,
        article: article,
        quantity: 1,
        price: article.price,
        total: article.price,
        note: '',
      );

      final newOrder = Order(
        id: order.id,
        orderArticles: {...order.orderArticles, orderArticle},
        discount: order.discount,
        total: order.total + orderArticle.total,
        note: order.note,
        orderType: order.orderType,
      );
      emit(state.copyWith(selectedOrder: newOrder));
    } else {
      log('[ManualOrderTabCubit] order is null');
    }
  }
}
