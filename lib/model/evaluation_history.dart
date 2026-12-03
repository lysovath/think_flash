import 'package:think_flash/model/card_evaluation.dart';
import 'package:think_flash/util/uuid_generator.dart';

class EvalHistory {

  final String id;
  final List<CardEvaluation> cardEvaluations;
  final DateTime date;

  EvalHistory({required this.cardEvaluations})
    : id = uuidGenerator.v4(), date = DateTime.now();

  int get totalEvaluated => cardEvaluations.length;

  int get correctCount => cardEvaluations.where((e) => e.isCorrect).length;

  int get incorrectCount => cardEvaluations.where((e) => !e.isCorrect).length;

  double get averageScore {
    if (cardEvaluations.isEmpty) return 0;
    return (correctCount / totalEvaluated) * 100;
  }
}
