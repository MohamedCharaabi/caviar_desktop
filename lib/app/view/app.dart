import 'package:cavair_descktop/app/view/theme/dark_theme.dart';
import 'package:cavair_descktop/core/constants/app_colors.dart';
import 'package:cavair_descktop/core/router/app_routes.dart';

import 'package:cavair_descktop/core/router/router.dart';
import 'package:cavair_descktop/features/providers/app_provider.dart';
import 'package:cavair_descktop/features/providers/virtual_keyboard_provider.dart';

import 'package:cavair_descktop/l10n/l10n.dart';
import 'package:cavair_descktop/widgets/virtual_keyboard/draggable_keyboard.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppProvider()),
        ChangeNotifierProvider(create: (context) => VirtualKeyboardProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(1194, 834),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp.router(
            theme: darkTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: geRouter(initialRoute: AppRoutes.ordersTab),
            builder: (context, child) {
              // final appProviderState = context.watch<AppProvider>();
              return Overlay(
                initialEntries: [
                  OverlayEntry(
                    builder: (context) {
                      return DraggableKeyboard(
                        feedback: SizedBox(
                          width: .5.sw,
                          height: .5.sh,
                          child: const ColoredBox(
                            color: AppColors.primaryPurple,
                            child: Center(
                              child: Text('Drop here'),
                            ),
                          ),
                        ),
                        parent: child!,
                      );
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
