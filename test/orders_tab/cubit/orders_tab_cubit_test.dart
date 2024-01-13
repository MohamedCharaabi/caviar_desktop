// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/orders_tab/cubit/cubit.dart';

void main() {
  group('OrdersTabCubit', () {
    group('constructor', () {
      test('can be instantiated', () {
        expect(
          OrdersTabCubit(),
          isNotNull,
        );
      });
    });

    test('initial state has default value for customProperty', () {
      final ordersTabCubit = OrdersTabCubit();
      expect(ordersTabCubit.state.customProperty, equals('Default Value'));
    });

    blocTest<OrdersTabCubit, OrdersTabState>(
      'yourCustomFunction emits nothing',
      build: OrdersTabCubit.new,
      act: (cubit) => cubit.yourCustomFunction(),
      expect: () => <OrdersTabState>[],
    );
  });
}
