import 'package:think_flash/util/uuid_generator.dart';

class CardEvaluation {
  final String id;
  final String flashcardId;
  final bool isCorrect;

  CardEvaluation({required this.flashcardId, required this.isCorrect})
    : id = uuidGenerator.v4();
}
