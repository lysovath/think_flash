import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/model/flashcard_set_category.dart';
import 'package:think_flash/service/category_service.dart';
import 'package:think_flash/service/flashcard_set_service.dart';

class FlashcardSetCategoryService {
  FlashcardSetCategoryService({
    required this._flashcardSetService,
    required this._categoryService,
  });

  final FlashcardSetService _flashcardSetService;
  final CategoryService _categoryService;
  final List<FlashcardSetCategory> setCategorys = [];

  void assignedCategoryToSet({
    required String setId,
    required String categoryId,
  }) {
    FlashcardSet? flashcardSet = _flashcardSetService.findFlashcardSetById(
      setId,
    );
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    FlashcardCategory? flashcardCategory = _categoryService.findCategoryById(
      categoryId,
    );
    if (flashcardCategory == null) {
      throw Exception("Category doesn't exist");
    }

    FlashcardSetCategory? setCategory = setCategorys
        .where((ele) => ele.setId == setId && ele.categoryId == categoryId)
        .firstOrNull;
    if (setCategory != null) {
      throw Exception("Category already assigned for this set.");
    }

    setCategorys.add(
      FlashcardSetCategory(setId: setId, categoryId: categoryId),
    );
  }

  void updateBatchCategoryToSet({
    required String setId,
    required List<String> categoryIds,
  }) {
    FlashcardSet? flashcardSet = _flashcardSetService.findFlashcardSetById(
      setId,
    );
    if (flashcardSet == null) {
      throw Exception("Flashcard set doesn't exist");
    }

    Set<String> targetCategoryIds = categoryIds.toSet();
    Set<String> existingCategoryIds = _categoryService.categories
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

  void removeAllBySetId(String setId) {
    setCategorys.removeWhere((ele) => ele.setId == setId);
  }

  List<FlashcardSet> filterFlashcardSetByCategories(List<String> categoryIds) {
    if (categoryIds.isEmpty) {
      return _flashcardSetService.flashcardSets;
    }

    Set<String> flashcardSetIds = {};

    for (String categoryId in categoryIds) {
      for (int i = 0; i < setCategorys.length; i++) {
        if (setCategorys[i].categoryId == categoryId) {
          flashcardSetIds.add(setCategorys[i].setId);
        }
      }
    }

    List<FlashcardSet> cardSets = [];

    for (String flashcardSetId in flashcardSetIds) {
      FlashcardSet? flashcardSet = _flashcardSetService.findFlashcardSetById(
        flashcardSetId,
      );
      if (flashcardSet != null) {
        cardSets.add(flashcardSet);
      }
    }

    return cardSets;
  }
}
