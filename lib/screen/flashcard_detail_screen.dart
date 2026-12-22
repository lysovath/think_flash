import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/screen/add_edit_flashcard_screen.dart';
import 'package:think_flash/screen/export_flashcard_screen.dart';
import 'package:think_flash/screen/flashcard_learning_screen.dart';
import 'package:think_flash/service/evaluation_service.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';
import 'package:think_flash/widget/shared/flashcard_tile.dart';

class FlashcardDetailScreen extends StatefulWidget {
  final FlashcardService flashcardService;
  final EvaluationService evaluationService;
  final FlashcardGroup group;

  const FlashcardDetailScreen({
    super.key,
    required this.flashcardService,
    required this.evaluationService,
    required this.group,
  });

  @override
  State<FlashcardDetailScreen> createState() => _FlashcardDetailScreenState();
}

class _FlashcardDetailScreenState extends State<FlashcardDetailScreen> {
  Future<void> handleDeleteCard(Flashcard card) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete flashcard?'),
        content: Text('Remove "${card.question}" from this set?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.coral),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      widget.flashcardService.removeFlashcardFromGroup(
        widget.group.id,
        card.id,
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.ink;
    final subtextColor =
        isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    final cards = widget.group.flashcards;
    final categories = widget.flashcardService.categories.where((cat) {
      return widget.flashcardService.groupCategorys.any(
        (link) => link.groupId == widget.group.id && link.categoryId == cat.id,
      );
    }).toList();

    return Scaffold(
      appBar: const AppTopBar(title: 'Set Detail'),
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
          if (categories.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              children: categories.asMap().entries.map((e) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.tagBg(e.key, isDark),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  child: Text(
                    e.value.name.toUpperCase(),
                    style: AppText.display(
                      11,
                      color: AppTheme.tagText(e.key, isDark),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
          ],
          Text(
            widget.group.name,
            style: AppText.display(34, height: 1.04),
          ),
          const SizedBox(height: 18),

          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.chunkyCard(
              isDark,
              color: AppColors.teal,
              radius: 24,
              shadowOffset: 5,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${cards.length} ${cards.length == 1 ? 'card' : 'cards'} ready',
                      style: AppText.display(22, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cards.isEmpty
                          ? 'Add a card below to begin.'
                          : 'Test your recall and beat your score.',
                      style: AppText.body(
                        13.5,
                        color: Colors.white.withValues(alpha: 0.86),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppButton(
                  label: 'Start learning →',
                  type: ButtonType.primary,
                  fullWidth: true,
                  onPressed: cards.isEmpty
                      ? null
                      : () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FlashcardLearningScreen(
                                evaluationService: widget.evaluationService,
                                group: widget.group,
                              ),
                            ),
                          );
                          setState(() {});
                        },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Export & Add card 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Cards', style: AppText.display(22)),
              Row(
                children: [
                  AppButton(
                    label: 'Export',
                    type: ButtonType.outline,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ExportFlashcardScreen(
                            group: widget.group,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  AppButton(
                    label: '+ Add card',
                    type: ButtonType.secondary,
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddFlashCardScreen(
                            flashcardService: widget.flashcardService,
                            group: widget.group,
                          ),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // FlashcardSection
          if (cards.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
              decoration: AppTheme.chunkyCard(isDark, radius: 22),
              child: Column(
                children: [
                  Text('This set is empty', style: AppText.display(19)),
                  const SizedBox(height: 6),
                  Text(
                    'Tap "+ Add card" above to create your first question & answer.',
                    textAlign: TextAlign.center,
                    style: AppText.body(13.5, color: subtextColor),
                  ),
                ],
              ),
            )
          else
            ...cards.asMap().entries.map((entry) {
              final index = entry.key;
              final card = entry.value;
              return FlashcardTile(
                flashcard: card,
                indexNumber: index + 1,
                onEdit: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditFlashCardScreen(
                        flashcard: card,
                      ),
                    ),
                  );
                  setState(() {});
                },
                onDelete: () => handleDeleteCard(card),
              );
            }),
        ],
      ),
    );
  }
}
