import 'package:flutter/material.dart';
import '../widgets/bottom_navigation.dart';
import 'home_screen.dart';
import 'matches_screen.dart';
import 'interests_screen.dart';
import 'messages_screen.dart';
import 'search_screen.dart';
import 'upgrade_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;
  final pages = const [HomeScreen(), MatchesScreen(), InterestsScreen(), MessagesScreen(), SearchScreen(), UpgradeScreen()];
  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: selectedIndex, children: pages)),
    bottomNavigationBar: AppBottomNavigation(selectedIndex: selectedIndex, onItemSelected: (i) => setState(() => selectedIndex = i)),
  );
}
