import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/model/flashcard_set_category.dart';
import 'package:think_flash/service/category_service.dart';
import 'package:think_flash/service/evaluation_service.dart';
import 'package:think_flash/service/flashcard_set_category_service.dart';
import 'package:think_flash/service/flashcard_set_service.dart';

class FlashcardService {
  final FlashcardSetService _flashcardSetService = FlashcardSetService();
  final CategoryService _categoryService = CategoryService();

  late final FlashcardSetCategoryService _flashcardSetCategoryService =
      FlashcardSetCategoryService(
        flashcardSetService: _flashcardSetService,
        categoryService: _categoryService,
      );
      
  final EvaluationService _evaluationService = EvaluationService();

  List<FlashcardSet> get flashcardSets => _flashcardSetService.flashcardSets;

  List<FlashcardCategory> get categories => _categoryService.categories;

  List<FlashcardSetCategory> get setCategorys =>
      _flashcardSetCategoryService.setCategorys;

  int get totalFlashcard => _flashcardSetService.totalFlashcard;

  void createFlashcardSet(
    String setName, {
    List<String> categoryIds = const [],
    List<Flashcard> flashCards = const [],
  }) {
    FlashcardSet newFlashcardSet = _flashcardSetService.createFlashcardSet(
      setName,
      flashCards: flashCards,
    );

    _flashcardSetCategoryService.updateBatchCategoryToSet(
      setId: newFlashcardSet.id,
      categoryIds: categoryIds,
    );
  }

  void removeFlashcardSet(String setId) {
    _flashcardSetService.removeFlashcardSet(setId);
    _flashcardSetCategoryService.removeAllBySetId(setId);
  }

  void addFlashcardToSet(
    String setId, {
    required String question,
    required String answer,
  }) {
    _flashcardSetService.addFlashcardToSet(
      setId,
      question: question,
      answer: answer,
    );
  }

  void removeFlashcardFromSet(String setId, String flashcardId) {
    _flashcardSetService.removeFlashcardFromSet(setId, flashcardId);
  }

  void updateFlashcardsToSet({
    required String setId,
    required List<Flashcard> flashcards,
  }) {
    _flashcardSetService.updateFlashcardsToSet(
      setId: setId,
      flashcards: flashcards,
    );
  }

  List<FlashcardSet> filterFlashcardSetByCategories(List<String> categoryIds) {
    return _flashcardSetCategoryService.filterFlashcardSetByCategories(
      categoryIds,
    );
  }

  void createCategory(String name) {
    _categoryService.createCategory(name);
  }

  void removeCategory(String categoryId) {
    _categoryService.removeCategory(categoryId);
  }

  void updateCategory(String categoryId, String newName) {
    _categoryService.updateCategory(categoryId, newName);
  }

  void assignedCategoryToSet({
    required String setId,
    required String categoryId,
  }) {
    _flashcardSetCategoryService.assignedCategoryToSet(
      setId: setId,
      categoryId: categoryId,
    );
  }

  void updateBatchCategoryToSet({
    required String setId,
    required List<String> categoryIds,
  }) {
    _flashcardSetCategoryService.updateBatchCategoryToSet(
      setId: setId,
      categoryIds: categoryIds,
    );
  }

  void removeCategoryFromSet({
    required String setId,
    required String categoryId,
  }) {
    _flashcardSetCategoryService.removeCategoryFromSet(
      setId: setId,
      categoryId: categoryId,
    );
  }

  String exportFlashcardSet({required List<String> flashcardSetIds}) {
    return _flashcardSetService.exportFlashcardSet(
      flashcardSetIds: flashcardSetIds,
    );
  }

  List<FlashcardSet> importFlashcardSet(String text) {
    return _flashcardSetService.importFlashcardSet(text);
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
}
