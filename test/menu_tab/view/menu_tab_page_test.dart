// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/menu_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MenuTabPage', () {
    group('route', () {
      test('is routable', () {
        expect(MenuTabPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders MenuTabView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: MenuTabPage()));
      expect(find.byType(MenuTabView), findsOneWidget);
    });
  });
}
