import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:cavair_descktop/core/extensions/either.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/domain/entities/article/category.dart';
import 'package:cavair_descktop/domain/repos/article/article_repo.dart';
import 'package:cavair_descktop/domain/repos/article/category_repo.dart';
import 'package:cavair_descktop/domain/repos/translated_text_repo.dart';

import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
part 'articles_tab_state.dart';

@injectable
class ArticlesTabCubit extends Cubit<ArticlesTabState> {
  ArticlesTabCubit(
    this._articleRepo,
    this._categoryRepo,
    this._translatedTextRepo,
  ) : super(const ArticlesTabInitial());

  final ArticleRepo _articleRepo;
  final CategoryRepo _categoryRepo;
  final TranslatedTextRepo _translatedTextRepo;

  Future<void> onLoadAll() async {
    emit(const ArticlesTabLoading());
    // load categories
    final categoriesResult = await _categoryRepo.getAllCategories();

    if (categoriesResult.isLeft()) {
      log('[ArticlesTabCubit] categoriesResult: ${categoriesResult.left.formatedError()}');

      emit(
        const ArticlesTabError(
          errorMessage: "An error occured, couldn't get categories.",
        ),
      );
      return;
    }

    final categories = categoriesResult.right;

    // load articles

    final articlesResult = await _articleRepo.getAllArticles();
    if (articlesResult.isLeft()) {
      log('[ArticlesTabCubit] articlesResult: ${articlesResult.left.formatedError()}');
      emit(
        const ArticlesTabError(
          errorMessage: "An error occured, couldn't get articles.",
        ),
      );
      return;
    }

    final articles = articlesResult.right;

    emit(state.copyWith(articles: articles, categories: categories));
  }

  onArticleSelect(Article article) {
    emit(state.copyWith(
      selectedArticle: article,
      rightSideStatus: ArticlesTabRightSideStatus.openingEditArticle,
    ));
  }

  onRemoveArticleSelection() {
    // ignore: lines_longer_than_80_chars
    emit(state.removeArticleSelection());
  }

  onGetArticles() {}

  onCreateArticle() async {
    // upload image
    // final cloudinary = CloudinaryObject.fromCloudName(cloudName: '<your_cloud_name>');

    // create translated name

    // create translated desc

    // create article
  }

  onUpdateArticle() {}

  onRightSideStatusChange(ArticlesTabRightSideStatus status) {
    emit(state.copyWith(rightSideStatus: status));
  }
}
