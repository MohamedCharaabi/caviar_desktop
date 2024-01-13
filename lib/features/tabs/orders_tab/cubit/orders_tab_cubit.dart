import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
part 'orders_tab_state.dart';

class OrdersTabCubit extends Cubit<OrdersTabState> {
  OrdersTabCubit() : super(const OrdersTabInitial());

  /// A description for yourCustomFunction 
  FutureOr<void> yourCustomFunction() {
    // TODO: Add Logic
  }
}
