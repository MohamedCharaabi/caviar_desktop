// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/home_tab/home_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeTabPage', () {
    group('route', () {
      test('is routable', () {
        expect(HomeTabPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders HomeTabView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: HomeTabPage()));
      expect(find.byType(HomeTabView), findsOneWidget);
    });
  });
}
