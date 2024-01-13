import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/cubit/cubit.dart';

/// {@template orders_tab_body}
/// Body of the OrdersTabPage.
///
/// Add what it does
/// {@endtemplate}
class OrdersTabBody extends StatelessWidget {
  /// {@macro orders_tab_body}
  const OrdersTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersTabCubit, OrdersTabState>(
      builder: (context, state) {
        return Center(child: Text(state.customProperty));
      },
    );
  }
}
