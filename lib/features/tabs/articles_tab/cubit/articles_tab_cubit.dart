import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
part 'articles_tab_state.dart';

class ArticlesTabCubit extends Cubit<ArticlesTabState> {
  ArticlesTabCubit() : super(const ArticlesTabInitial());

  /// A description for yourCustomFunction 
  FutureOr<void> yourCustomFunction() {
    // TODO: Add Logic
  }
}
