// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/cubit/cubit.dart';

void main() {
  group('ArticlesTabState', () {
    test('supports value equality', () {
      expect(
        ArticlesTabState(),
        equals(
          const ArticlesTabState(),
        ),
      );
    });

    group('constructor', () {
      test('can be instantiated', () {
        expect(
          const ArticlesTabState(),
          isNotNull,
        );
      });
    });

    group('copyWith', () {
      test(
        'copies correctly '
        'when no argument specified',
        () {
          const articlesTabState = ArticlesTabState(
            customProperty: 'My property',
          );
          expect(
            articlesTabState.copyWith(),
            equals(articlesTabState),
          );
        },
      );

      test(
        'copies correctly '
        'when all arguments specified',
        () {
          const articlesTabState = ArticlesTabState(
            customProperty: 'My property',
          );
          final otherArticlesTabState = ArticlesTabState(
            customProperty: 'My property 2',
          );
          expect(articlesTabState, isNot(equals(otherArticlesTabState)));

          expect(
            articlesTabState.copyWith(
              customProperty: otherArticlesTabState.customProperty,
            ),
            equals(otherArticlesTabState),
          );
        },
      );
    });
  });
}
