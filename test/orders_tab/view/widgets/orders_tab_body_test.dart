// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/orders_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OrdersTabBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => OrdersTabCubit(),
          child: MaterialApp(home: OrdersTabBody()),
        ),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
