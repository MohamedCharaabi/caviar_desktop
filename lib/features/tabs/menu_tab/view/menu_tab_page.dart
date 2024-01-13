import 'package:cavair_descktop/features/tabs/menu_tab/cubit/cubit.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/widgets/menu_tab_body.dart';
import 'package:flutter/material.dart';

class MenuTabPage extends StatelessWidget {
  const MenuTabPage({super.key});

  static Route<dynamic> route() {
    return MaterialPageRoute<dynamic>(builder: (_) => const MenuTabPage());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MenuTabCubit(),
      child: const MenuTabView(),
    );
  }
}

class MenuTabView extends StatelessWidget {
  const MenuTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return const MenuTabBody();
  }
}
