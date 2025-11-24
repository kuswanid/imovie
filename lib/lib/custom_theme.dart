import 'package:flutter/material.dart';

class CustomTheme {
  final blueColor = const Color.fromARGB(255, 88, 114, 242);
  final yellowColor = const Color(0xFFF39C12);
  final greyColor1 = const Color(0xFF9497AA);
  final darkColor1 = const Color(0xFF151318);
  final darkColor2 = const Color(0xFF28272C);

  ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: blueColor,
      brightness: Brightness.dark,
      primary: blueColor,
      secondary: yellowColor,
      tertiary: greyColor1,
      surface: darkColor1,
      onSurface: darkColor2,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: darkColor1,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: greyColor1),
    ),
  );

  ThemeData get lightTheme => ThemeData();
}
