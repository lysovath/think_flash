import 'package:flutter/material.dart';
import 'package:think_flash/theme/app_theme.dart';

enum ButtonType { primary, secondary, warning, success, disabled }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.buttonType,
    this.textColor,
  });

  final void Function() onPressed;
  final String label;
  final ButtonType buttonType;
  final Color? textColor;

  Color get buttonColor => switch (buttonType) {
    ButtonType.primary => AppTheme.primaryColor,

    ButtonType.secondary => AppTheme.secondaryColor,

    ButtonType.warning => AppTheme.warningColor,

    ButtonType.success => AppTheme.successColor,

    ButtonType.disabled => AppTheme.disabledColor,
  };

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: buttonType == ButtonType.disabled ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        disabledBackgroundColor: AppTheme.disabledColor,
      ),
      child: Text(label, style: TextStyle(color: textColor ?? Colors.black)),
    );
  }
}
