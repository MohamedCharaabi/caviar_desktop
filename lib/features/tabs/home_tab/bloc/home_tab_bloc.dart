import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
part 'home_tab_event.dart';
part 'home_tab_state.dart';

class HomeTabBloc extends Bloc<HomeTabEvent, HomeTabState> {
  HomeTabBloc() : super(const HomeTabInitial()) {
    on<CustomHomeTabEvent>(_onCustomHomeTabEvent);
  }

  FutureOr<void> _onCustomHomeTabEvent(
    CustomHomeTabEvent event,
    Emitter<HomeTabState> emit,
  ) {
    // TODO: Add Logic
  }
}
