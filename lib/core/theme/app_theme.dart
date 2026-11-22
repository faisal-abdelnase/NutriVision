import 'package:flutter/material.dart';

import 'dark_theme.dart';
import 'light_theme.dart';


class AppTheme {
  AppTheme._();

  static ThemeData light([Locale locale = const Locale('en')]) =>
      LightTheme.build(locale);

  static ThemeData dark([Locale locale = const Locale('en')]) =>
      DarkTheme.build(locale);
}
