import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/util/uuid_generator.dart';

class FlashcardSet {

  String id;
  String name;
  List<Flashcard> flashcards = [];

  List<EvalHistory> evaluationHistories = [];

  FlashcardSet({required this.name}) : id = uuidGenerator.v4();

  int get totalFlashcard => flashcards.length;

  void addFlashcard({required String question, required String answer}){
    Flashcard newFlashcard = Flashcard(question: question, answer: answer);
    flashcards.add(newFlashcard);
  }

  Map<String, dynamic> toJson(){
    return {
      "name": name,
      "cards": flashcards.map((flashcard) => flashcard.toJson()).toList()
    };
  }
}
