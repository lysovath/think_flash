
import 'package:flutter/material.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/ui/screen/main_tab/flashcard_set_screen.dart';
import 'package:think_flash/ui/screen/main_tab/history_screen.dart';
import 'package:think_flash/ui/screen/main_tab/home_screen.dart';


class _TabItem {
  final IconData icon;
  final String label;

  const _TabItem({required this.icon,required this.label});
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int activeIndex = 0;

  final List<Widget> screen = [
    HomeScreen(),
    FlashcardSetScreen(),
    HistoryScreen(),
  ];

  static const List<_TabItem> tabs = [
    _TabItem(icon: Icons.home, label: "Home"),
    _TabItem(icon: Icons.style, label: "Flashcard Set"),
    _TabItem(icon: Icons.history, label: "History")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tabs[activeIndex].label),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: IndexedStack(index: activeIndex, children: screen),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: activeIndex,
        onTap: (value) => setState(() {
          activeIndex = value;
        }),
        items: tabs.map((tab) =>
          BottomNavigationBarItem(icon: Icon(tab.icon), label: tab.label)
        ).toList()
      ),
    );
  }
}
