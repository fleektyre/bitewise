import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

class OptionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const OptionCard({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = isSelected 
      ? (isDark ? Colors.white : AppColors.textBlack)
      : (isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.cardBackground);
    
    final borderColor = isSelected
      ? (isDark ? Colors.white : AppColors.textBlack)
      : (isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.borderLight.withValues(alpha: 0.5));

    final titleColor = isSelected
      ? (isDark ? AppColors.textBlack : Colors.white)
      : (isDark ? Colors.white : AppColors.textPrimary);

    final subtitleColor = isSelected
      ? (isDark ? AppColors.textBlack.withValues(alpha: 0.8) : Colors.white.withValues(alpha: 0.8))
      : (isDark ? Colors.white.withValues(alpha: 0.6) : AppColors.textSecondary);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 250.ms,
        curve: Curves.easeInOut,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: borderColor,
            width: 1.5,
          ),
          boxShadow: isSelected && !isDark ? [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ] : null,
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              SizedBox(
                width: 28,
                height: 28,
                child: Center(
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      titleColor,
                      BlendMode.srcIn,
                    ),
                    child: icon!,
                  ),
                ),
              ),
              const Gap(16),
            ] else if (subtitle != null) ...[
              _buildSelectionIndicator(isDark),
              const Gap(16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.theme.titleMedium?.copyWith(
                      color: titleColor,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  if (subtitle != null) ...[
                    const Gap(4),
                    Text(
                      subtitle!,
                      style: AppTypography.theme.bodyMedium?.copyWith(
                        color: subtitleColor,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionIndicator(bool isDark) {
    return AnimatedContainer(
      duration: 200.ms,
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected 
          ? (isDark ? AppColors.textBlack : Colors.white) 
          : Colors.transparent,
        border: Border.all(
          color: isSelected 
            ? (isDark ? AppColors.textBlack : Colors.white) 
            : (isDark ? Colors.white.withValues(alpha: 0.3) : AppColors.borderLight),
        ),
      ),
      child: Center(
        child: AnimatedContainer(
          duration: 200.ms,
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected 
              ? (isDark ? Colors.white : AppColors.textBlack) 
              : Colors.transparent,
          ),
        ),
      ),
    );
  }
}
