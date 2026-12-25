import 'dart:convert';

import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/model/flashcard_set_category.dart';
import 'package:think_flash/service/evaluation_service.dart';

class FlashcardService {
  final List<FlashcardSet> flashcardSets = [];
  final List<FlashcardCategory> categories = [];
  final List<FlashcardSetCategory> setCategorys = [];
  final EvaluationService _evaluationService = EvaluationService();

  int get totalFlashcard => flashcardSets.fold(
    0,
    (sum, flashcardSet) => sum + flashcardSet.totalFlashcard,
  );

  void createFlashcardSet(String setName,{ List<String> categoryIds = const [], List<Flashcard> flashCards = const []}) {
    if (setName.trim().isEmpty) {
      throw Exception("setname can't be empty");
    }

    FlashcardSet newFlashcardSet = FlashcardSet(name: setName);

    flashcardSets.add(newFlashcardSet);

    updateBatchCategoryToSet(setId: newFlashcardSet.id, categoryIds: categoryIds);

    for(Flashcard flashcard in flashCards){
      newFlashcardSet.addFlashcard(question: flashcard.question, answer: flashcard.answer);
    }

  }

  void removeFlashcardSet(String setId) {
    FlashcardSet? flashcardSet = _findFlashcardSetById(setId);
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    flashcardSets.removeWhere((set) => set.id == setId);
    setCategorys.removeWhere((ele) => ele.setId == setId);
  }

  void addFlashcardToSet(
    String setId, {
    required String question,
    required String answer,
  }) {
    FlashcardSet? flashcardSet = flashcardSets
        .where((set) => set.id == setId)
        .firstOrNull;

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
    FlashcardSet? flashcardSet = flashcardSets
        .where((set) => set.id == setId)
        .firstOrNull;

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
    FlashcardSet? flashcardSet = _findFlashcardSetById(setId);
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

  List<FlashcardSet> filterFlashcardSetByCategories(List<String> categoryIds) {
    if (categoryIds.isEmpty) {
      return flashcardSets;
    }

    Set flashcardSetIds = {};

    for (String categoryId in categoryIds) {
      for (int i = 0; i < setCategorys.length; i++) {
        if (setCategorys[i].categoryId == categoryId) {
          flashcardSetIds.add(setCategorys[i].setId);
        }
      }
    }

    List<FlashcardSet> cardSets = [];

    for (String flashcardSetId in flashcardSetIds) {
      FlashcardSet? flashcardSet = _findFlashcardSetById(flashcardSetId);
      if (flashcardSet != null) {
        cardSets.add(flashcardSet);
      }
    }

    return cardSets;
  }

  void createCategory(String name) {
    if (name.trim().isEmpty) {
      throw Exception("Category name can't be empty");
    }

    FlashcardCategory newCategory = FlashcardCategory(name: name);
    categories.add(newCategory);
  }

  void removeCategory(String categoryId) {
    FlashcardCategory? flashcardCategory = categories
        .where((category) => category.id == categoryId)
        .firstOrNull;

    if (flashcardCategory == null) {
      throw Exception("This Category doesn't exist");
    }

    categories.removeWhere((category) => category.id == categoryId);
  }

  void updateCategory(String categoryId, String newName) {
    if (newName.trim().isEmpty) {
      throw Exception("Name can't be empty");
    }

    int categoryIdx = categories.indexWhere(
      (category) => category.id == categoryId,
    );
    if (categoryIdx == -1) {
      throw Exception("Category doesn't exist");
    }

    categories[categoryIdx].name = newName;
  }

  void assignedCategoryToSet({
    required String setId,
    required String categoryId,
  }) {
    FlashcardSet? flashcardSet = flashcardSets
        .where((set) => set.id == setId)
        .firstOrNull;
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    FlashcardCategory? flashcardCategory = categories
        .where((category) => category.id == categoryId)
        .firstOrNull;
    if (flashcardCategory == null) {
      throw Exception("Category doesn't exist");
    }

    FlashcardSetCategory? setCategory = setCategorys
        .where((ele) => ele.setId == setId && ele.categoryId == categoryId)
        .firstOrNull;
    if (setCategory != null) {
      throw Exception("Category already assigned for this set.");
    }

    FlashcardSetCategory newsetCategory = FlashcardSetCategory(
      setId: setId,
      categoryId: categoryId,
    );
    setCategorys.add(newsetCategory);
  }

  void updateBatchCategoryToSet({
    required String setId,
    required List<String> categoryIds,
  }) {
    FlashcardSet? flashcardSet = _findFlashcardSetById(setId);
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    Set<String> targetCategoryIds = categoryIds.toSet();
    Set<String> existingCategoryIds = categories
        .map((category) => category.id)
        .toSet();
    List<String> missingCategoryIds = targetCategoryIds
        .where((id) => !existingCategoryIds.contains(id))
        .toList();

    if (missingCategoryIds.isNotEmpty) {
      throw Exception(
        "Categories don't exist: ${missingCategoryIds.join(', ')}",
      );
    }

    setCategorys.removeWhere((ele) => ele.setId == setId);
    for (String categoryId in targetCategoryIds) {
      setCategorys.add(
        FlashcardSetCategory(setId: setId, categoryId: categoryId),
      );
    }
  }

  void removeCategoryFromSet({
    required String setId,
    required String categoryId,
  }) {
    FlashcardSetCategory? setCategory = setCategorys
        .where((ele) => ele.setId == setId && ele.categoryId == categoryId)
        .firstOrNull;
    if (setCategory == null) {
      throw Exception("Category has not assigned to this set!");
    }

    setCategorys.removeWhere(
      (ele) => ele.setId == setId && ele.categoryId == categoryId,
    );
  }

  String exportFlashcardSet({required List<String> flashcardSetIds}) {

    List<FlashcardSet> flashcardSets = [];

    for(String flashcardSetId in flashcardSetIds){
      FlashcardSet? flashcardSet = _findFlashcardSetById(flashcardSetId);

      if(flashcardSet == null) throw Exception("1 or more sets not found.");

      flashcardSets.add(flashcardSet);
    }

    String res = jsonEncode(flashcardSets);
    return res;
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

  EvalHistory startEvaluation(FlashcardSet set) {
    return _evaluationService.startEvaluation(set);
  }

  void evaluateCard({
    required EvalHistory history,
    required String flashcardId,
    required bool isCorrect,
  }) {
    _evaluationService.evaluateCard(
      history: history,
      flashcardId: flashcardId,
      isCorrect: isCorrect,
    );
  }

  double calculateScore(EvalHistory history) {
    return _evaluationService.calculateScore(history);
  }

  int getCorrectCount(EvalHistory history) {
    return _evaluationService.getCorrectCount(history);
  }

  int getIncorrectCount(EvalHistory history) {
    return _evaluationService.getIncorrectCount(history);
  }

  List<EvalHistory> getHistory(FlashcardSet set) {
    return _evaluationService.getHistory(set);
  }

  EvalHistory? getHistoryById(FlashcardSet set, String historyId) {
    return _evaluationService.getHistoryById(set, historyId);
  }

  FlashcardSet? _findFlashcardSetById(String flashcardSetId) {
    return flashcardSets
        .where(((element) => element.id == flashcardSetId))
        .firstOrNull;
  }
}
