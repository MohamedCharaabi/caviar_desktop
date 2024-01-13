// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/home_tab/bloc/bloc.dart';

void main() {
  group('HomeTabState', () {
    test('supports value equality', () {
      expect(
        HomeTabState(),
        equals(
          const HomeTabState(),
        ),
      );
    });

    group('constructor', () {
      test('can be instantiated', () {
        expect(
          const HomeTabState(),
          isNotNull,
        );
      });
    });

    group('copyWith', () {
      test(
        'copies correctly '
        'when no argument specified',
        () {
          const homeTabState = HomeTabState(
            customProperty: 'My property',
          );
          expect(
            homeTabState.copyWith(),
            equals(homeTabState),
          );
        },
      );

      test(
        'copies correctly '
        'when all arguments specified',
        () {
          const homeTabState = HomeTabState(
            customProperty: 'My property',
          );
          final otherHomeTabState = HomeTabState(
            customProperty: 'My property 2',
          );
          expect(homeTabState, isNot(equals(otherHomeTabState)));

          expect(
            homeTabState.copyWith(
              customProperty: otherHomeTabState.customProperty,
            ),
            equals(otherHomeTabState),
          );
        },
      );
    });
  });
}
