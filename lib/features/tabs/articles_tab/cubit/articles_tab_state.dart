part of 'articles_tab_cubit.dart';

enum ArticlesTabRightSideStatus {
  none,
  openningAddCategory,
  openningAddArticle,
  openingEditArticle,
}

class ArticlesTabState extends Equatable {
  const ArticlesTabState({
    this.selectedArticle,
    this.articles = const [],
    this.categories = const [],
    this.rightSideStatus = ArticlesTabRightSideStatus.none,
  });

  final Article? selectedArticle;
  final List<Article> articles;
  final List<Category> categories;
  final ArticlesTabRightSideStatus rightSideStatus;

  @override
  List<Object?> get props =>
      [selectedArticle, articles, categories, rightSideStatus];

  ArticlesTabState removeArticleSelection() {
    return ArticlesTabState(
      articles: articles,
      categories: categories,
    );
  }

  ArticlesTabState copyWith({
    Article? selectedArticle,
    List<Article>? articles,
    List<Category>? categories,
    ArticlesTabRightSideStatus? rightSideStatus,
  }) {
    return ArticlesTabState(
      articles: articles ?? this.articles,
      categories: categories ?? this.categories,
      selectedArticle: selectedArticle ?? this.selectedArticle,
      rightSideStatus: rightSideStatus ?? this.rightSideStatus,
    );
  }
}

class ArticlesTabInitial extends ArticlesTabState {
  const ArticlesTabInitial() : super();
}

class ArticlesTabLoading extends ArticlesTabState {
  const ArticlesTabLoading() : super();
}

class ArticlesTabError extends ArticlesTabState {
  const ArticlesTabError({required this.errorMessage}) : super();

  final String errorMessage;
}
