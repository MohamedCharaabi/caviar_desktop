// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/cubit/cubit.dart';

void main() {
  group('ManualOrderTabCubit', () {
    group('constructor', () {
      test('can be instantiated', () {
        expect(
          ManualOrderTabCubit(),
          isNotNull,
        );
      });
    });

    test('initial state has default value for customProperty', () {
      final manualOrderTabCubit = ManualOrderTabCubit();
      expect(manualOrderTabCubit.state.customProperty, equals('Default Value'));
    });

    blocTest<ManualOrderTabCubit, ManualOrderTabState>(
      'yourCustomFunction emits nothing',
      build: ManualOrderTabCubit.new,
      act: (cubit) => cubit.yourCustomFunction(),
      expect: () => <ManualOrderTabState>[],
    );
  });
}
