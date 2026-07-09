import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import 'package:gap/gap.dart';
import 'floating_food_background.dart';

class OnboardingScaffold extends StatelessWidget {
  final Widget child;
  final String title;
  final String? subtitle;
  final double progress;
  final VoidCallback? onBack;
  final VoidCallback? onContinue;
  final bool showLanguageSwitch;
  final bool showBottomShadow;
  final bool showFloatingBackground;

  const OnboardingScaffold({
    super.key,
    required this.child,
    required this.title,
    this.subtitle,
    required this.progress,
    this.onBack,
    this.onContinue,
    this.showLanguageSwitch = true,
    this.showBottomShadow = true,
    this.showFloatingBackground = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          if (showFloatingBackground) const FloatingFoodBackground(),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(24),
                        Text(
                          title,
                          style: AppTypography.theme.displayLarge?.copyWith(
                            color: isDark ? Colors.white : AppColors.textBlack,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const Gap(16),
                          Text(
                            subtitle!,
                            style: AppTypography.theme.bodyLarge?.copyWith(
                              color: isDark ? Colors.white.withValues(alpha: 0.7) : AppColors.textSecondary,
                            ),
                          ),
                        ],
                        const Gap(40),
                        child,
                        const Gap(100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildBottomBar(context),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          // Back button
          if (onBack != null)
            GestureDetector(
              onTap: onBack,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.cardBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back, color: isDark ? Colors.white : AppColors.textPrimary),
              ),
            )
          else
            const SizedBox(width: 44),
          
          const Gap(16),
          
          // Progress bar
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.borderLight,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 4,
                      width: constraints.maxWidth * progress,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          
          const Gap(16),
          
          // EN Language Indicator
          if (showLanguageSwitch)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Text("🇺🇸", style: TextStyle(fontSize: 14)),
                  const Gap(4),
                  Text(
                    "EN",
                    style: AppTypography.theme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            )
          else
            const SizedBox(width: 60),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24, top: 16),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor.withValues(alpha: 0.8),
        boxShadow: showBottomShadow
            ? [
                BoxShadow(
                  color: theme.scaffoldBackgroundColor.withValues(alpha: 0.9),
                  blurRadius: 20,
                  spreadRadius: 10,
                  offset: const Offset(0, -10),
                )
              ]
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Continue Button mapping - will require the button child to be passed,
          // but for this scaffold we just leave bottom area open for the child's button or provide from callback
          if (onContinue != null) ...[
            // Can be provided by page, but omitted here so screens inject their CustomBottomButton
          ]
        ],
      ),
    );
  }
}
