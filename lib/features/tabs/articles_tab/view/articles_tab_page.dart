import 'package:cavair_descktop/features/tabs/articles_tab/cubit/cubit.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/widgets/articles_tab_body.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class ArticlesTabPage extends StatelessWidget {
  const ArticlesTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.I<ArticlesTabCubit>()..onLoadAll(),
      child: const ArticlesTabBody(),
    );
  }
}
