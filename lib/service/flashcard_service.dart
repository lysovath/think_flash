

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/model/flashcard_set_category.dart';

class FlashcardService {

  final List<FlashcardSet> flashcardSets = [];
  final List<FlashcardCategory> categories = [];
  final List<FlashcardSetCategory> setCategorys = [];


  void createFlashcardSet(String setName){

    if(setName.trim().isEmpty) {
      throw Exception("setname can't be empty");
    }

    FlashcardSet newFlashcardSet = FlashcardSet(name: setName);
    flashcardSets.add(newFlashcardSet);
  }

  void addFlashcardToSet(String setId, {required String question, required String answer}){
    FlashcardSet? flashcardSet = flashcardSets.where((set) => set.id == setId).firstOrNull;

    if(flashcardSet == null){
      throw Exception("Flashcard set doesn't exist");
    }

    if(question.trim().isEmpty){
      throw Exception("Question must not be empty");
    }

    if(answer.trim().isEmpty){
      throw Exception("Answer must not be empty");
    }

    flashcardSet.addFlashcard(question: question, answer: answer);
  }

  void removeFlashcardFromSet(String setId, String flashcardId){
    FlashcardSet? flashcardSet = flashcardSets.where((set) => set.id == setId).firstOrNull;

    if(flashcardSet == null){
      throw Exception("Flashcard set doesn't exist");
    }

    Flashcard? flashCard = flashcardSet.flashcards.where((flashcard) => flashcard.id == flashcardId).firstOrNull;

    if(flashCard == null){
      throw Exception("Flashcard doesn't exist");
    }

    flashcardSet.flashcards.removeWhere((flashcard) => flashcard.id == flashcardId);
  }

  List<FlashcardSet> filterFlashcardSetByCategories(List<String> categoryIds){

    if(categoryIds.isEmpty){
      return flashcardSets;
    }


    Set flashcardSetIds = {};

    for(String categoryId in categoryIds){
      for(int i = 0; i < setCategorys.length ; i++){
        if(setCategorys[i].categoryId == categoryId){
          flashcardSetIds.add(setCategorys[i].setId);
        }
      }
    }

    List<FlashcardSet> cardSets = [];

    for(String flashcardSetId in flashcardSetIds){
      FlashcardSet? flashcardSet = _findFlashcardSetById(flashcardSetId);
      if(flashcardSet != null){
        cardSets.add(flashcardSet);
      }
    }

    return cardSets;
  }

  void createCategory(String name){

    if(name.trim().isEmpty){
      throw Exception("Category name can't be empty");
    }

    FlashcardCategory newCategory = FlashcardCategory(name: name);
    categories.add(newCategory);
  }

  void removeCategory(String categoryId){

    FlashcardCategory? flashcardCategory = categories.where((category) => category.id == categoryId).firstOrNull;

    if(flashcardCategory == null) {
      throw Exception("This Category doesn't exist");
    }

    categories.removeWhere((category) => category.id == categoryId);
  }

  void updateCategory(String categoryId, String newName){

    if(newName.trim().isEmpty){
      throw Exception("Name can't be empty");
    }

    int categoryIdx = categories.indexWhere((category) => category.id == categoryId);
    if(categoryIdx == -1){
      throw Exception("Category doesn't exist");
    }

    categories[categoryIdx].name = newName;
  }

  void assignedCategoryToSet({required String setId, required String categoryId}){
    FlashcardSet? flashcardSet = flashcardSets.where((set) => set.id == setId).firstOrNull;
    if(flashcardSet == null){
      throw Exception("Flashcard set doesn't exist");
    }

    FlashcardCategory? flashcardCategory = categories.where((category) => category.id == categoryId).firstOrNull;
    if(flashcardCategory == null){
      throw Exception("Category doesn't exist");
    }
    
    FlashcardSetCategory? setCategory = setCategorys.where((ele) => ele.setId == setId && ele.categoryId == categoryId).firstOrNull;
    if(setCategory != null){
      throw Exception("Category already assigned for this set.");
    }

    FlashcardSetCategory newsetCategory = FlashcardSetCategory(setId: setId, categoryId: categoryId);
    setCategorys.add(newsetCategory);
  }

  void removeCategoryFromSet({required String setId, required String categoryId}){
    FlashcardSetCategory? setCategory = setCategorys.where((ele) => ele.setId == setId && ele.categoryId == categoryId).firstOrNull;
    if(setCategory == null){
      throw Exception("Category has not assigned to this set!");
    }

    setCategorys.removeWhere((ele) => ele.setId == setId && ele.categoryId == categoryId);
  }

  String exportFlashcardSet({required String flashcardSetId}){
    FlashcardSet? flashcardSet = _findFlashcardSetById(flashcardSetId);
    
    if(flashcardSet == null) throw Exception("Flashcard set doesn't exist");

    String res = jsonEncode(flashcardSet.toJson());
    print(res);
    return res;
  }


  FlashcardSet importFlashcardSet(String text){
    var res = jsonDecode(text);

    if(res is! Map) throw Exception("Invalid File content 1");

    if(res["name"] == null || res["name"] is! String) throw Exception("Invalid File content 2");

    if(res["cards"] == null || res["cards"] is! List) throw Exception("Invalid File content 3");

    FlashcardSet flashcardSet = FlashcardSet(name: res["name"]);

    for(var card in res["cards"]){
      if(card is! Map) throw Exception("Invalid File content 4");

      if(card["question"] == null || card["answer"] == null) throw Exception("Invalid File content 5");
      if(card["question"] is! String || card["answer"] is! String) throw Exception("Invalid File content 6");

      flashcardSet.addFlashcard(question: card["question"], answer: card["answer"]);
    }
    return flashcardSet;
  }

  FlashcardSet? _findFlashcardSetById(String flashcardSetId){
    return flashcardSets.where(((element) => element.id == flashcardSetId)).firstOrNull;
  }
}