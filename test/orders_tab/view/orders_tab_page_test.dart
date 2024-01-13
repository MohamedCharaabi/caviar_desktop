// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/orders_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OrdersTabPage', () {
    group('route', () {
      test('is routable', () {
        expect(OrdersTabPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders OrdersTabView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: OrdersTabPage()));
      expect(find.byType(OrdersTabView), findsOneWidget);
    });
  });
}
