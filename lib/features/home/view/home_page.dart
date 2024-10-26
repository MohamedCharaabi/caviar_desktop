import 'package:cavair_descktop/features/home/widgets/home_body.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/cubit/manual_order_tab_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;
  void goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ManualOrderTabCubit(),
          ),
        ],
        child: HomeBody(
          onDestinationSelected: goBranch,
          selectedIndex: navigationShell.currentIndex,
          body: navigationShell,
        ),
      ),
    );
  }
}
