import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/screen/flashcard_set/flashcard_set_detail_screen.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';
import 'package:think_flash/ui/screen/flashcard_set/category_filter.dart';
import 'package:think_flash/ui/screen/flashcard_set/category_form.dart';
import 'package:think_flash/ui/screen/flashcard_set/flashcard_set_form.dart';
import 'package:think_flash/ui/screen/flashcard_set/import_form.dart';
import 'package:think_flash/ui/widgets/flashcard_set/flashcard_set_edit_tile.dart';

class FlashcardSetScreen extends StatefulWidget {
  const FlashcardSetScreen({super.key, required this.flashcardService});

  final ThinkFlashService flashcardService;

  @override
  State<FlashcardSetScreen> createState() => _FlashcardSetScreenState();
}

class _FlashcardSetScreenState extends State<FlashcardSetScreen> {
  Set<FlashcardCategory> selectedCategories = {};

  void onCreateCategoryPress(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) => CategoryForm(flashcardService: widget.flashcardService),
    );
  }

  void onImportSetsPress(BuildContext context) async {
    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) => ImportForm(flashcardService: widget.flashcardService),
    );
    setState(() {});
  }

  void onCreateFlashcardSetPress(BuildContext context) async {
    await Navigator.push(context, MaterialPageRoute(builder: (context) => FlashcardSetForm(flashcardService: widget.flashcardService)));
    setState(() {
      
    });
  }

  void onDeletePressed(FlashcardSet flashcardSet){
    setState(() {
      widget.flashcardService.removeFlashcardSet(flashcardSet.id);
    });
  }

  void onEditPressed(FlashcardSet flashcardSet) async{
    await Navigator.push(context, MaterialPageRoute(builder: (context) => FlashcardSetForm(flashcardService: widget.flashcardService, flashcardSet: flashcardSet)));
    setState(() {
      
    });
  }

  void onFilterPressed(BuildContext context) async {
    Set<FlashcardCategory>? result =
        await showModalBottomSheet<Set<FlashcardCategory>>(
          isScrollControlled: true,
          context: context,
          builder: (context) => CategoryFilter(
            categories: widget.flashcardService.categories,
            initialSelectedCategories: selectedCategories,
          ),
        );

    if (result == null) return;

    setState(() {
      selectedCategories = result;
    });
  }

  void onFlashcardSetClick(FlashcardSet flashCardSet){
    Navigator.push(context, MaterialPageRoute(builder: (context) => FlashcardSetDetailScreen(flashcardService: widget.flashcardService, flashcardSet: flashCardSet)));
  }

  Widget get flashcardSetsSectionContent {
    List<FlashcardSet> filteredSets = widget.flashcardService
        .filterFlashcardSetByCategories(
          selectedCategories.map((category) => category.id).toList(),
        );

    if (filteredSets.isEmpty) {
      return Text(
        widget.flashcardService.flashcardSets.isEmpty
            ? "There's no flashcard set yet!"
            : "No flashcard sets match the selected categories!",
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: filteredSets.length,
      itemBuilder: (context, index) => FlashcardSetEditTile(
        flashcardSet: filteredSets[index],
        onDeletePressed: (flashcardSet) => onDeletePressed(flashcardSet),
        onEditPressed: (flashcardSet) => onEditPressed(flashcardSet),
        onTileClick: (flashcardSet) => onFlashcardSetClick(flashcardSet),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Text(
                  "Start your learning here",
                  style: TextStyle(fontWeight: FontWeight(800), fontSize: 20),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    AppButton(
                      onPressed: () => onCreateCategoryPress(context),
                      label: "+ New Category",
                      buttonType: ButtonType.secondary,
                      textColor: Colors.white,
                    ),
                    AppButton(
                      onPressed: () => onImportSetsPress(context),
                      label: "Import Sets",
                      buttonType: ButtonType.primary,
                    ),
                    AppButton(
                      onPressed: () => onCreateFlashcardSetPress(context),
                      label: "+ Create a new set",
                      buttonType: ButtonType.primary,
                    ),
                  ],
                ),
              ],
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SectionHeading(label: "Your flashcard sets"),
                    AppButton(
                      onPressed: () => onFilterPressed(context),
                      label: "Filter",
                      buttonType: ButtonType.secondary,
                      textColor: Colors.white,
                    ),
                  ],
                ),
                flashcardSetsSectionContent,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
