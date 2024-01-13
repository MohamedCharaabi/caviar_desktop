// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/home_tab/bloc/bloc.dart';

void main() {
  group('HomeTabBloc', () {
    group('constructor', () {
      test('can be instantiated', () {
        expect(
          HomeTabBloc(),
          isNotNull,
        );
      });
    });

    test('initial state has default value for customProperty', () {
      final homeTabBloc = HomeTabBloc();
      expect(homeTabBloc.state.customProperty, equals('Default Value'));
    });

    blocTest<HomeTabBloc, HomeTabState>(
      'CustomHomeTabEvent emits nothing',
      build: HomeTabBloc.new,
      act: (bloc) => bloc.add(const CustomHomeTabEvent()),
      expect: () => <HomeTabState>[],
    );
  });
}
