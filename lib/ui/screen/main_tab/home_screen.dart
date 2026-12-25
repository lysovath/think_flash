import 'package:flutter/material.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/ui/widgets/home/stat_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.flashcardService});

  final ThinkFlashService flashcardService;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text(
                  "Welcome to ThinkFlash",
                  style: TextStyle(fontWeight: FontWeight(800), fontSize: 20),
                ),
                Text("Where your learning begin")
              ],
            ),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              children: [
                StatCard(
                  title: "Total Groups",
                  stat: flashcardService.flashcardSets.length.toString(),
                  cardColor: AppTheme.primaryColor,
                ),
                StatCard(
                  title: "Total Flashcards",
                  stat: flashcardService.totalFlashcard.toString(),
                  cardColor: AppTheme.primaryColor,
                ),
                StatCard(
                  title: "Total Categories",
                  stat: flashcardService.categories.length.toString(),
                  cardColor: AppTheme.primaryColor,
                ),
                // StatCard(
                //   title: "My Group",
                //   stat: "4",
                //   cardColor: AppTheme.primaryColor,
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
