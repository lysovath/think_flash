import 'package:flutter/material.dart';
import 'package:think_flash/theme/app_theme.dart';

enum ButtonType { primary, secondary, outline, danger, success }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final ButtonType type;
  final IconData? icon;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.icon,
    this.fullWidth = false,
  });

  Color getBgColor() {
    if (type == ButtonType.primary) return AppColors.tangerine;
    if (type == ButtonType.secondary) return AppColors.teal;
    if (type == ButtonType.danger) return AppColors.coralSoft;
    if (type == ButtonType.success) return AppColors.mintSoft;
    return AppColors.warmWhite;
  }

  Color getTextColor() {
    if (type == ButtonType.primary || type == ButtonType.secondary) {
      return Colors.white;
    }
    if (type == ButtonType.danger) return const Color(0xFFB91C1C);
    if (type == ButtonType.success) return const Color(0xFF047857);
    return AppColors.ink;
  }

  @override
  Widget build(BuildContext context) {
    final textColor = getTextColor();

    final button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: getBgColor(),
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.ink, width: 1.2),
        ),
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18),
            const SizedBox(width: 8),
          ],
          Text(
            label,
            style: AppText.display(15, color: textColor, weight: FontWeight.w700),
          ),
        ],
      ),
    );

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
