import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/screen/flashcard_learning_screen.dart';
import 'package:think_flash/service/evaluation_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';

class HistoryDetailScreen extends StatelessWidget {
  final EvaluationService evaluationService;
  final FlashcardGroup group;
  final EvalHistory history;

  const HistoryDetailScreen({
    super.key,
    required this.evaluationService,
    required this.group,
    required this.history,
  });

  Flashcard? _findCard(int flashcardId) {
    for (final c in group.flashcards) {
      if (c.id == flashcardId) return c;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor =
        isDark ? AppColors.darkSubtext : AppColors.inkMuted;
    final score = history.averageScore.round();

    return Scaffold(
      appBar: const AppTopBar(title: 'History Details'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 15),
              label: const Text('Back'),
            ),
          ),
          const SizedBox(height: 6),
          Text(group.name, style: AppText.display(32)),
          const SizedBox(height: 16),

          // ResultSection (Deep teal showcase card)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: AppTheme.chunkyCard(
              isDark,
              color: AppColors.teal,
              radius: 26,
              shadowOffset: 5,
            ),
            child: Column(
              children: [
                Text(
                  '$score%',
                  style: AppText.display(48, color: AppColors.yellow),
                ),
                const SizedBox(height: 4),
                Text(
                  score >= 80
                      ? 'Awesome work! You really know this deck.'
                      : 'Every practice is progress. Keep going!',
                  textAlign: TextAlign.center,
                  style: AppText.body(
                    14,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    _StatPill(
                      label: 'Cards',
                      value: '${history.totalEvaluated}',
                      bg: AppColors.warmWhite,
                      fg: AppColors.ink,
                    ),
                    const SizedBox(width: 10),
                    _StatPill(
                      label: 'Correct',
                      value: '${history.correctCount}',
                      bg: AppColors.mintSoft,
                      fg: const Color(0xFF047857),
                    ),
                    const SizedBox(width: 10),
                    _StatPill(
                      label: 'Incorrect',
                      value: '${history.incorrectCount}',
                      bg: AppColors.coralSoft,
                      fg: const Color(0xFFB91C1C),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                AppButton(
                  label: 'Study again',
                  icon: Icons.replay_rounded,
                  type: ButtonType.primary,
                  fullWidth: true,
                  onPressed: group.flashcards.isEmpty
                      ? null
                      : () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FlashcardLearningScreen(
                                evaluationService: evaluationService,
                                group: group,
                              ),
                            ),
                          );
                        },
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),

          // FlashcardResultSection
          Text('Card Breakdown', style: AppText.display(22)),
          const SizedBox(height: 12),
          ...history.cardEvaluations.map((eval) {
            final card = _findCard(eval.flashcardId);
            final isCorrect = eval.isCorrect;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration:
                  AppTheme.chunkyCard(isDark, radius: 20, shadowOffset: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isCorrect
                          ? AppColors.mintSoft
                          : AppColors.coralSoft,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.ink, width: 1.5),
                    ),
                    child: Icon(
                      isCorrect ? Icons.check_rounded : Icons.close_rounded,
                      size: 18,
                      color: isCorrect
                          ? const Color(0xFF047857)
                          : const Color(0xFFB91C1C),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card?.question ?? 'Card #${eval.flashcardId}',
                          style: AppText.display(17, weight: FontWeight.w700),
                        ),
                        if (card != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            card.answer,
                            style: AppText.body(13.5, color: subtextColor),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Text(
                          isCorrect ? 'Correct' : 'Keep practicing',
                          style: AppText.display(
                            13,
                            color: isCorrect
                                ? const Color(0xFF047857)
                                : const Color(0xFFB91C1C),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final Color bg;
  final Color fg;

  const _StatPill({
    required this.label,
    required this.value,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.ink, width: 1.8),
        ),
        child: Column(
          children: [
            Text(value, style: AppText.display(24, color: fg)),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppText.body(12, color: fg, weight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
