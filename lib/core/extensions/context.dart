import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension ContextExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this);

  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  double get height => MediaQuery.sizeOf(this).height;
  double get width => MediaQuery.sizeOf(this).width;
  double get statusBarHeight => MediaQuery.paddingOf(this).top;

  bool get isSmallPhone => width <= 375 && height <= 667;

  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;

  Offset get hiddenVirtualKeyboardOffset => Offset(.05.sw, .95.sh);
  Offset get virtualKeyboardCenterOffset => Offset(.25.sw, .25.sh);
}
