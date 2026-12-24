import 'package:flutter/material.dart';
import 'package:think_flash/model/flashcard_category.dart';
import 'package:think_flash/ui/widgets/common/button.dart';
import 'package:think_flash/ui/widgets/common/section_heading.dart';

class CategoryFilter extends StatefulWidget {
  const CategoryFilter({
    super.key,
    required this.categories,
    this.initialSelectedCategories = const {},
  });

  final List<FlashcardCategory> categories;
  final Set<FlashcardCategory> initialSelectedCategories;

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
  late Set<FlashcardCategory> selectedCategories;

  Widget get categorySectionContent => widget.categories.isEmpty
      ? const Text("There's no category created yet!")
      : Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.categories
              .map(
                (category) => FilterChip(
                  label: Text(category.name),
                  selected: selectedCategories.contains(category),
                  onSelected: (isSelected) =>
                      onSelectedCategory(isSelected, category),
                ),
              )
              .toList(),
        );

  void onSelectedCategory(bool isSelected, FlashcardCategory category) {
    setState(() {
      if (isSelected) {
        selectedCategories.add(category);
      } else {
        selectedCategories.remove(category);
      }
    });
  }

  void onCancel() {
    Navigator.pop(context);
  }

  void onApply() {
    Navigator.pop<Set<FlashcardCategory>>(context, selectedCategories);
  }

  @override
  void initState() {
    super.initState();
    selectedCategories = Set.of(widget.initialSelectedCategories);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          const SectionHeading(label: "Filter by categories"),
          categorySectionContent,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 10,
            children: [
              AppButton(
                onPressed: onCancel,
                label: "Cancel",
                buttonType: ButtonType.warning,
              ),
              AppButton(
                onPressed: onApply,
                label: "Apply",
                buttonType: ButtonType.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
