import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/app_bar.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';
import 'package:think_flash/ui/widgets/flashcard_set/history_tile.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.flashcardSet,
    required this.flashcardService,
  });

  final FlashcardSet flashcardSet;
  final ThinkFlashService flashcardService;

  List<EvalHistory> get histories =>
      flashcardService.getHistory(flashcardSet).reversed.toList();

  Widget get historySectionContent {
    final List<EvalHistory> records = histories;

    if (records.isEmpty) {
      return const Text("There's no study history yet!");
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: records.length,
      itemBuilder: (context, index) => HistoryTile(history: records[index]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "History"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  const SectionHeading(label: "Flashcard set"),
                  Text(
                    flashcardSet.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(700),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  const SectionHeading(label: "Study history"),
                  historySectionContent,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
