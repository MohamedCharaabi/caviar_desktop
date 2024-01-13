// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/articles_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ArticlesTabPage', () {
    group('route', () {
      test('is routable', () {
        expect(ArticlesTabPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders ArticlesTabView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: ArticlesTabPage()));
      expect(find.byType(ArticlesTabView), findsOneWidget);
    });
  });
}
