import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/app_bar.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';
import 'package:think_flash/ui/screen/flashcard_set/flashcard_form.dart';
import 'package:think_flash/ui/widgets/flashcard_set/flashcard_edit_tile.dart';

class FlashcardSetForm extends StatefulWidget {
  const FlashcardSetForm({
    super.key,
    required this.flashcardService,
    this.flashcardSet,
  });

  final ThinkFlashService flashcardService;
  final FlashcardSet? flashcardSet;

  @override
  State<FlashcardSetForm> createState() => _FlashcardSetFormState();
}

class _FlashcardSetFormState extends State<FlashcardSetForm> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController flashcardSetNameController = TextEditingController();

  Set<FlashcardCategory> selectedCategory = {};

  late List<Flashcard> flashcards;

  String get appBarTitle => widget.flashcardSet == null
      ? "Add new flashcard set"
      : "Update flashcard set";

  Widget get flashcardSetCategorySectionContent =>
      widget.flashcardService.categories.isEmpty
      ? Text("There's no category created yet!")
      : Wrap(
          children: widget.flashcardService.categories
              .map(
                (category) => FilterChip(
                  label: Text(category.name),
                  selected: selectedCategory.contains(category),
                  onSelected: (isSelected) =>
                      onSelectedCategory(isSelected, category),
                ),
              )
              .toList(),
        );

  Widget get flashcardSectionContent => flashcards.isEmpty
      ? Text("There's no flashcard yet!")
      : ListView.builder(
          shrinkWrap: true,
          itemCount: flashcards.length,
          itemBuilder: (context, index) => FlashcardEditTile(
            flashcard: flashcards[index],
            onEditPressed: (flashcard) => onEditPressed(flashcard),
            onDeletePressed: (flashcard) => onDeletePressed(flashcard),
          ),
        );

  void onSelectedCategory(bool isSelected, FlashcardCategory category) {
    setState(() {
      if (isSelected) {
        selectedCategory.add(category);
      } else {
        selectedCategory.remove(category);
      }
    });
  }

  void onCreateFlashcardPress() async {
    Flashcard? flashcard = await showModalBottomSheet<Flashcard>(
      isScrollControlled: true,
      context: context,
      builder: (context) =>
          FlashcardForm(flashcardService: widget.flashcardService),
    );

    if (flashcard == null) return;

    setState(() {
      flashcards.add(flashcard);
    });
  }

  void onEditPressed(Flashcard flashcard) async {
    Flashcard? updatedFlashcard = await showModalBottomSheet<Flashcard>(
      isScrollControlled: true,
      context: context,
      builder: (context) => FlashcardForm(
        flashcardService: widget.flashcardService,
        flashcard: flashcard,
      ),
    );

    if(updatedFlashcard == null) return;

    setState(() {
      int index = flashcards.indexOf(flashcard);
      if (index != -1) {
        flashcards[index] = updatedFlashcard;
      }
    });

  }

  void onDeletePressed(Flashcard flashcard){

    setState(() {
      flashcards.remove(flashcard);
    });
  }

  String? validateFlashcardSetName(String? val) {
    String flashcardSetName = val ?? '';

    if (flashcardSetName.trim().isEmpty) {
      return 'Flashcard set name is required';
    }

    return null;
  }

  void onCancel() {
    Navigator.pop(context);
  }

  void onSubmit() {
    if (_formKey.currentState!.validate()) {
      List<String> categoryIds = selectedCategory.map((ele) => ele.id).toList();

      if (widget.flashcardSet == null) {
        widget.flashcardService.createFlashcardSet(
          flashcardSetNameController.text,
          flashCards: flashcards,
          categoryIds: categoryIds,
        );
      } else {
        widget.flashcardService.updateBatchCategoryToSet(
          setId: widget.flashcardSet!.id,
          categoryIds: categoryIds,
        );
        widget.flashcardService.updateFlashcardsToSet(
          setId: widget.flashcardSet!.id,
          flashcards: flashcards,
        );
        widget.flashcardSet!.name = flashcardSetNameController.text;
      }

      Navigator.pop(context);
    }
  }

  @override
  void initState() {
    super.initState();

    flashcardSetNameController.text = widget.flashcardSet == null
        ? ''
        : widget.flashcardSet!.name;

    flashcards = widget.flashcardSet == null
        ? []
        : List.of(widget.flashcardSet!.flashcards);

    if (widget.flashcardSet != null) {
      Set<String> assignedCategoryIds = widget.flashcardService.setCategorys
          .where((ele) => ele.setId == widget.flashcardSet!.id)
          .map((ele) => ele.categoryId)
          .toSet();

      selectedCategory = widget.flashcardService.categories
          .where((category) => assignedCategoryIds.contains(category.id))
          .toSet();
    }
  }

  @override
  void dispose() {
    flashcardSetNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: appBarTitle),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              TextFormField(
                controller: flashcardSetNameController,
                validator: (value) => validateFlashcardSetName(value),
                decoration: InputDecoration(label: Text("Flashcard set name")),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeading(label: "Choose categories"),
                  flashcardSetCategorySectionContent,
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionHeading(label: "Flashcards"),
                      AppButton(
                        onPressed: () => onCreateFlashcardPress(),
                        label: "+ Add flashcard",
                        buttonType: ButtonType.primary,
                      ),
                    ],
                  ),
                  flashcardSectionContent,
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 10,
                children: [
                  AppButton(
                    onPressed: onCancel,
                    label: "Cancel",
                    buttonType: ButtonType.warning,
                  ),
                  AppButton(
                    onPressed: onSubmit,
                    label: "Save",
                    buttonType: ButtonType.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
