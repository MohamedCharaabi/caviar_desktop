import 'package:cavair_descktop/features/tabs/home_tab/bloc/bloc.dart';
import 'package:cavair_descktop/features/tabs/home_tab/widgets/home_tab_body.dart';
import 'package:flutter/material.dart';

class HomeTabPage extends StatelessWidget {
  const HomeTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeTabBloc(),
      child: const HomeTabView(),
    );
  }
}

class HomeTabView extends StatelessWidget {
  const HomeTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeTabBody();
  }
}
