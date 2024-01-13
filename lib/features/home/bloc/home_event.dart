part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class CustomHomeEvent extends HomeEvent {
  const CustomHomeEvent();

  @override
  List<Object> get props => [];
}

class SelectedTabChanged extends HomeEvent {
  const SelectedTabChanged(this.selectedTab);

  final SideBarTab selectedTab;

  @override
  List<Object> get props => [selectedTab];
}
