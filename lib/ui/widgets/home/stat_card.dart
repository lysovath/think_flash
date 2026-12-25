


import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: Scaffold(
      body: Center(
        child: StatCard(title: "My Groups", stat: "6", cardColor: Colors.orange),
      ),
    )
  ));
}

class StatCard extends StatelessWidget {
  const StatCard({super.key, required this.title, required this.stat, required this.cardColor, this.textColor = Colors.white});

  final String title;
  final String stat;
  final Color cardColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            Text(title, style: TextStyle(color: textColor),),
            Text(stat, style: TextStyle(color: textColor, fontSize: 48, fontWeight: FontWeight(900)))
          ],
        ),
      ),
    );
  }
}