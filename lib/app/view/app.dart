import 'package:cavair_descktop/app/view/theme/dark_theme.dart';

import 'package:cavair_descktop/app/view/theme/light_theme.dart';

import 'package:cavair_descktop/core/router/app_routes.dart';

import 'package:cavair_descktop/core/router/router.dart';

import 'package:cavair_descktop/l10n/l10n.dart';

import 'package:flutter/material.dart';


class App extends StatelessWidget {

  const App({super.key});


  @override

  Widget build(BuildContext context) {

    return MaterialApp.router(

      theme: darkTheme,

      localizationsDelegates: AppLocalizations.localizationsDelegates,

      supportedLocales: AppLocalizations.supportedLocales,

      routerConfig: geRouter(initialRoute: AppRoutes.home),

    );

  }

}

