part of 'manual_order_tab_cubit.dart';

class ManualOrderTabState extends Equatable {
  const ManualOrderTabState({
    this.selectedOrder,
  });

  final Order? selectedOrder;

  @override
  List<Object> get props => [];

  ManualOrderTabState copyWith({
    Order? selectedOrder,
  }) {
    return ManualOrderTabState(
      selectedOrder: selectedOrder ?? this.selectedOrder,
    );
  }

  ManualOrderTabState cancelOrder() {
    return const ManualOrderTabInitial();
  }
}

class ManualOrderTabInitial extends ManualOrderTabState {
  const ManualOrderTabInitial() : super();
}
