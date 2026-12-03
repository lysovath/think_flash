

import 'package:think_flash/util/uuid_generator.dart';

class Flashcard {

  
  String id;
  String question;
  String answer;

  Flashcard({required this.question, required this.answer}) : id = uuidGenerator.v4();


  Map<String, String> toJson(){
    return {
      "question": question,
      "answer": answer
    };
  }
}