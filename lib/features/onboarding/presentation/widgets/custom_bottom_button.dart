import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CustomBottomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isSecondary;

  const CustomBottomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bool isDisabled = onPressed == null;
    
    Color bgColor;
    Color textColor;

    if (isDisabled) {
      bgColor = isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.buttonDisabled;
      textColor = isDark ? Colors.white.withValues(alpha: 0.3) : Colors.white;
    } else {
      if (isSecondary) {
        bgColor = Colors.transparent;
        textColor = isDark ? Colors.white : AppColors.textPrimary;
      } else {
        // Primary button: Black in light mode, White in dark mode
        bgColor = isDark ? Colors.white : AppColors.textBlack;
        textColor = isDark ? AppColors.textBlack : Colors.white;
      }
    }

    return AnimatedContainer(
      duration: 300.ms,
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
        border: isSecondary ? Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.2) : AppColors.borderLight,
        ) : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onPressed,
          child: Center(
            child: Text(
              text,
              style: AppTypography.theme.titleMedium?.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
