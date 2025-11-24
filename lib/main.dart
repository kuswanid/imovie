import 'package:flutter/material.dart';
import 'package:imovie/lib/custom_theme.dart';
import 'package:imovie/screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
      theme: CustomTheme().darkTheme,
    );
  }
}
