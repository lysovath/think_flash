import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/home_widgets.dart';
import 'package:think_flash/widget/shared/app_button.dart';

class HomeScreen extends StatelessWidget {
  final FlashcardService flashcardService;
  final VoidCallback onOpenCreateSet;
  final VoidCallback onOpenImport;
  final VoidCallback onViewAllSets;
  final VoidCallback onOpenHistory;
  final ValueChanged<FlashcardGroup> onOpenGroupDetail;
  final ValueChanged<FlashcardGroup> onStartQuickStudy;

  const HomeScreen({
    super.key,
    required this.flashcardService,
    required this.onOpenCreateSet,
    required this.onOpenImport,
    required this.onViewAllSets,
    required this.onOpenHistory,
    required this.onOpenGroupDetail,
    required this.onStartQuickStudy,
  });

  String _categoryNameForGroup(int groupId) {
    for (final link in flashcardService.groupCategorys) {
      if (link.groupId == groupId) {
        for (final cat in flashcardService.categories) {
          if (cat.id == link.categoryId) return cat.name;
        }
      }
    }
    return 'Uncategorized';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    final groups = flashcardService.flashcardGroups;
    int totalFlashcards = 0;
    int totalSessions = 0;
    int totalCorrect = 0;
    int totalAnswered = 0;
    FlashcardGroup? latestGroup;
    EvalHistory? latestHistory;

    for (final group in groups) {
      totalFlashcards += group.totalFlashcard;
      for (final history in group.evaluationHistories) {
        totalSessions++;
        totalCorrect += history.correctCount;
        totalAnswered += history.totalEvaluated;
        if (latestHistory == null || history.id > latestHistory.id) {
          latestHistory = history;
          latestGroup = group;
        }
      }
    }

    final accuracy =
        totalAnswered == 0 ? 0 : ((totalCorrect / totalAnswered) * 100).round();

    final topGroups = List<FlashcardGroup>.from(groups)
      ..sort((a, b) => b.totalFlashcard.compareTo(a.totalFlashcard));
    final featuredGroups = topGroups.take(3).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fire up your\nstudy flow.',
              style: AppText.display(36, height: 1.02),
            ),
            const SizedBox(height: 8),
            Text(
              'Quick active recall sessions built to stick.',
              style: AppText.body(14.5, color: subtextColor),
            ),
          ],
        ),
        const SizedBox(height: 20),

        Align(
          alignment: Alignment.centerLeft,
          child: AppButton(
            label: '+ Make a new deck',
            type: ButtonType.primary,
            onPressed: onOpenCreateSet,
          ),
        ),
        const SizedBox(height: 26),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1.08,
          children: [
            InfoTile(
              title: 'My groups',
              value: '${groups.length}',
              subtitle: 'Organized your way',
              icon: Icons.folder_rounded,
              accentColor: AppColors.teal,
            ),
            InfoTile(
              title: 'Total flashcards',
              value: '$totalFlashcards',
              subtitle: 'Ready for a review',
              icon: Icons.style_rounded,
              accentColor: AppColors.tangerine,
            ),
            InfoTile(
              title: 'Study sessions',
              value: '$totalSessions',
              subtitle: 'Practice on record',
              icon: Icons.local_fire_department_rounded,
              accentColor: AppColors.lavender,
            ),
            InfoTile(
              title: 'Overall accuracy',
              value: '$accuracy%',
              subtitle: '$totalCorrect of $totalAnswered correct',
              icon: Icons.check_circle_rounded,
              accentColor: AppColors.mint,
            ),
          ],
        ),
        const SizedBox(height: 24),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: AppTheme.chunkyCard(
            isDark,
            color: AppColors.teal,
            borderColor: isDark ? AppColors.darkBorder : AppColors.ink,
            radius: 26,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.ink, width: 1.5),
                ),
                child: Text(
                  'DAILY BRAIN SNACK',
                  style: AppText.display(
                    11,
                    color: AppColors.ink,
                    weight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Feed your\ncuriosity.',
                style: AppText.display(28, color: Colors.white, height: 1.04),
              ),
              const SizedBox(height: 8),
              Text(
                '5 minutes of flashcards beats an hour of rereading.',
                style: AppText.body(
                  13.5,
                  color: Colors.white.withValues(alpha: 0.88),
                ),
              ),
              const SizedBox(height: 18),
              AppButton(
                label: "Let's play it smart →",
                type: ButtonType.primary,
                onPressed: topGroups.isNotEmpty
                    ? () => onStartQuickStudy(topGroups.first)
                    : onOpenCreateSet,
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Your decks (${groups.length})', style: AppText.display(22)),
            TextButton(
              onPressed: onViewAllSets,
              child: Text(
                'View all →',
                style: AppText.display(
                  14,
                  color: isDark ? AppColors.yellow : AppColors.teal,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (featuredGroups.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'No flashcard sets yet. Create your first deck!',
              style: AppText.body(14, color: subtextColor),
            ),
          )
        else
          ...featuredGroups.asMap().entries.map((entry) {
            final group = entry.value;
            return FlashcardSetCard(
              group: group,
              categoryLabel: _categoryNameForGroup(group.id),
              colorIndex: entry.key,
              onTap: () => onOpenGroupDetail(group),
            );
          }),
        const SizedBox(height: 16),

        ActionSection(
          onCreateSet: onOpenCreateSet,
          onImport: onOpenImport,
        ),
        const SizedBox(height: 16),

        RecentActivitySection(
          groupName: latestGroup?.name,
          scorePercent: latestHistory?.averageScore.round(),
          cardCount: latestHistory?.totalEvaluated,
          onTap: onOpenHistory,
        ),
        const SizedBox(height: 28),

        Center(
          child: Text(
            'ThinkFlash • Learn smarter every day',
            style: AppText.body(12.5, color: subtextColor),
          ),
        ),
      ],
    );
  }
}
