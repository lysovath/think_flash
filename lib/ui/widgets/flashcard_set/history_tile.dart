import 'package:flutter/material.dart';
import 'package:think_flash/model/evaluation_history.dart';

class HistoryTile extends StatelessWidget {
  const HistoryTile({super.key, required this.history});

  final EvalHistory history;

  String get formattedDate {
    final DateTime date = history.date;
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String year = date.year.toString();
    final String hour = date.hour.toString().padLeft(2, '0');
    final String minute = date.minute.toString().padLeft(2, '0');
    return "$day/$month/$year $hour:$minute";
  }

  String get scoreSummary =>
      "Correct: ${history.correctCount} / ${history.totalEvaluated}";

  String get percentageLabel => "${history.averageScore.toStringAsFixed(0)}%";

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(formattedDate),
        subtitle: Text(scoreSummary),
        trailing: Text(
          percentageLabel,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight(600)),
        ),
      ),
    );
  }
}
