import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/theme/app_theme.dart';

class FlashcardTile extends StatelessWidget {
  final Flashcard flashcard;
  final int? indexNumber;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const FlashcardTile({
    super.key,
    required this.flashcard,
    this.indexNumber,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.ink, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (indexNumber != null)
            Text(
              'Card #$indexNumber',
              style: AppText.display(12, color: AppColors.teal),
            ),
          const SizedBox(height: 4),
          Text(
            flashcard.question,
            style: AppText.display(17, weight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            flashcard.answer,
            style: AppText.body(13.5, color: AppColors.inkMuted),
          ),
          if (onEdit != null || onDelete != null) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onEdit != null)
                  TextButton(onPressed: onEdit, child: const Text('Edit')),
                if (onDelete != null)
                  TextButton(
                    onPressed: onDelete,
                    style: TextButton.styleFrom(foregroundColor: AppColors.coral),
                    child: const Text('Delete'),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
