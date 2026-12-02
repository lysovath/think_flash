

import 'package:think_flash/util/uuid_generator.dart';

class FlashcardCategory {


  String id;
  String name;

  FlashcardCategory({required this.name}) : id = uuidGenerator.v4();
}