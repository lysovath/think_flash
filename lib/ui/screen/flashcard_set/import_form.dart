import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';

class ImportForm extends StatefulWidget {
  const ImportForm({super.key, required this.flashcardService});

  final ThinkFlashService flashcardService;

  @override
  State<ImportForm> createState() => _ImportFormState();
}

class _ImportFormState extends State<ImportForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController importController = TextEditingController();

  List<FlashcardSet> flashcardSet = [];

  String? validateImportText(String? value) {
    final String text = (value ?? '').trim();
    if (text.isEmpty) {
      return 'Please paste your exported sets.';
    }

    try {
      flashcardSet = widget.flashcardService.importFlashcardSet(text);
    } catch (e) {
      flashcardSet = [];
      return e.toString().replaceFirst('Exception: ', '');
    }

    return null;
  }

  void onCancel() {
    Navigator.pop(context);
  }

  void onImport() {
    if (_formKey.currentState!.validate()) {
      for (final FlashcardSet flashcardSet in flashcardSet) {
        widget.flashcardService.createFlashcardSet(
          flashcardSet.name,
          flashCards: flashcardSet.flashcards,
        );
      }
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    importController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          const SectionHeading(label: "Import sets"),
          Form(
            key: _formKey,
            child: Column(
              spacing: 20,
              children: [
                TextFormField(
                  controller: importController,
                  validator: validateImportText,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    label: Text("Copy your exported sets here"),
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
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
                      onPressed: onImport,
                      label: "Import",
                      buttonType: ButtonType.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
