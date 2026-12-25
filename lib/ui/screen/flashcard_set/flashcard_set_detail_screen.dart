import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/screen/flashcard_set/history_screen.dart';
import 'package:think_flash/ui/screen/flashcard_set/study_session_screen.dart';
import 'package:think_flash/ui/widgets/common/app_bar.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';
import 'package:think_flash/ui/widgets/flashcard_set/flashcard_tile.dart';

class FlashcardSetDetailScreen extends StatelessWidget {
  const FlashcardSetDetailScreen({
    super.key,
    required this.flashcardService,
    required this.flashcardSet,
    this.onStartLearningPressed,
    this.onViewHistoryPressed,
  });

  final ThinkFlashService flashcardService;
  final FlashcardSet flashcardSet;
  final VoidCallback? onStartLearningPressed;
  final VoidCallback? onViewHistoryPressed;

  List<FlashcardCategory> get assignedCategories {
    Set<String> assignedCategoryIds = flashcardService.setCategorys
        .where((ele) => ele.setId == flashcardSet.id)
        .map((ele) => ele.categoryId)
        .toSet();

    return flashcardService.categories
        .where((category) => assignedCategoryIds.contains(category.id))
        .toList();
  }

  Widget get categorySectionContent {
    List<FlashcardCategory> categories = assignedCategories;

    if (categories.isEmpty) {
      return const Text("There's no category assigned yet!");
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories
          .map((category) => Chip(label: Text(category.name)))
          .toList(),
    );
  }

  Widget get flashcardSectionContent => flashcardSet.flashcards.isEmpty
      ? const Text("There's no flashcard yet!")
      : ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: flashcardSet.flashcards.length,
          itemBuilder: (context, index) =>
              FlashcardTile(flashcard: flashcardSet.flashcards[index]),
        );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: flashcardSet.name),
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
                  const SectionHeading(label: "Flashcard set name"),
                  Text(flashcardSet.name),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  const SectionHeading(label: "Categories"),
                  categorySectionContent,
                ],
              ),

              Row(
                spacing: 10,
                children: [
                  AppButton(
                    onPressed:
                        onStartLearningPressed ??
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StudySessionScreen(
                              flashcardSet: flashcardSet,
                              flashcardService: flashcardService,
                            ),
                          ),
                        ),
                    label: "Start learning",
                    buttonType: ButtonType.primary,
                  ),
                  AppButton(
                    onPressed:
                        onViewHistoryPressed ??
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HistoryScreen(
                              flashcardSet: flashcardSet,
                              flashcardService: flashcardService,
                            ),
                          ),
                        ),
                    label: "View history",
                    buttonType: ButtonType.secondary,
                    textColor: Colors.white,
                  ),
                ],
              ),
              
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  const SectionHeading(label: "Flashcards"),
                  flashcardSectionContent,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
