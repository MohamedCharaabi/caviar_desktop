import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
part 'menu_tab_state.dart';

class MenuTabCubit extends Cubit<MenuTabState> {
  MenuTabCubit() : super(const MenuTabInitial());

  /// A description for yourCustomFunction 
  FutureOr<void> yourCustomFunction() {
    // TODO: Add Logic
  }
}
