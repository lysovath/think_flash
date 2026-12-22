import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/theme/app_theme.dart';
import 'package:think_flash/widget/shared/app_button.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';
import 'package:think_flash/widget/shared/flashcard_tile.dart';

class ExportFlashcardScreen extends StatelessWidget {
  final FlashcardGroup group;

  const ExportFlashcardScreen({
    super.key,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.darkCard : AppColors.lightCard;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final subtextColor =
        isDark ? AppColors.darkSubtext : AppColors.lightSubtext;

    final jsonOutput = const JsonEncoder.withIndent('  ').convert({
      'name': group.name,
      'cards': group.flashcards
          .map((c) => {'question': c.question, 'answer': c.answer})
          .toList(),
    });

    return Scaffold(
      appBar: const AppTopBar(title: 'Export Flashcard'),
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
          Text(
            'Export "${group.name}"',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            'Copy this JSON to back up or share your ${group.totalFlashcard} flashcards.',
            style: TextStyle(fontSize: 14, color: subtextColor),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: borderColor),
            ),
            child: SelectableText(
              jsonOutput,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12.5),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: 'Cancel',
                  type: ButtonType.outline,
                  fullWidth: true,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  label: 'Copy JSON',
                  icon: Icons.copy_rounded,
                  type: ButtonType.primary,
                  fullWidth: true,
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: jsonOutput));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('JSON copied to clipboard!'),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Included Cards',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...group.flashcards.asMap().entries.map((e) {
            return FlashcardTile(
              flashcard: e.value,
              indexNumber: e.key + 1,
            );
          }),
        ],
      ),
    );
  }
}
