import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/cubit/cubit.dart';

/// {@template articles_tab_body}
/// Body of the ArticlesTabPage.
///
/// Add what it does
/// {@endtemplate}
class ArticlesTabBody extends StatelessWidget {
  /// {@macro articles_tab_body}
  const ArticlesTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArticlesTabCubit, ArticlesTabState>(
      builder: (context, state) {
        return Center(child: Text(state.customProperty));
      },
    );
  }
}
