// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/manual_order_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ManualOrderTabPage', () {
    group('route', () {
      test('is routable', () {
        expect(ManualOrderTabPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders ManualOrderTabView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: ManualOrderTabPage()));
      expect(find.byType(ManualOrderTabView), findsOneWidget);
    });
  });
}
