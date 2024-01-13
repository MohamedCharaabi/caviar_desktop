import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:cavair_descktop/features/home/domain/entities/side_bar_tab.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<CustomHomeEvent>(_onCustomHomeEvent);
    on<SelectedTabChanged>(_onSelectedTabChanged);
  }

  FutureOr<void> _onCustomHomeEvent(
    CustomHomeEvent event,
    Emitter<HomeState> emit,
  ) {}

  void _onSelectedTabChanged(
    SelectedTabChanged event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(currentSelectedTab: event.selectedTab));
  }
}
