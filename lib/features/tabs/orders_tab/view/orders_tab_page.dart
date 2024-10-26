import 'package:cavair_descktop/features/tabs/orders_tab/cubit/cubit.dart';
import 'package:flutter/material.dart';

class OrdersTabPage extends StatelessWidget {
  const OrdersTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersTabCubit(),
      child: const _OrdersTabBody(),
    );
  }
}

class _OrdersTabBody extends StatelessWidget {
  const _OrdersTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersTabCubit, OrdersTabState>(
      builder: (context, state) {
        return Center(child: Text(state.customProperty));
      },
    );
  }
}
