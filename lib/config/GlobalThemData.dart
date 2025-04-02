import 'package:flutter/material.dart';


class GlobalThemData {
  static final Color _lightFocusColor = Colors.black.withOpacity(0.12);
  static final Color _darkFocusColor = Colors.white.withOpacity(0.12);
  static ThemeData lightThemeData = themeData(lightColorScheme, _lightFocusColor);
  static ThemeData darkThemeData = themeData(darkColorScheme, _darkFocusColor);

  static ThemeData themeData(ColorScheme colorScheme, Color focusColor) {
    return ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        focusColor: focusColor,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: colorScheme.surface,
          selectionColor: colorScheme.onSurface.withValues(alpha:0.3),
          selectionHandleColor: colorScheme.surface.withValues(alpha:0.75),
        ),
    );
  }

  // 亮色配色
  static const ColorScheme lightColorScheme = ColorScheme(
    primary: Color(0xff469bcf),
    onPrimary: Color(0xff278abf),
    secondary: Color(0xffdff3ff),
    onSecondary: Color(0xffffffff),
    error: Color(0xffd86f8b),
    onError: Color(0xfff6416c),
    background: Colors.white,
    onBackground: Colors.white,
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xff131313),
    brightness: Brightness.light,
  );

  //  暗色模式 先放一边
  static const ColorScheme darkColorScheme = ColorScheme(
    primary: Color(0xFFFF8383),
    secondary: Color(0xFF4D1F7C),
    surface: Color(0xFF1F1929),
    background: Color(0xFF241E30),
    onBackground: Color(0x0DFFFFFF),
    error: Colors.redAccent,
    onError: Colors.white,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Colors.white,
    brightness: Brightness.dark,
  );

}


