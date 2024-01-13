part of 'orders_tab_cubit.dart';

/// {@template orders_tab}
/// OrdersTabState description
/// {@endtemplate}
class OrdersTabState extends Equatable {
  /// {@macro orders_tab}
  const OrdersTabState({
    this.customProperty = 'Default Value',
  });

  /// A description for customProperty
  final String customProperty;

  @override
  List<Object> get props => [customProperty];

  /// Creates a copy of the current OrdersTabState with property changes
  OrdersTabState copyWith({
    String? customProperty,
  }) {
    return OrdersTabState(
      customProperty: customProperty ?? this.customProperty,
    );
  }
}
/// {@template orders_tab_initial}
/// The initial state of OrdersTabState
/// {@endtemplate}
class OrdersTabInitial extends OrdersTabState {
  /// {@macro orders_tab_initial}
  const OrdersTabInitial() : super();
}
