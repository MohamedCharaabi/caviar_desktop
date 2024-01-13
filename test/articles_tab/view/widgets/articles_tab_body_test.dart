// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/articles_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ArticlesTabBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => ArticlesTabCubit(),
          child: MaterialApp(home: ArticlesTabBody()),
        ),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
