// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/cubit/cubit.dart';

void main() {
  group('MenuTabState', () {
    test('supports value equality', () {
      expect(
        MenuTabState(),
        equals(
          const MenuTabState(),
        ),
      );
    });

    group('constructor', () {
      test('can be instantiated', () {
        expect(
          const MenuTabState(),
          isNotNull,
        );
      });
    });

    group('copyWith', () {
      test(
        'copies correctly '
        'when no argument specified',
        () {
          const menuTabState = MenuTabState(
            customProperty: 'My property',
          );
          expect(
            menuTabState.copyWith(),
            equals(menuTabState),
          );
        },
      );

      test(
        'copies correctly '
        'when all arguments specified',
        () {
          const menuTabState = MenuTabState(
            customProperty: 'My property',
          );
          final otherMenuTabState = MenuTabState(
            customProperty: 'My property 2',
          );
          expect(menuTabState, isNot(equals(otherMenuTabState)));

          expect(
            menuTabState.copyWith(
              customProperty: otherMenuTabState.customProperty,
            ),
            equals(otherMenuTabState),
          );
        },
      );
    });
  });
}
