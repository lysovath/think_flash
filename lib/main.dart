

import 'package:flutter/material.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/ui/screen/main_screen.dart';

void main(){

  FlashcardService flashcardService = FlashcardService();

  runApp(MaterialApp(
    home: MainScreen(flashcardService: flashcardService),
    debugShowCheckedModeBanner: false,
  ));
}