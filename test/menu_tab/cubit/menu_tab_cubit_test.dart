// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/cubit/cubit.dart';

void main() {
  group('MenuTabCubit', () {
    group('constructor', () {
      test('can be instantiated', () {
        expect(
          MenuTabCubit(),
          isNotNull,
        );
      });
    });

    test('initial state has default value for customProperty', () {
      final menuTabCubit = MenuTabCubit();
      expect(menuTabCubit.state.customProperty, equals('Default Value'));
    });

    blocTest<MenuTabCubit, MenuTabState>(
      'yourCustomFunction emits nothing',
      build: MenuTabCubit.new,
      act: (cubit) => cubit.yourCustomFunction(),
      expect: () => <MenuTabState>[],
    );
  });
}
