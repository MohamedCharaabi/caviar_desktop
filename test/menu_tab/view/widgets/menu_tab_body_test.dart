// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/menu_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MenuTabBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => MenuTabCubit(),
          child: MaterialApp(home: MenuTabBody()),
        ),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
