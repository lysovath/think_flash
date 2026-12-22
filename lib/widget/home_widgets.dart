import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/theme/app_theme.dart';

class InfoTile extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color accentColor;

  const InfoTile({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.chunkyCard(
        isDark,
        color: accentColor,
        radius: 22,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppText.body(
                    13,
                    color: Colors.white.withValues(alpha: 0.9),
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 15, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: AppText.display(56, color: Colors.white, height: 1.0),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppText.body(
              12,
              color: Colors.white.withValues(alpha: 0.85),
              weight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class FlashcardSetCard extends StatelessWidget {
  final FlashcardGroup group;
  final String categoryLabel;
  final int colorIndex;
  final VoidCallback onTap;

  const FlashcardSetCard({
    super.key,
    required this.group,
    required this.categoryLabel,
    required this.colorIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.ink;
    final subtextColor =
        isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: AppTheme.chunkyCard(isDark, radius: 22, shadowOffset: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.tagBg(colorIndex, isDark),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                border: Border(
                  bottom: BorderSide(color: borderColor, width: 2),
                ),
              ),
              child: Text(
                categoryLabel.toUpperCase(),
                style: AppText.display(
                  12,
                  color: AppTheme.tagText(colorIndex, isDark),
                  weight: FontWeight.w800,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    group.name,
                    style: AppText.display(21),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    group.flashcards.isNotEmpty
                        ? group.flashcards.first.question
                        : 'No flashcards yet — tap to add some!',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(13.5, color: subtextColor),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkBg : AppColors.cream,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: borderColor, width: 1.5),
                        ),
                        child: Text(
                          '${group.totalFlashcard} ${group.totalFlashcard == 1 ? 'card' : 'cards'}',
                          style: AppText.body(
                            12.5,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.yellow,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.ink, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          size: 16,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActionSection extends StatelessWidget {
  final VoidCallback onCreateSet;
  final VoidCallback onImport;

  const ActionSection({
    super.key,
    required this.onCreateSet,
    required this.onImport,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.ink;

    return Container(
      decoration: AppTheme.chunkyCard(isDark, radius: 22, shadowOffset: 4),
      child: Column(
        children: [
          ListTile(
            onTap: onCreateSet,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: AppColors.teal,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              child: const Icon(Icons.add_rounded, color: Colors.white),
            ),
            title: Text(
              'Create a set',
              style: AppText.display(17, weight: FontWeight.w700),
            ),
            subtitle: const Text('Build a fresh flashcard deck'),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
          Divider(height: 1, thickness: 1.5, color: borderColor),
          ListTile(
            onTap: onImport,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: AppColors.tangerine,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              child: const Icon(Icons.download_rounded, color: Colors.white),
            ),
            title: Text(
              'Import flashcards',
              style: AppText.display(17, weight: FontWeight.w700),
            ),
            subtitle: const Text('Load a shared JSON deck'),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
        ],
      ),
    );
  }
}

class RecentActivitySection extends StatelessWidget {
  final String? groupName;
  final int? scorePercent;
  final int? cardCount;
  final VoidCallback onTap;

  const RecentActivitySection({
    super.key,
    required this.groupName,
    required this.scorePercent,
    required this.cardCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor =
        isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: AppTheme.chunkyCard(isDark, radius: 22, shadowOffset: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity',
                  style: AppText.display(19),
                ),
                const Icon(Icons.arrow_forward_rounded, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            if (groupName == null)
              Text(
                'No study sessions yet. Pick a deck and start learning!',
                style: AppText.body(13.5, color: subtextColor),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          groupName!,
                          style: AppText.display(17, weight: FontWeight.w700),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '$cardCount cards evaluated',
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
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.ink, width: 1.8),
                    ),
                    child: Text(
                      '$scorePercent%',
                      style: AppText.display(16, color: AppColors.ink),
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
