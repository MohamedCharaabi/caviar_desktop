// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/cubit/cubit.dart';

void main() {
  group('ManualOrderTabState', () {
    test('supports value equality', () {
      expect(
        ManualOrderTabState(),
        equals(
          const ManualOrderTabState(),
        ),
      );
    });

    group('constructor', () {
      test('can be instantiated', () {
        expect(
          const ManualOrderTabState(),
          isNotNull,
        );
      });
    });

    group('copyWith', () {
      test(
        'copies correctly '
        'when no argument specified',
        () {
          const manualOrderTabState = ManualOrderTabState(
            customProperty: 'My property',
          );
          expect(
            manualOrderTabState.copyWith(),
            equals(manualOrderTabState),
          );
        },
      );

      test(
        'copies correctly '
        'when all arguments specified',
        () {
          const manualOrderTabState = ManualOrderTabState(
            customProperty: 'My property',
          );
          final otherManualOrderTabState = ManualOrderTabState(
            customProperty: 'My property 2',
          );
          expect(manualOrderTabState, isNot(equals(otherManualOrderTabState)));

          expect(
            manualOrderTabState.copyWith(
              customProperty: otherManualOrderTabState.customProperty,
            ),
            equals(otherManualOrderTabState),
          );
        },
      );
    });
  });
}
