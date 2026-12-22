import 'package:flutter/material.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';

class CreateCategoryScreen extends StatefulWidget {
  final FlashcardService flashcardService;

  const CreateCategoryScreen({
    super.key,
    required this.flashcardService,
  });

  @override
  State<CreateCategoryScreen> createState() => _CreateCategoryScreenState();
}

class _CreateCategoryScreenState extends State<CreateCategoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final categoryController = TextEditingController();

  @override
  void dispose() {
    categoryController.dispose();
    super.dispose();
  }

  String? validateCategory(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Category name cannot be empty';
    }
    return null;
  }

  void onSavePressed() {
    if (_formKey.currentState!.validate()) {
      widget.flashcardService.createCategory(categoryController.text.trim());
      Navigator.pop(context, true);
    }
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    return Scaffold(
      appBar: const AppTopBar(title: 'Create Category'),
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
          Text('New Category', style: AppText.display(28)),
          const SizedBox(height: 6),
          Text(
            'Group related flashcard sets together for faster studying.',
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
                    'Category name',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: categoryController,
                    validator: validateCategory,
                    decoration: const InputDecoration(
                      hintText: 'e.g. Science, History, Mobile Dev...',
                    ),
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
                          label: 'Save category',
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
