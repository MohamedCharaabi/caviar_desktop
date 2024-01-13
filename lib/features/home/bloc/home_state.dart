part of 'home_bloc.dart';

const initialHomeTab =
    SideBarTab(title: 'Home', icon: Icons.home_filled, route: '/home');

class HomeState extends Equatable {
  const HomeState({
    this.currentSelectedTab = initialHomeTab,
  });

  final SideBarTab currentSelectedTab;

  @override
  List<Object> get props => [currentSelectedTab];

  HomeState copyWith({
    SideBarTab? currentSelectedTab,
  }) {
    return HomeState(
      currentSelectedTab: currentSelectedTab ?? this.currentSelectedTab,
    );
  }
}

class HomeInitial extends HomeState {
  const HomeInitial() : super();
}
