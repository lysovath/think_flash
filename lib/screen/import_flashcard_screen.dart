import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';
import 'package:think_flash/widget/shared/flashcard_tile.dart';

class ImportFlashcardScreen extends StatefulWidget {
  final FlashcardService flashcardService;

  const ImportFlashcardScreen({
    super.key,
    required this.flashcardService,
  });

  @override
  State<ImportFlashcardScreen> createState() => _ImportFlashcardScreenState();
}

class _ImportFlashcardScreenState extends State<ImportFlashcardScreen> {
  final jsonController = TextEditingController();
  FlashcardGroup? previewGroup;
  String? errorMessage;

  static const sampleJson = '''
{
  "name": "Dart Essentials",
  "cards": [
    {
      "question": "What keyword declares a compile-time constant?",
      "answer": "const"
    },
    {
      "question": "What does null safety prevent?",
      "answer": "Null reference exceptions at runtime."
    }
  ]
}''';

  @override
  void dispose() {
    jsonController.dispose();
    super.dispose();
  }

  void onPreviewPressed() {
    try {
      final decoded = jsonDecode(jsonController.text);
      final name = (decoded['name'] ?? '').toString().trim();
      if (name.isEmpty) throw const FormatException('Missing name');

      final List rawCards = decoded['cards'] ?? [];
      final List<Flashcard> cards = [];
      for (final item in rawCards) {
        final q = (item['question'] ?? '').toString().trim();
        final a = (item['answer'] ?? '').toString().trim();
        if (q.isNotEmpty && a.isNotEmpty) {
          cards.add(Flashcard(question: q, answer: a));
        }
      }

      setState(() {
        previewGroup = FlashcardGroup(name: name, flashcards: cards);
        errorMessage = null;
      });
    } catch (e) {
      setState(() {
        previewGroup = null;
        errorMessage = 'Invalid JSON format. Please check your input.';
      });
    }
  }

  void onImportPressed() {
    if (previewGroup == null) {
      onPreviewPressed();
      if (previewGroup == null) return;
    }

    widget.flashcardService.createFlashcardGroup(previewGroup!.name);
    final newGroup = widget.flashcardService.flashcardGroups.last;
    for (final card in previewGroup!.flashcards) {
      widget.flashcardService.addFlashcardToGroup(
        newGroup.id,
        question: card.question,
        answer: card.answer,
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Imported "${previewGroup!.name}" (${previewGroup!.totalFlashcard} cards)',
        ),
      ),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtextColor = isDark ? AppColors.darkSubtext : AppColors.inkMuted;

    return Scaffold(
      appBar: const AppTopBar(title: 'Import Flashcard'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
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
          Text('Import from JSON', style: AppText.display(28)),
          const SizedBox(height: 6),
          Text(
            'Paste a ThinkFlash JSON deck below to preview and import.',
            style: AppText.body(14, color: subtextColor),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: AppTheme.chunkyCard(isDark, radius: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'JSON Content',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    TextButton(
                      onPressed: () {
                        jsonController.text = sampleJson;
                        onPreviewPressed();
                      },
                      child: const Text('Load sample'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: jsonController,
                  maxLines: 7,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12.5),
                  decoration: const InputDecoration(
                    hintText: '{"name": "My Deck", "cards": [...]}',
                  ),
                ),
                if (errorMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    errorMessage!,
                    style: const TextStyle(color: AppColors.coral, fontSize: 13),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Preview',
                        type: ButtonType.secondary,
                        fullWidth: true,
                        onPressed: onPreviewPressed,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: AppButton(
                        label: 'Confirm import',
                        type: ButtonType.primary,
                        fullWidth: true,
                        onPressed: onImportPressed,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (previewGroup != null) ...[
            const SizedBox(height: 22),
            Text(
              'Preview: ${previewGroup!.name} (${previewGroup!.totalFlashcard} cards)',
              style: AppText.display(18),
            ),
            const SizedBox(height: 12),
            ...previewGroup!.flashcards.asMap().entries.map((entry) {
              return FlashcardTile(
                flashcard: entry.value,
                indexNumber: entry.key + 1,
              );
            }),
          ],
        ],
      ),
    );
  }
}
