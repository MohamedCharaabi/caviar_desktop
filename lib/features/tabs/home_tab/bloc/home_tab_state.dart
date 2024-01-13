part of 'home_tab_bloc.dart';

/// {@template home_tab_state}
/// HomeTabState description
/// {@endtemplate}
class HomeTabState extends Equatable {
  /// {@macro home_tab_state}
  const HomeTabState({
    this.customProperty = 'Default Value',
  });

  /// A description for customProperty
  final String customProperty;

  @override
  List<Object> get props => [customProperty];

  /// Creates a copy of the current HomeTabState with property changes
  HomeTabState copyWith({
    String? customProperty,
  }) {
    return HomeTabState(
      customProperty: customProperty ?? this.customProperty,
    );
  }
}

/// {@template home_tab_initial}
/// The initial state of HomeTabState
/// {@endtemplate}
class HomeTabInitial extends HomeTabState {
  /// {@macro home_tab_initial}
  const HomeTabInitial() : super();
}
