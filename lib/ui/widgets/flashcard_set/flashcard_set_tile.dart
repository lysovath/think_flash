import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_set.dart';

class FlashcardSetTile extends StatelessWidget {
  const FlashcardSetTile({
    super.key,
    required this.flashcardSet,
    required this.onTap,
    this.isSelected = false,
  });

  final FlashcardSet flashcardSet;
  final bool isSelected;
  final void Function(FlashcardSet) onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () => onTap(flashcardSet),
        title: Text(flashcardSet.name),
        subtitle: Text("Contains ${flashcardSet.totalFlashcard} flashcards."),
        trailing: Checkbox(
          value: isSelected,
          onChanged: (isSelected) => onTap(flashcardSet),
        ),
      ),
    );
  }
}
