import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/flashcard_set_widgets.dart';
import 'package:think_flash/widget/shared/app_button.dart';

class FlashcardSetScreen extends StatefulWidget {
  final FlashcardService flashcardService;
  final VoidCallback onCreateCategory;
  final VoidCallback onCreateSet;
  final ValueChanged<FlashcardGroup> onSelectGroup;

  const FlashcardSetScreen({
    super.key,
    required this.flashcardService,
    required this.onCreateCategory,
    required this.onCreateSet,
    required this.onSelectGroup,
  });

  @override
  State<FlashcardSetScreen> createState() => _FlashcardSetScreenState();
}

class _FlashcardSetScreenState extends State<FlashcardSetScreen> {
  int? selectedCategoryId;

  List<FlashcardGroup> _groupsInCategory(int categoryId) {
    final List<FlashcardGroup> result = [];
    for (final link in widget.flashcardService.groupCategorys) {
      if (link.categoryId == categoryId) {
        for (final g in widget.flashcardService.flashcardGroups) {
          if (g.id == link.groupId) result.add(g);
        }
      }
    }
    return result;
  }

  String _categoryNameForGroup(int groupId) {
    for (final link in widget.flashcardService.groupCategorys) {
      if (link.groupId == groupId) {
        for (final cat in widget.flashcardService.categories) {
          if (cat.id == link.categoryId) return cat.name;
        }
      }
    }
    return 'Set';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    final allGroups = widget.flashcardService.flashcardGroups;
    final categories = widget.flashcardService.categories;

    final uncategorized = allGroups.where((g) {
      return !widget.flashcardService.groupCategorys
          .any((link) => link.groupId == g.id);
    }).toList();

    final List<FlashcardGroup> visibleGroups;
    if (selectedCategoryId == null) {
      visibleGroups = allGroups.where((g) => !uncategorized.contains(g)).toList();
    } else {
      visibleGroups = _groupsInCategory(selectedCategoryId!);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
      children: [
        Text('Your Flashcard\nSets.', style: AppText.display(34, height: 1.04)),
        const SizedBox(height: 8),
        Text(
          'Organize your decks by category or jump straight in.',
          style: AppText.body(14.5, color: subtextColor),
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(
              child: AppButton(
                label: '+ Category',
                type: ButtonType.secondary,
                fullWidth: true,
                onPressed: widget.onCreateCategory,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                label: '+ Create set',
                type: ButtonType.primary,
                fullWidth: true,
                onPressed: widget.onCreateSet,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        Text('Categories', style: AppText.display(20)),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              CategoryButton(
                label: 'All (${allGroups.length})',
                isSelected: selectedCategoryId == null,
                onTap: () => setState(() => selectedCategoryId = null),
              ),
              ...categories.map((cat) {
                final count = _groupsInCategory(cat.id).length;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: CategoryButton(
                    label: '${cat.name} ($count)',
                    isSelected: selectedCategoryId == cat.id,
                    onTap: () => setState(() => selectedCategoryId = cat.id),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 20),

        if (visibleGroups.isEmpty)
          Container(
            padding: const EdgeInsets.all(28),
            decoration: AppTheme.chunkyCard(isDark, radius: 22),
            alignment: Alignment.center,
            child: Text(
              'No sets in this category yet.',
              style: AppText.body(14, color: subtextColor),
            ),
          )
        else
          ...visibleGroups.asMap().entries.map((entry) {
            final group = entry.value;
            return FlashcardSetTile(
              group: group,
              badgeText: _categoryNameForGroup(group.id),
              colorIndex: entry.key,
              onTap: () => widget.onSelectGroup(group),
            );
          }),

        if (selectedCategoryId == null && uncategorized.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'Uncategorized (${uncategorized.length})',
            style: AppText.display(19),
          ),
          const SizedBox(height: 12),
          ...uncategorized.map((group) {
            return FlashcardSetTile(
              group: group,
              badgeText: 'Uncategorized',
              colorIndex: 1,
              onTap: () => widget.onSelectGroup(group),
            );
          }),
        ],
      ],
    );
  }
}
