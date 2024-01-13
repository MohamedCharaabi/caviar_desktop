part of 'menu_tab_cubit.dart';

/// {@template menu_tab}
/// MenuTabState description
/// {@endtemplate}
class MenuTabState extends Equatable {
  /// {@macro menu_tab}
  const MenuTabState({
    this.customProperty = 'Default Value',
  });

  /// A description for customProperty
  final String customProperty;

  @override
  List<Object> get props => [customProperty];

  /// Creates a copy of the current MenuTabState with property changes
  MenuTabState copyWith({
    String? customProperty,
  }) {
    return MenuTabState(
      customProperty: customProperty ?? this.customProperty,
    );
  }
}
/// {@template menu_tab_initial}
/// The initial state of MenuTabState
/// {@endtemplate}
class MenuTabInitial extends MenuTabState {
  /// {@macro menu_tab_initial}
  const MenuTabInitial() : super();
}
