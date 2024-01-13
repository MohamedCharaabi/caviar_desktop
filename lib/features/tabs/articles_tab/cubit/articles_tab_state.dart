part of 'articles_tab_cubit.dart';

/// {@template articles_tab}
/// ArticlesTabState description
/// {@endtemplate}
class ArticlesTabState extends Equatable {
  /// {@macro articles_tab}
  const ArticlesTabState({
    this.customProperty = 'Default Value',
  });

  /// A description for customProperty
  final String customProperty;

  @override
  List<Object> get props => [customProperty];

  /// Creates a copy of the current ArticlesTabState with property changes
  ArticlesTabState copyWith({
    String? customProperty,
  }) {
    return ArticlesTabState(
      customProperty: customProperty ?? this.customProperty,
    );
  }
}
/// {@template articles_tab_initial}
/// The initial state of ArticlesTabState
/// {@endtemplate}
class ArticlesTabInitial extends ArticlesTabState {
  /// {@macro articles_tab_initial}
  const ArticlesTabInitial() : super();
}
