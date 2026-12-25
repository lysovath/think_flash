import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';
import 'package:think_flash/ui/widgets/flashcard_set/flashcard_set_tile.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key, required this.flashcardService});

  final ThinkFlashService flashcardService;

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final Set<String> selectedSetIds = {};

  List<FlashcardSet> get flashcardSets => widget.flashcardService.flashcardSets;

  bool get hasSelection => selectedSetIds.isNotEmpty;

  ButtonType get exportButtonType =>
      hasSelection ? ButtonType.primary : ButtonType.disabled;
      
  String get exportButtonLabel =>
      hasSelection ? "Export (${selectedSetIds.length})" : "Export";

  void onToggleSet(FlashcardSet flashcardSet) {
    setState(() {
      if (selectedSetIds.contains(flashcardSet.id)) {
        selectedSetIds.remove(flashcardSet.id);
      } else {
        selectedSetIds.add(flashcardSet.id);
      }
    });
  }

  void onExportPressed() {
    String exportedJson = widget.flashcardService.exportFlashcardSet(
      flashcardSetIds: selectedSetIds.toList(),
    );

    Clipboard.setData(ClipboardData(text: exportedJson));
    

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Copied ${selectedSetIds.length} flashcard set JSON to clipboard.",
        ),
      ),
    );
  }

  Widget get flashcardSetsSectionContent {
    if (flashcardSets.isEmpty) {
      return const Text("There is no flashcard set yet!");
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: flashcardSets.length,
      itemBuilder: (context, index) => FlashcardSetTile(
        flashcardSet: flashcardSets[index],
        isSelected: selectedSetIds.contains(flashcardSets[index].id),
        onTap: onToggleSet,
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
            const Text(
              "Export flashcard sets",
              style: TextStyle(fontWeight: FontWeight(800), fontSize: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SectionHeading(label: "Select flashcard sets"),
                    AppButton(
                      onPressed: onExportPressed,
                      label: exportButtonLabel,
                      buttonType: exportButtonType,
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
