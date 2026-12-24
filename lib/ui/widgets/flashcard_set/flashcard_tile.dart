


import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';

class FlashcardTile extends StatelessWidget {
  const FlashcardTile({super.key, required this.flashcard, required this.onEditPressed, required this.onDeletePressed});

  final Flashcard flashcard;
  final void Function(Flashcard) onEditPressed;
  final void Function(Flashcard) onDeletePressed;

  @override
  Widget build(BuildContext context) {
        return Card(
      child: ListTile(
        title: Text(flashcard.question),
        subtitle: Text(flashcard.answer),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: () => onEditPressed(flashcard), icon: Icon(Icons.edit)),
            IconButton(onPressed: () => onDeletePressed(flashcard), icon: Icon(Icons.delete),)
          ],
        ),
      )
    );
  }
}