import 'package:flutter/material.dart';
import 'package:imovie/screens/favorite_screen.dart';
import 'package:imovie/screens/genres_screen.dart';
import 'package:imovie/screens/home_screen.dart';
import 'package:imovie/screens/search_screen.dart';
import 'package:ionicons/ionicons.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  final screens = [
    HomeScreen(),
    GenresScreen(),
    SearchScreen(),
    FavoriteScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Ionicons.home), label: ''),
          NavigationDestination(icon: Icon(Ionicons.grid), label: ''),
          NavigationDestination(icon: Icon(Ionicons.search), label: ''),
          NavigationDestination(icon: Icon(Ionicons.star), label: ''),
        ],
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
      ),
    );
  }
}
