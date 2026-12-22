import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/screen/history_detail_screen.dart';
import 'package:think_flash/service/evaluation_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';

class FlashcardLearningScreen extends StatefulWidget {
  final EvaluationService evaluationService;
  final FlashcardGroup group;

  const FlashcardLearningScreen({
    super.key,
    required this.evaluationService,
    required this.group,
  });

  @override
  State<FlashcardLearningScreen> createState() =>
      _FlashcardLearningScreenState();
}

class _FlashcardLearningScreenState extends State<FlashcardLearningScreen> {
  int currentIndex = 0;
  bool showAnswer = false;
  final Map<int, bool> resultsByIndex = {};

  void evaluateCurrent(bool isCorrect) {
    setState(() {
      resultsByIndex[currentIndex] = isCorrect;
    });

    final total = widget.group.flashcards.length;
    if (currentIndex < total - 1) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    } else {
      finishSession();
    }
  }

  void finishSession() {
    final history = widget.evaluationService.startEvaluation(widget.group);

    for (int i = 0; i < widget.group.flashcards.length; i++) {
      final card = widget.group.flashcards[i];
      if (resultsByIndex.containsKey(i)) {
        widget.evaluationService.evaluateCard(
          history: history,
          flashcardId: card.id,
          isCorrect: resultsByIndex[i]!,
        );
      }
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HistoryDetailScreen(
          evaluationService: widget.evaluationService,
          group: widget.group,
          history: history,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.ink;
    final subtextColor =
        isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    final cards = widget.group.flashcards;
    final currentCard = cards[currentIndex];
    final progress = (currentIndex + 1) / cards.length;
    final percent = (progress * 100).round();

    return Scaffold(
      appBar: const AppTopBar(title: 'Study'),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 15),
                  label: const Text('Back'),
                ),
                if (resultsByIndex.isNotEmpty)
                  TextButton(
                    onPressed: finishSession,
                    child: Text(
                      'Finish',
                      style: AppText.display(
                        15,
                        color: isDark ? AppColors.yellow : AppColors.teal,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(widget.group.name, style: AppText.display(28)),
            const SizedBox(height: 14),

            // FlashcardSetProgress
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Card ${currentIndex + 1} of ${cards.length}',
                  style: AppText.body(14, weight: FontWeight.w700),
                ),
                Text(
                  '$percent%',
                  style: AppText.display(
                    16,
                    color: isDark ? AppColors.yellow : AppColors.teal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              height: 12,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.warmWhite,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: borderColor, width: 1.8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.transparent,
                  valueColor: const AlwaysStoppedAnimation(AppColors.tangerine),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Interactive chunky Flashcard
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => showAnswer = !showAnswer),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: AppTheme.chunkyCard(
                    isDark,
                    color: showAnswer
                        ? AppColors.teal
                        : (isDark ? AppColors.darkCard : AppColors.warmWhite),
                    radius: 28,
                    shadowOffset: 6,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: showAnswer
                              ? AppColors.yellow
                              : (isDark
                                  ? AppColors.darkBg
                                  : AppColors.cream),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: borderColor, width: 1.6),
                        ),
                        child: Text(
                          showAnswer ? 'ANSWER' : 'QUESTION',
                          style: AppText.display(
                            12,
                            color: showAnswer
                                ? AppColors.ink
                                : (isDark
                                    ? AppColors.darkText
                                    : AppColors.ink),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: SingleChildScrollView(
                            child: Text(
                              showAnswer
                                  ? currentCard.answer
                                  : currentCard.question,
                              textAlign: TextAlign.center,
                              style: AppText.display(
                                showAnswer ? 22 : 28,
                                color: showAnswer
                                    ? Colors.white
                                    : (isDark
                                        ? AppColors.darkText
                                        : AppColors.ink),
                                height: 1.25,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        showAnswer
                            ? 'Tap card to flip back'
                            : 'Tap card to reveal answer',
                        style: AppText.body(
                          13,
                          color: showAnswer
                              ? Colors.white.withValues(alpha: 0.8)
                              : subtextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            if (showAnswer) ...[
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Wrong',
                      icon: Icons.close_rounded,
                      type: ButtonType.danger,
                      fullWidth: true,
                      onPressed: () => evaluateCurrent(false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      label: 'Got it right',
                      icon: Icons.check_rounded,
                      type: ButtonType.success,
                      fullWidth: true,
                      onPressed: () => evaluateCurrent(true),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],

            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Previous',
                    type: ButtonType.outline,
                    fullWidth: true,
                    onPressed: currentIndex > 0
                        ? () => setState(() {
                              currentIndex--;
                              showAnswer = false;
                            })
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    label: currentIndex < cards.length - 1 ? 'Next' : 'Finish',
                    type: ButtonType.secondary,
                    fullWidth: true,
                    onPressed: () {
                      if (currentIndex < cards.length - 1) {
                        setState(() {
                          currentIndex++;
                          showAnswer = false;
                        });
                      } else {
                        finishSession();
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
