
import 'package:flutter/material.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/app_bar.dart';
import 'package:think_flash/ui/screen/main_tab/flashcard_set_screen.dart';
import 'package:think_flash/ui/screen/main_tab/export_screen.dart';
import 'package:think_flash/ui/screen/main_tab/home_screen.dart';


class _TabItem {
  final IconData icon;
  final String label;

  const _TabItem({required this.icon,required this.label});
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.flashcardService});

  final ThinkFlashService flashcardService;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int activeIndex = 0;

  List<Widget> get screen => [
    HomeScreen(flashcardService: widget.flashcardService,),
    FlashcardSetScreen(flashcardService: widget.flashcardService,),
    ExportScreen(flashcardService: widget.flashcardService,),
  ];

  static const List<_TabItem> tabs = [
    _TabItem(icon: Icons.home, label: "Home"),
    _TabItem(icon: Icons.style, label: "Flashcard Set"),
    _TabItem(icon: Icons.file_upload, label: "Export")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: tabs[activeIndex].label),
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
