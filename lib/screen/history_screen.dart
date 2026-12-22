import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';

class HistoryScreen extends StatelessWidget {
  final FlashcardService flashcardService;
  final void Function(FlashcardGroup group, EvalHistory history) onOpenDetail;

  const HistoryScreen({
    super.key,
    required this.flashcardService,
    required this.onOpenDetail,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    final List<Map<String, dynamic>> sessions = [];
    for (final group in flashcardService.flashcardGroups) {
      for (final history in group.evaluationHistories) {
        sessions.add({'group': group, 'history': history});
      }
    }
    sessions.sort((a, b) =>
        (b['history'] as EvalHistory).id.compareTo((a['history'] as EvalHistory).id));

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
      children: [
        Text(
          'Learning, one\nsession at a time.',
          style: AppText.display(34, height: 1.04),
        ),
        const SizedBox(height: 8),
        Text(
          "Look back at how far you've come.",
          style: AppText.body(14.5, color: subtextColor),
        ),
        const SizedBox(height: 24),
        if (sessions.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: AppTheme.chunkyCard(isDark, radius: 24),
            child: Column(
              children: [
                Text('No history yet', style: AppText.display(20)),
                const SizedBox(height: 6),
                Text(
                  'Complete a study session and your scores will show up here.',
                  textAlign: TextAlign.center,
                  style: AppText.body(13.5, color: subtextColor),
                ),
              ],
            ),
          )
        else
          ...sessions.map((item) {
            final group = item['group'] as FlashcardGroup;
            final history = item['history'] as EvalHistory;
            final score = history.averageScore.round();
            final isGood = score >= 70;

            return InkWell(
              onTap: () => onOpenDetail(group, history),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(18),
                decoration: AppTheme.chunkyCard(isDark, radius: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(group.name, style: AppText.display(20)),
                          const SizedBox(height: 4),
                          Text(
                            '${history.totalEvaluated} ${history.totalEvaluated == 1 ? 'card' : 'cards'} evaluated',
                            style: AppText.body(13, color: subtextColor),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: isGood ? AppColors.mintSoft : AppColors.yellow,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.ink, width: 1.5),
                      ),
                      child: Text(
                        '$score%',
                        style: AppText.display(16, color: AppColors.ink),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
