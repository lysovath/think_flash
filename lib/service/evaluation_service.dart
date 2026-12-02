import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/card_evaluation.dart';

class EvaluationService {
  // Start a new evaluation session
  EvalHistory startEvaluation(FlashcardSet set) {
    final history = EvalHistory(cardEvaluations: []);

    set.evaluationHistories.add(history);

    return history;
  }

  // Evaluate an individual flashcard
  void evaluateCard({
    required EvalHistory history,
    required String flashcardId,
    required bool isCorrect,
  }) {
    final evaluation = CardEvaluation(
      flashcardId: flashcardId,
      isCorrect: isCorrect,
    );

    history.cardEvaluations.add(evaluation);
  }

  // Calculate the score of an evaluation session
  double calculateScore(EvalHistory history) {
    if (history.cardEvaluations.isEmpty) {
      return 0;
    }

    final correctCount = history.cardEvaluations
        .where((evaluation) => evaluation.isCorrect)
        .length;

    return (correctCount / history.cardEvaluations.length) * 100;
  }

  // Get total correct answers
  int getCorrectCount(EvalHistory history) {
    return history.cardEvaluations
        .where((evaluation) => evaluation.isCorrect)
        .length;
  }

  // Get total incorrect answers
  int getIncorrectCount(EvalHistory history) {
    return history.cardEvaluations
        .where((evaluation) => !evaluation.isCorrect)
        .length;
  }

  // Get all evaluation histories of a set
  List<EvalHistory> getHistory(FlashcardSet set) {
    return set.evaluationHistories;
  }

  // Get evaluation history by ID
  EvalHistory? getHistoryById(FlashcardSet set, String historyId) {
    for (final history in set.evaluationHistories) {
      if (history.id == historyId) {
        return history;
      }
    }

    return null;
  }
}
