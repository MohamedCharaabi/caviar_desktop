part of 'home_tab_bloc.dart';

abstract class HomeTabEvent  extends Equatable {
  const HomeTabEvent();

  @override
  List<Object> get props => [];

}

/// {@template custom_home_tab_event}
/// Event added when some custom logic happens
/// {@endtemplate}
class CustomHomeTabEvent extends HomeTabEvent {
  /// {@macro custom_home_tab_event}
  const CustomHomeTabEvent();
}
