


import 'package:flutter_test/flutter_test.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/flashcard_service.dart';

void main(){
  test("SuccessFully Create a Set",() {
    final flashcardService = FlashcardService();

    flashcardService.createFlashcardSet("Test");

    expect(flashcardService.flashcardSets.length, 1);

    expect(flashcardService.flashcardSets.first.name, "Test");
  });

  test("Successfully create flashcard", () {
    final flashcardService = FlashcardService();

    flashcardService.createFlashcardSet("Test");
    String setId = flashcardService.flashcardSets.first.id;
    flashcardService.addFlashcardToSet(setId, question: "Who there?", answer: "Knock Knock"); 
      
    expect(flashcardService.flashcardSets.first.flashcards.first.question, "Who there?");
    expect(flashcardService.flashcardSets.first.flashcards.first.answer, "Knock Knock");
  });

  test("Successfully remove flashcard from Set", (){
    final flashcardService = FlashcardService();

    flashcardService.createFlashcardSet("Test");
    String setId = flashcardService.flashcardSets.first.id;
    flashcardService.addFlashcardToSet(setId, question: "Who there?", answer: "Knock Knock"); 
      
    expect(flashcardService.flashcardSets.first.flashcards.first.question, "Who there?");
    expect(flashcardService.flashcardSets.first.flashcards.first.answer, "Knock Knock");

    String flashcardId = flashcardService.flashcardSets.first.flashcards.first.id;

    flashcardService.removeFlashcardFromSet(setId, flashcardId);
    
    expect(flashcardService.flashcardSets.first.flashcards.length, 0);
  });

  test("Successfully create a category", () {
    final flashcardService = FlashcardService();

    flashcardService.createCategory("Test");

    expect(flashcardService.categories.first.name, "Test");
  });

  test("Successfully assigned a category to a Set", () {
    final flashcardService = FlashcardService();

    flashcardService.createFlashcardSet("Set1");
    flashcardService.createCategory("Category1");

    String setId = flashcardService.flashcardSets.first.id;
    String categoryId = flashcardService.categories.first.id;

    flashcardService.assignedCategoryToSet(setId: setId, categoryId: categoryId);

    expect(flashcardService.setCategorys.first.setId, setId);
    expect(flashcardService.setCategorys.first.categoryId, categoryId);
  });

  test("Successfully export flashcard", () {
    final flashcardService = FlashcardService();

    flashcardService.createFlashcardSet("Test");
    flashcardService.addFlashcardToSet(flashcardService.flashcardSets.first.id, question: "Hello", answer: "World");

    flashcardService.exportFlashcardSet(flashcardSetIds: [flashcardService.flashcardSets.first.id]);

    expect('[{"name":"Test","cards":[{"question":"Hello","answer":"World"}]}]', flashcardService.exportFlashcardSet(flashcardSetIds: [flashcardService.flashcardSets.first.id]));
  });

  test("Successfully import flashcard", () {
    final flashcardService = FlashcardService();

    List<FlashcardSet> flashcardSets = flashcardService.importFlashcardSet('[{"name": "General Knowledge","cards": [{"question": "What is the largest planet?","answer": "Jupiter"}]}]');

    expect("General Knowledge", flashcardSets.first.name);
    expect(1, flashcardSets.first.flashcards.length);
  });
}