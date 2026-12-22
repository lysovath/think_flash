import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';
import 'package:think_flash/model/flashcard_group.dart';
import 'package:think_flash/screen/create_category_screen.dart';
import 'package:think_flash/screen/create_flashcard_set_screen.dart';
import 'package:think_flash/screen/flashcard_detail_screen.dart';
import 'package:think_flash/screen/flashcard_learning_screen.dart';
import 'package:think_flash/screen/flashcard_set_screen.dart';
import 'package:think_flash/screen/history_detail_screen.dart';
import 'package:think_flash/screen/history_screen.dart';
import 'package:think_flash/screen/home_screen.dart';
import 'package:think_flash/screen/import_flashcard_screen.dart';
import 'package:think_flash/service/evaluation_service.dart';
import 'package:think_flash/service/flashcard_service.dart';
import 'package:think_flash/widget/shared/app_bottom_navigation.dart';
import 'package:think_flash/widget/shared/app_top_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final FlashcardService flashcardService = FlashcardService();
  final EvaluationService evaluationService = EvaluationService();
  int currentTab = 0;

  String get tabTitle {
    if (currentTab == 0) return 'ThinkFlash';
    if (currentTab == 1) return 'Flashcard Set';
    return 'History';
  }

  Future<void> openScreen(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
    setState(() {});
  }

  Future<void> onOpenCreateSet() async {
    final createdGroup = await Navigator.push<FlashcardGroup>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CreateFlashcardSetScreen(flashcardService: flashcardService),
      ),
    );
    setState(() {});

    if (createdGroup != null && mounted) {
      await openScreen(
        FlashcardDetailScreen(
          flashcardService: flashcardService,
          evaluationService: evaluationService,
          group: createdGroup,
        ),
      );
    }
  }

  Future<void> onStartQuickStudy(FlashcardGroup group) async {
    if (group.flashcards.isEmpty) {
      await openScreen(
        FlashcardDetailScreen(
          flashcardService: flashcardService,
          evaluationService: evaluationService,
          group: group,
        ),
      );
      return;
    }

    await openScreen(
      FlashcardLearningScreen(
        evaluationService: evaluationService,
        group: group,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (currentTab == 0) {
      body = HomeScreen(
        flashcardService: flashcardService,
        onOpenCreateSet: onOpenCreateSet,
        onOpenImport: () =>
            openScreen(ImportFlashcardScreen(flashcardService: flashcardService)),
        onViewAllSets: () => setState(() => currentTab = 1),
        onOpenHistory: () => setState(() => currentTab = 2),
        onOpenGroupDetail: (group) => openScreen(
          FlashcardDetailScreen(
            flashcardService: flashcardService,
            evaluationService: evaluationService,
            group: group,
          ),
        ),
        onStartQuickStudy: onStartQuickStudy,
      );
    } else if (currentTab == 1) {
      body = FlashcardSetScreen(
        flashcardService: flashcardService,
        onCreateCategory: () => openScreen(
          CreateCategoryScreen(flashcardService: flashcardService),
        ),
        onCreateSet: onOpenCreateSet,
        onSelectGroup: (group) => openScreen(
          FlashcardDetailScreen(
            flashcardService: flashcardService,
            evaluationService: evaluationService,
            group: group,
          ),
        ),
      );
    } else {
      body = HistoryScreen(
        flashcardService: flashcardService,
        onOpenDetail: (FlashcardGroup group, EvalHistory history) => openScreen(
          HistoryDetailScreen(
            evaluationService: evaluationService,
            group: group,
            history: history,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppTopBar(title: tabTitle),
      body: body,
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: currentTab,
        onTap: (index) => setState(() => currentTab = index),
      ),
    );
  }
}
