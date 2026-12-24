import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';

class FlashcardTile extends StatelessWidget {
  const FlashcardTile({super.key, required this.flashcard});

  final Flashcard flashcard;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(flashcard.question),
        subtitle: Text(flashcard.answer),
      ),
    );
  }
}
