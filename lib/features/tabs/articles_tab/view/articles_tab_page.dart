import 'package:cavair_descktop/features/tabs/articles_tab/cubit/cubit.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/widgets/articles_tab_body.dart';
import 'package:flutter/material.dart';

class ArticlesTabPage extends StatelessWidget {
  const ArticlesTabPage({super.key});

  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const ArticlesTabPage());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ArticlesTabCubit(),
      child: const ArticlesTabView(),
    );
  }
}

class ArticlesTabView extends StatelessWidget {
  const ArticlesTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ArticlesTabBody();
  }
}
