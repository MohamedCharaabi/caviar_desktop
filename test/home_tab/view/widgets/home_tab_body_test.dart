// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/home_tab/home_tab.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeTabBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => HomeTabBloc(),
          child: MaterialApp(home: HomeTabBody()),
        ),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
