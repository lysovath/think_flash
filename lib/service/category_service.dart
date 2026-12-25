import 'package:think_flash/model/flashcard_category.dart';

class CategoryService {
  final List<FlashcardCategory> categories = [];

  void createCategory(String name) {
    if (name.trim().isEmpty) {
      throw Exception("Category name can't be empty");
    }

    FlashcardCategory newCategory = FlashcardCategory(name: name);
    categories.add(newCategory);
  }

  void removeCategory(String categoryId) {
    FlashcardCategory? flashcardCategory = findCategoryById(categoryId);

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

  FlashcardCategory? findCategoryById(String categoryId) {
    return categories
        .where((category) => category.id == categoryId)
        .firstOrNull;
  }
}
