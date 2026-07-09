import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/custom_bottom_button.dart';

class DesiredWeightScreen extends StatefulWidget {
  final double initialWeight; // KG
  final String goal;
  final Function(double) onWeightChanged;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final double progress;

  const DesiredWeightScreen({
    super.key,
    required this.initialWeight,
    required this.goal,
    required this.onWeightChanged,
    required this.onContinue,
    required this.onBack,
    required this.progress,
  });

  @override
  State<DesiredWeightScreen> createState() => _DesiredWeightScreenState();
}

class _DesiredWeightScreenState extends State<DesiredWeightScreen> {
  bool isMetric = true;
  late double currentWeightKg;

  static const double minWeightKg = 30.0;
  static const double maxWeightKg = 250.0;

  @override
  void initState() {
    super.initState();
    currentWeightKg = widget.initialWeight;
  }

  double kgToLbs(double kg) => kg / 0.45359237;

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: "What is your desired weight?",
      subtitle: "Set a target weight for your personalized nutrition plan.",
      progress: widget.progress,
      onBack: widget.onBack,
      onContinue: widget.onContinue,
      child: Column(
        children: [
          _buildToggle().animate().fade(duration: 400.ms),
          const Gap(40),
          Text(
            widget.goal,
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.textGrey,
            ),
          ),
          const Gap(16),
          Text(
            isMetric ? "${currentWeightKg.toInt()} kg" : "${kgToLbs(currentWeightKg).round()} lbs",
            style: TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w900,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
          const Gap(40),
          
          // --- PICKER (Replacing the old scale) ---
          SizedBox(
            height: 200,
            child: CupertinoPicker.builder(
              itemExtent: 50,
              scrollController: FixedExtentScrollController(
                initialItem: (currentWeightKg - minWeightKg).toInt(),
              ),
              onSelectedItemChanged: (index) {
                setState(() {
                  currentWeightKg = minWeightKg + index;
                });
                widget.onWeightChanged(currentWeightKg);
              },
              childCount: (maxWeightKg - minWeightKg).toInt() + 1,
              itemBuilder: (context, index) {
                double kg = minWeightKg + index;
                return Center(
                  child: Text(
                    isMetric ? "${kg.toInt()} kg" : "${kgToLbs(kg).round()} lbs",
                    style: AppTypography.theme.headlineSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ).animate().fade(delay: 200.ms),

          const Gap(60),
          CustomBottomButton(
            text: "Continue",
            onPressed: widget.onContinue,
          ).animate().fade(delay: 400.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }

  Widget _buildToggle() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleOption("Imperial", !isMetric),
          _buildToggleOption("Metric", isMetric),
        ],
      ),
    );
  }

  Widget _buildToggleOption(String label, bool isActive) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => setState(() => isMetric = label == "Metric"),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isActive ? [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ] : null,
        ),
        child: Text(
          label,
          style: AppTypography.theme.bodyMedium?.copyWith(
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive 
                ? Colors.black 
                : (isDark ? Colors.white.withValues(alpha: 0.5) : Colors.grey[500]),
          ),
        ),
      ),
    );
  }
}
