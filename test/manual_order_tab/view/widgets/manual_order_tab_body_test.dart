// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/manual_order_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ManualOrderTabBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => ManualOrderTabCubit(),
          child: MaterialApp(home: ManualOrderTabBody()),
        ),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
