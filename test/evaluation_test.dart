import 'package:flutter_test/flutter_test.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/evaluation_service.dart';

void main() {
  // Start a new evaluation
  test('starts a new evaluation history', () {
    final evaluationService = EvaluationService();

    final flashcardSet = FlashcardSet(name: 'Programming');

    final history = evaluationService.startEvaluation(flashcardSet);

    expect(history.cardEvaluations.length, 0);
    expect(flashcardSet.evaluationHistories.length, 1);
  });

  // Evaluate a card as correct
  test('records a correct card evaluation', () {
    final evaluationService = EvaluationService();

    final card = Flashcard(
      question: 'What is Flutter?',
      answer: 'A UI toolkit',
    );

    final flashcardSet = FlashcardSet(
      name: 'Programming',
    );

    flashcardSet.addFlashcard(question: card.question, answer: card.answer);

    final history = evaluationService.startEvaluation(flashcardSet);

    evaluationService.evaluateCard(
      history: history,
      flashcardId: card.id,
      isCorrect: true,
    );

    expect(history.cardEvaluations.length, 1);
    expect(history.cardEvaluations.first.isCorrect, true);
  });

  // Evaluate a card as incorrect
  test('records an incorrect card evaluation', () {
    final evaluationService = EvaluationService();

    final card = Flashcard(
      question: 'What is Dart?',
      answer: 'A programming language',
    );

    final flashcardSet = FlashcardSet(
      name: 'Programming',
    );

    flashcardSet.addFlashcard(question: card.question, answer: card.answer);

    final history = evaluationService.startEvaluation(flashcardSet);

    evaluationService.evaluateCard(
      history: history,
      flashcardId: card.id,
      isCorrect: false,
    );

    expect(history.cardEvaluations.length, 1);
    expect(history.cardEvaluations.first.isCorrect, false);
  });

  // All cards are correct
  test('calculates 100 percent when all cards are correct', () {
    final evaluationService = EvaluationService();

    final card1 = Flashcard(question: 'Question 1', answer: 'Answer 1');
    final card2 = Flashcard(question: 'Question 2', answer: 'Answer 2');

    final flashcardSet = FlashcardSet(
      name: 'Programming',
    );

    flashcardSet.addFlashcard(question: card1.question, answer: card1.answer);
    flashcardSet.addFlashcard(question: card2.question, answer: card2.answer);

    final history = evaluationService.startEvaluation(flashcardSet);

    for (final card in flashcardSet.flashcards) {
      evaluationService.evaluateCard(
        history: history,
        flashcardId: card.id,
        isCorrect: true,
      );
    }

    expect(evaluationService.calculateScore(history), 100.0);
  });

  // All cards are incorrect
  test('calculates zero percent when all cards are incorrect', () {
    final evaluationService = EvaluationService();

    final card1 = Flashcard(question: 'Question 1', answer: 'Answer 1');
    final card2 = Flashcard(question: 'Question 2', answer: 'Answer 2');

    final flashcardSet = FlashcardSet(
      name: 'Programming',
    );

    flashcardSet.addFlashcard(question: card1.question, answer: card1.answer);
    flashcardSet.addFlashcard(question: card2.question, answer: card2.answer);


    final history = evaluationService.startEvaluation(flashcardSet);

    for (final card in flashcardSet.flashcards) {
      evaluationService.evaluateCard(
        history: history,
        flashcardId: card.id,
        isCorrect: false,
      );
    }

    expect(evaluationService.calculateScore(history), 0.0);
  });

  // Mixed correct and incorrect results
  test('calculates the correct percentage for mixed results', () {
    final evaluationService = EvaluationService();

    final card1 = Flashcard(question: 'Question 1', answer: 'Answer 1');
    final card2 = Flashcard(question: 'Question 2', answer: 'Answer 2');

    final flashcardSet = FlashcardSet(
      name: 'Programming',
    );

    flashcardSet.addFlashcard(question: card1.question, answer: card1.answer);
    flashcardSet.addFlashcard(question: card2.question, answer: card2.answer);

    final history = evaluationService.startEvaluation(flashcardSet);

    evaluationService.evaluateCard(
      history: history,
      flashcardId: card1.id,
      isCorrect: true,
    );

    evaluationService.evaluateCard(
      history: history,
      flashcardId: card2.id,
      isCorrect: false,
    );

    expect(evaluationService.calculateScore(history), 50.0);
  });

  // No cards evaluated
  test('returns zero when no cards have been evaluated', () {
    final evaluationService = EvaluationService();

    final flashcardSet = FlashcardSet(name: 'Programming');

    final history = evaluationService.startEvaluation(flashcardSet);

    expect(evaluationService.calculateScore(history), 0.0);
  });

  // Retrieve all evaluation histories
  test('retrieves all evaluation histories of a flashcard Set', () {
    final evaluationService = EvaluationService();

    final flashcardSet = FlashcardSet(name: 'Programming');

    evaluationService.startEvaluation(flashcardSet);
    evaluationService.startEvaluation(flashcardSet);

    final histories = evaluationService.getHistory(flashcardSet);

    expect(histories.length, 2);
  });

  // Keep results separate across evaluation sessions
  test('keeps results separate across evaluation sessions', () {
    final evaluationService = EvaluationService();

    final card1 = Flashcard(question: 'Question 1', answer: 'Answer 1');
    final card2 = Flashcard(question: 'Question 2', answer: 'Answer 2');

    final flashcardSet = FlashcardSet(
      name: 'Programming',
    );

    flashcardSet.addFlashcard(question: card1.question, answer: card1.answer);
    flashcardSet.addFlashcard(question: card2.question, answer: card2.answer);

    final firstHistory = evaluationService.startEvaluation(flashcardSet);

    evaluationService.evaluateCard(
      history: firstHistory,
      flashcardId: card1.id,
      isCorrect: true,
    );

    final secondHistory = evaluationService.startEvaluation(flashcardSet);

    evaluationService.evaluateCard(
      history: secondHistory,
      flashcardId: card2.id,
      isCorrect: false,
    );

    expect(firstHistory.cardEvaluations.length, 1);
    expect(secondHistory.cardEvaluations.length, 1);

    expect(evaluationService.calculateScore(firstHistory), 100.0);
    expect(evaluationService.calculateScore(secondHistory), 0.0);
  });
}
