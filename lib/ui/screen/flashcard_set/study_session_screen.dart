import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_set.dart';
import 'package:think_flash/service/think_flash_service.dart';
import 'package:think_flash/ui/widgets/common/app_bar.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';

class StudySessionScreen extends StatefulWidget {
  const StudySessionScreen({
    super.key,
    required this.flashcardSet,
    required this.flashcardService,
  });

  final FlashcardSet flashcardSet;
  final ThinkFlashService flashcardService;

  @override
  State<StudySessionScreen> createState() => _StudySessionScreenState();
}

class _StudySessionScreenState extends State<StudySessionScreen> {
  EvalHistory? history;
  int currentIndex = 0;
  bool showAnswer = false;

  List<Flashcard> get flashcards => widget.flashcardSet.flashcards;

  Flashcard get currentCard => flashcards[currentIndex];
  double get progress => (currentIndex + 1) / flashcards.length;

  bool get isFirstCard => currentIndex == 0;
  bool get isLastCard => currentIndex == flashcards.length - 1;

  String get progressLabel => "Card ${currentIndex + 1} of ${flashcards.length}";
  String get cardSideLabel => showAnswer ? "Answer" : "Question";

  String get cardText => showAnswer ? currentCard.answer : currentCard.question;
  String get cardHint =>
      showAnswer ? "Tap to show question" : "Tap to reveal answer";


  ButtonType get prevButtonType =>
      isFirstCard ? ButtonType.disabled : ButtonType.secondary;
  String get nextButtonLabel => isLastCard ? "Finish" : "Next";

  void onToggleCard() {
    setState(() {
      showAnswer = !showAnswer;
    });
  }

  void onShowAnswer() {
    setState(() {
      showAnswer = true;
    });
  }

  void onBack() {
    Navigator.pop(context);
  }

  void onAnswer(bool isCorrect) {
    widget.flashcardService.evaluateCard(
      history: history!,
      flashcardId: currentCard.id,
      isCorrect: isCorrect,
    );

    if (!isLastCard) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    } else {
      onBack();
    }
  }

  void onPrev() {
    if (!isFirstCard) {
      setState(() {
        currentIndex--;
        showAnswer = false;
      });
    }
  }

  void onNext() {
    if (!isLastCard) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    } else {
      onBack();
    }
  }

  @override
  void initState() {
    super.initState();
    if (flashcards.isNotEmpty) {
      history = widget.flashcardService.startEvaluation(widget.flashcardSet);
    }
  }

  Widget get emptyContent => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        const Text("There's no flashcard yet!"),
        AppButton(
          onPressed: onBack,
          label: "Back",
          buttonType: ButtonType.secondary,
        ),
      ],
    ),
  );

  Widget get actionButtons => showAnswer
      ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            AppButton(
              onPressed: () => onAnswer(false),
              label: "Incorrect",
              buttonType: ButtonType.warning,
            ),
            AppButton(
              onPressed: () => onAnswer(true),
              label: "Correct",
              buttonType: ButtonType.success,
            ),
          ],
        )
      : AppButton(
          onPressed: onShowAnswer,
          label: "Show answer",
          buttonType: ButtonType.primary,
        );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.flashcardSet.name),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: flashcards.isEmpty
            ? emptyContent
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 20,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text(progressLabel),
                      LinearProgressIndicator(value: progress),
                    ],
                  ),
                  Expanded(
                    child: Card(
                      child: InkWell(
                        onTap: onToggleCard,
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 16,
                            children: [
                              SectionHeading(label: cardSideLabel),
                              Text(
                                cardText,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 20),
                              ),
                              Text(cardHint),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  actionButtons,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppButton(
                        onPressed: onPrev,
                        label: "Prev",
                        buttonType: prevButtonType,
                      ),
                      AppButton(
                        onPressed: onNext,
                        label: nextButtonLabel,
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
