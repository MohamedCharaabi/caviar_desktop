import 'package:flutter/material.dart';
import 'package:cavair_descktop/features/tabs/menu_tab/cubit/cubit.dart';

/// {@template menu_tab_body}
/// Body of the MenuTabPage.
///
/// Add what it does
/// {@endtemplate}
class MenuTabBody extends StatelessWidget {
  /// {@macro menu_tab_body}
  const MenuTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuTabCubit, MenuTabState>(
      builder: (context, state) {
        return Center(child: Text(state.customProperty));
      },
    );
  }
}
