import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_set.dart';

class FlashcardSetEditTile extends StatelessWidget {
  const FlashcardSetEditTile({
    super.key,
    required this.flashcardSet,
    required this.onDeletePressed,
    required this.onEditPressed,
    required this.onTileClick,
  });

  final FlashcardSet flashcardSet;
  final void Function(FlashcardSet) onDeletePressed;
  final void Function(FlashcardSet) onEditPressed;
  final void Function(FlashcardSet) onTileClick;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () => onTileClick(flashcardSet),
        title: Text(flashcardSet.name),
        subtitle: Text("Contains ${flashcardSet.totalFlashcard} flashcards."),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => onEditPressed(flashcardSet),
              icon: const Icon(Icons.edit),
            ),
            IconButton(
              onPressed: () => onDeletePressed(flashcardSet),
              icon: const Icon(Icons.delete),
            ),
          ],
        ),
      ),
    );
  }
}
