import 'package:flutter/material.dart';

class AppTheme {
  static const _seed = Color(0xFF0D47A1);

  static ThemeData get light => ThemeData(
    useMaterial3:       true,
    colorSchemeSeed:    _seed,
    brightness:         Brightness.light,
    fontFamily:         'Roboto',
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation:   0,
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3:    true,
    colorSchemeSeed: _seed,
    brightness:      Brightness.dark,
  );
}
