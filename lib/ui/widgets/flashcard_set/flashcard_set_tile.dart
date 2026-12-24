


import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/ui/widgets/common/button.dart';

class FlashcardSetTile extends StatelessWidget {
  const FlashcardSetTile({super.key, required this.flashcardSet, required this.onDeletePressed, required this.onEditPressed, required this.onStartLearningPressed});

  final FlashcardSet flashcardSet;

  final void Function(FlashcardSet) onDeletePressed;
  final void Function(FlashcardSet) onEditPressed;
  final void Function(FlashcardSet) onStartLearningPressed;
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(flashcardSet.name),
        subtitle: Text("Contains ${flashcardSet.totalFlashcard} flashcards."),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(onPressed: () => onStartLearningPressed(flashcardSet), label: "Start learning", buttonType: ButtonType.primary),
            IconButton(onPressed: () => onEditPressed(flashcardSet), icon: Icon(Icons.edit)),
            IconButton(onPressed: () => onDeletePressed(flashcardSet), icon: Icon(Icons.delete),)
          ],
        ),
      )
    );
  }
}