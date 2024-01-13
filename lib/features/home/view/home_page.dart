import 'package:cavair_descktop/features/home/bloc/bloc.dart';
import 'package:cavair_descktop/features/home/widgets/home_body.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/cubit/manual_order_tab_cubit.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ManualOrderTabCubit(),
        ),
        BlocProvider(create: (context) => HomeBloc()),
      ],
      child: const HomeBody(),
    );
  }
}
