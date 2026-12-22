import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';

class CreateFlashcardSetScreen extends StatefulWidget {
  final FlashcardService flashcardService;

  const CreateFlashcardSetScreen({
    super.key,
    required this.flashcardService,
  });

  @override
  State<CreateFlashcardSetScreen> createState() =>
      _CreateFlashcardSetScreenState();
}

class _CreateFlashcardSetScreenState extends State<CreateFlashcardSetScreen> {
  final _formKey = GlobalKey<FormState>();
  final setNameController = TextEditingController();
  final List<int> selectedCategoryIds = [];

  @override
  void dispose() {
    setNameController.dispose();
    super.dispose();
  }

  String? validateSetName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a set name';
    }
    return null;
  }

  void onSavePressed() {
    if (_formKey.currentState!.validate()) {
      final name = setNameController.text.trim();
      widget.flashcardService.createFlashcardGroup(name);
      final createdGroup = widget.flashcardService.flashcardGroups.last;

      for (final catId in selectedCategoryIds) {
        widget.flashcardService.assignedCategoryToGroup(
          groupId: createdGroup.id,
          categoryId: catId,
        );
      }

      Navigator.pop<FlashcardGroup>(context, createdGroup);
    }
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.inkMuted;
    final categories = widget.flashcardService.categories;

    return Scaffold(
      appBar: const AppTopBar(title: 'Create Flashcard Set'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onCancelPressed,
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 15),
              label: const Text('Back'),
            ),
          ),
          const SizedBox(height: 8),
          Text('New Flashcard Set', style: AppText.display(28)),
          const SizedBox(height: 6),
          Text(
            'Give your deck a clear name and optionally pick categories.',
            style: AppText.body(14, color: subtextColor),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.chunkyCard(isDark, radius: 22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Set name',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: setNameController,
                    validator: validateSetName,
                    decoration: const InputDecoration(
                      hintText: 'e.g. Flutter Widgets, World Capitals...',
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Category',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  if (categories.isEmpty)
                    Text(
                      'No categories yet.',
                      style: AppText.body(13, color: subtextColor),
                    )
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: categories.map((cat) {
                        final isSelected = selectedCategoryIds.contains(cat.id);
                        return FilterChip(
                          label: Text(cat.name),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedCategoryIds.add(cat.id);
                              } else {
                                selectedCategoryIds.remove(cat.id);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Cancel',
                          type: ButtonType.outline,
                          fullWidth: true,
                          onPressed: onCancelPressed,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          label: 'Save set',
                          type: ButtonType.primary,
                          fullWidth: true,
                          onPressed: onSavePressed,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
