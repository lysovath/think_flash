import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';

class AddFlashCardScreen extends StatefulWidget {
  final FlashcardService flashcardService;
  final FlashcardGroup group;

  const AddFlashCardScreen({
    super.key,
    required this.flashcardService,
    required this.group,
  });

  @override
  State<AddFlashCardScreen> createState() => _AddFlashCardScreenState();
}

class _AddFlashCardScreenState extends State<AddFlashCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final questionController = TextEditingController();
  final answerController = TextEditingController();

  @override
  void dispose() {
    questionController.dispose();
    answerController.dispose();
    super.dispose();
  }

  String? validateNotEmpty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  void onSavePressed() {
    if (_formKey.currentState!.validate()) {
      widget.flashcardService.addFlashcardToGroup(
        widget.group.id,
        question: questionController.text.trim(),
        answer: answerController.text.trim(),
      );
      Navigator.pop(context, true);
    }
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: const AppTopBar(title: 'Add Flashcard'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onCancelPressed,
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 15),
              label: const Text('Back'),
            ),
          ),
          const SizedBox(height: 8),
          Text('Add card to ${widget.group.name}', style: AppText.display(26)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.chunkyCard(isDark, radius: 22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Question',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: questionController,
                    maxLines: 3,
                    validator: validateNotEmpty,
                    decoration: const InputDecoration(
                      hintText: 'Enter the question...',
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Answer',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: answerController,
                    maxLines: 5,
                    validator: validateNotEmpty,
                    decoration: const InputDecoration(
                      hintText: 'Enter the answer...',
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Cancel',
                          type: ButtonType.outline,
                          fullWidth: true,
                          onPressed: onCancelPressed,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          label: 'Add',
                          type: ButtonType.primary,
                          fullWidth: true,
                          onPressed: onSavePressed,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EditFlashCardScreen extends StatefulWidget {
  final Flashcard flashcard;

  const EditFlashCardScreen({
    super.key,
    required this.flashcard,
  });

  @override
  State<EditFlashCardScreen> createState() => _EditFlashCardScreenState();
}

class _EditFlashCardScreenState extends State<EditFlashCardScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController questionController;
  late final TextEditingController answerController;

  @override
  void initState() {
    super.initState();
    questionController = TextEditingController(text: widget.flashcard.question);
    answerController = TextEditingController(text: widget.flashcard.answer);
  }

  @override
  void dispose() {
    questionController.dispose();
    answerController.dispose();
    super.dispose();
  }

  String? validateNotEmpty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  void onSavePressed() {
    if (_formKey.currentState!.validate()) {
      widget.flashcard.question = questionController.text.trim();
      widget.flashcard.answer = answerController.text.trim();
      Navigator.pop(context, true);
    }
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: const AppTopBar(title: 'Edit Flashcard'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onCancelPressed,
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 15),
              label: const Text('Back'),
            ),
          ),
          const SizedBox(height: 8),
          Text('Edit Flashcard', style: AppText.display(26)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.chunkyCard(isDark, radius: 22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Question',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: questionController,
                    maxLines: 3,
                    validator: validateNotEmpty,
                    decoration: const InputDecoration(
                      hintText: 'Enter the question...',
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Answer',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: answerController,
                    maxLines: 5,
                    validator: validateNotEmpty,
                    decoration: const InputDecoration(
                      hintText: 'Enter the answer...',
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Cancel',
                          type: ButtonType.outline,
                          fullWidth: true,
                          onPressed: onCancelPressed,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          label: 'Save update',
                          type: ButtonType.primary,
                          fullWidth: true,
                          onPressed: onSavePressed,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
