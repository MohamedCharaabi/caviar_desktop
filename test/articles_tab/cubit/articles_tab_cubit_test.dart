// ignore_for_file: prefer_const_constructors

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/cubit/cubit.dart';

void main() {
  group('ArticlesTabCubit', () {
    group('constructor', () {
      test('can be instantiated', () {
        expect(
          ArticlesTabCubit(),
          isNotNull,
        );
      });
    });

    test('initial state has default value for customProperty', () {
      final articlesTabCubit = ArticlesTabCubit();
      expect(articlesTabCubit.state.customProperty, equals('Default Value'));
    });

    blocTest<ArticlesTabCubit, ArticlesTabState>(
      'yourCustomFunction emits nothing',
      build: ArticlesTabCubit.new,
      act: (cubit) => cubit.yourCustomFunction(),
      expect: () => <ArticlesTabState>[],
    );
  });
}
