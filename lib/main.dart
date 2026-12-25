

import 'package:flutter/material.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/screen/main_screen.dart';

void main(){

  ThinkFlashService flashcardService = ThinkFlashService();

  runApp(MaterialApp(
    home: MainScreen(flashcardService: flashcardService),
    debugShowCheckedModeBanner: false,
  ));
}