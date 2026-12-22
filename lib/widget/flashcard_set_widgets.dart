import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/theme/app_theme.dart';

class CategoryButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.ink;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.teal
              : (isDark ? AppColors.darkCard : AppColors.warmWhite),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 1.2),
        ),
        child: Text(
          label,
          style: AppText.display(
            13.5,
            weight: FontWeight.w700,
            color: isSelected
                ? Colors.white
                : (isDark ? AppColors.darkText : AppColors.ink),
          ),
        ),
      ),
    );
  }
}

class FlashcardSetTile extends StatelessWidget {
  final FlashcardGroup group;
  final String badgeText;
  final int colorIndex;
  final VoidCallback onTap;

  const FlashcardSetTile({
    super.key,
    required this.group,
    required this.badgeText,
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
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: AppTheme.chunkyCard(isDark, radius: 20, shadowOffset: 4),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.tagBg(colorIndex, isDark),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: borderColor, width: 1.5),
                        ),
                        child: Text(
                          badgeText,
                          style: AppText.display(
                            11.5,
                            color: AppTheme.tagText(colorIndex, isDark),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${group.totalFlashcard} ${group.totalFlashcard == 1 ? 'card' : 'cards'}',
                        style: AppText.body(
                          13,
                          color: subtextColor,
                          weight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    group.name,
                    style: AppText.display(21),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.yellow,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.ink, width: 1.6),
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
