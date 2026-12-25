import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';

class FlashcardForm extends StatefulWidget {
  const FlashcardForm({
    super.key,
    required this.flashcardService,
    this.flashcard,
  });

  final ThinkFlashService flashcardService;
  final Flashcard? flashcard;

  @override
  State<FlashcardForm> createState() => _FlashcardFormState();
}

class _FlashcardFormState extends State<FlashcardForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController questionController = TextEditingController();
  final TextEditingController answerController = TextEditingController();

  String get title => widget.flashcard == null ? "Create Flashcard" : "Update Flashcard";

  void onCancel() {
    Navigator.pop(context);
  }

  String? validateQuestion(String? val) {
    String question = val ?? '';

    if (question.trim().isEmpty) return 'Question is required.';

    return null;
  }

  String? validateAnswer(String? val) {
    String answer = val ?? '';

    if (answer.trim().isEmpty) return 'Answer is required.';

    return null;
  }

  void onSubmit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop<Flashcard>(
        context,
        Flashcard(
          question: questionController.text,
          answer: answerController.text,
        ),
      );
    }
  }

  @override
  void initState() {
    if (widget.flashcard == null) return;

    questionController.text = widget.flashcard!.question;
    answerController.text = widget.flashcard!.answer;

    super.initState();
  }

  @override
  void dispose() {
    questionController.dispose();
    answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            SectionHeading(label: title),

            TextFormField(
              controller: questionController,
              validator: (value) => validateQuestion(value),
              decoration: InputDecoration(label: Text("Question")),
            ),

            TextFormField(
              controller: answerController,
              validator: (value) => validateAnswer(value),
              decoration: InputDecoration(label: Text("Answer")),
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
    );
  }
}
