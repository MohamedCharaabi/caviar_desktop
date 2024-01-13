import 'package:cavair_descktop/features/tabs/orders_tab/cubit/cubit.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/widgets/orders_tab_body.dart';
import 'package:flutter/material.dart';

class OrdersTabPage extends StatelessWidget {
  const OrdersTabPage({super.key});

  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const OrdersTabPage());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersTabCubit(),
      child: const OrdersTabView(),
    );
  }
}

class OrdersTabView extends StatelessWidget {
  const OrdersTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return const OrdersTabBody();
  }
}
