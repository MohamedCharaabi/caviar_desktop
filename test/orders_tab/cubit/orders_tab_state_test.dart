// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/cubit/cubit.dart';

void main() {
  group('OrdersTabState', () {
    test('supports value equality', () {
      expect(
        OrdersTabState(),
        equals(
          const OrdersTabState(),
        ),
      );
    });

    group('constructor', () {
      test('can be instantiated', () {
        expect(
          const OrdersTabState(),
          isNotNull,
        );
      });
    });

    group('copyWith', () {
      test(
        'copies correctly '
        'when no argument specified',
        () {
          const ordersTabState = OrdersTabState(
            customProperty: 'My property',
          );
          expect(
            ordersTabState.copyWith(),
            equals(ordersTabState),
          );
        },
      );

      test(
        'copies correctly '
        'when all arguments specified',
        () {
          const ordersTabState = OrdersTabState(
            customProperty: 'My property',
          );
          final otherOrdersTabState = OrdersTabState(
            customProperty: 'My property 2',
          );
          expect(ordersTabState, isNot(equals(otherOrdersTabState)));

          expect(
            ordersTabState.copyWith(
              customProperty: otherOrdersTabState.customProperty,
            ),
            equals(otherOrdersTabState),
          );
        },
      );
    });
  });
}
