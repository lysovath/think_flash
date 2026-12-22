import 'package:flutter/material.dart';
import 'package:think_flash/theme/app_theme.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppTopBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.cream,
      elevation: 0,
      title: Text(title, style: AppText.display(22, color: AppColors.ink)),
    );
  }
}
