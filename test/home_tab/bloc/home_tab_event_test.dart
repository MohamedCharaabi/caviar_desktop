// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/home_tab/bloc/bloc.dart';

void main() {
  group('HomeTabEvent', () {  
    group('CustomHomeTabEvent', () {
      test('supports value equality', () {
        expect(
          CustomHomeTabEvent(),
          equals(const CustomHomeTabEvent()),
        );
      });
    });
    group('constructor', () {
      test('can be instantiated', () {
        expect(
          const CustomHomeTabEvent(),
          isNotNull
        );
      });
    });
  });
}
