import 'dart:convert';

import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_set.dart';

class FlashcardSetService {
  final List<FlashcardSet> flashcardSets = [];

  int get totalFlashcard => flashcardSets.fold(
    0,
    (sum, flashcardSet) => sum + flashcardSet.totalFlashcard,
  );

  FlashcardSet createFlashcardSet(
    String setName, {
    List<Flashcard> flashCards = const [],
  }) {
    if (setName.trim().isEmpty) {
      throw Exception("setname can't be empty");
    }

    FlashcardSet newFlashcardSet = FlashcardSet(name: setName);
    flashcardSets.add(newFlashcardSet);

    for (Flashcard flashcard in flashCards) {
      newFlashcardSet.addFlashcard(
        question: flashcard.question,
        answer: flashcard.answer,
      );
    }

    return newFlashcardSet;
  }

  void removeFlashcardSet(String setId) {
    FlashcardSet? flashcardSet = findFlashcardSetById(setId);
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    flashcardSets.removeWhere((set) => set.id == setId);
  }

  void addFlashcardToSet(
    String setId, {
    required String question,
    required String answer,
  }) {
    FlashcardSet? flashcardSet = findFlashcardSetById(setId);

    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    if (question.trim().isEmpty) {
      throw Exception("Question must not be empty");
    }

    if (answer.trim().isEmpty) {
      throw Exception("Answer must not be empty");
    }

    flashcardSet.addFlashcard(question: question, answer: answer);
  }

  void removeFlashcardFromSet(String setId, String flashcardId) {
    FlashcardSet? flashcardSet = findFlashcardSetById(setId);

    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    Flashcard? flashCard = flashcardSet.flashcards
        .where((flashcard) => flashcard.id == flashcardId)
        .firstOrNull;

    if (flashCard == null) {
      throw Exception("Flashcard doesn't exist");
    }

    flashcardSet.flashcards.removeWhere(
      (flashcard) => flashcard.id == flashcardId,
    );
  }

  void updateFlashcardsToSet({
    required String setId,
    required List<Flashcard> flashcards,
  }) {
    FlashcardSet? flashcardSet = findFlashcardSetById(setId);
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    for (Flashcard flashcard in flashcards) {
      if (flashcard.question.trim().isEmpty) {
        throw Exception("Question must not be empty");
      }
      if (flashcard.answer.trim().isEmpty) {
        throw Exception("Answer must not be empty");
      }
    }

    List<Flashcard> targetFlashcards = List.of(flashcards);
    Set<String> targetFlashcardIds = targetFlashcards
        .map((card) => card.id)
        .toSet();

    flashcardSet.flashcards.removeWhere(
      (card) => !targetFlashcardIds.contains(card.id),
    );

    Set<String> existingFlashcardIds = flashcardSet.flashcards
        .map((card) => card.id)
        .toSet();

    for (Flashcard flashcard in targetFlashcards) {
      if (!existingFlashcardIds.contains(flashcard.id)) {
        flashcardSet.addFlashcard(
          question: flashcard.question,
          answer: flashcard.answer,
        );
      }
    }
  }

  String exportFlashcardSet({required List<String> flashcardSetIds}) {
    List<FlashcardSet> selectedSets = [];

    for (String flashcardSetId in flashcardSetIds) {
      FlashcardSet? flashcardSet = findFlashcardSetById(flashcardSetId);

      if (flashcardSet == null) throw Exception("1 or more sets not found.");

      selectedSets.add(flashcardSet);
    }

    return jsonEncode(selectedSets);
  }

  List<FlashcardSet> importFlashcardSet(String text) {
    var decoded = jsonDecode(text);

    if (decoded is! List) {
      throw Exception("Invalid File content");
    }

    List<FlashcardSet> importedSets = [];

    for (var res in decoded) {
      if (res is! Map) {
        throw Exception("Invalid File content");
      }

      if (res["name"] == null || res["name"] is! String) {
        throw Exception("Invalid File content");
      }

      if (res["cards"] == null || res["cards"] is! List) {
        throw Exception("Invalid File content");
      }

      FlashcardSet flashcardSet = FlashcardSet(name: res["name"]);

      for (var card in res["cards"]) {
        if (card is! Map) {
          throw Exception("Invalid File content 4");
        }

        if (card["question"] == null || card["answer"] == null) {
          throw Exception("Invalid File content 5");
        }
        if (card["question"] is! String || card["answer"] is! String) {
          throw Exception("Invalid File content 6");
        }

        flashcardSet.addFlashcard(
          question: card["question"],
          answer: card["answer"],
        );
      }

      importedSets.add(flashcardSet);
    }

    return importedSets;
  }

  FlashcardSet? findFlashcardSetById(String flashcardSetId) {
    return flashcardSets
        .where((element) => element.id == flashcardSetId)
        .firstOrNull;
  }
}
