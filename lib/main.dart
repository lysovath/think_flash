import 'package:flutter/material.dart';
import 'package:think_flash/screen/main_screen.dart';
import 'package:think_flash/theme/app_theme.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'ThinkFlash',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const MainScreen(),
    ),
  );
}
