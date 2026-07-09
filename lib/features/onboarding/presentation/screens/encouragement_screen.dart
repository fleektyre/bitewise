import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/colors.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/custom_bottom_button.dart';

class EncouragementScreen extends StatelessWidget {
  final double currentWeight;
  final double desiredWeight;
  final String goal;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final double progress;

  const EncouragementScreen({
    super.key,
    required this.currentWeight,
    required this.desiredWeight,
    required this.goal,
    required this.onContinue,
    required this.onBack,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final diff = (desiredWeight - currentWeight).abs();
    final isGaining = desiredWeight > currentWeight;
    final actionText = isGaining ? "Gaining" : "Losing";
    
    return OnboardingScaffold(
      title: "", // We use custom layout for this screen
      progress: progress,
      onBack: onBack,
      showFloatingBackground: true,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Gap(60),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.2,
              ),
              children: [
                if (diff != 0) ...[
                  TextSpan(text: "$actionText "),
                  TextSpan(
                    text: "${diff.toInt()} kg",
                    style: const TextStyle(color: AppColors.gold), // Match the reference orange/gold
                  ),
                  const TextSpan(text: " is a realistic target. It's not hard at all!"),
                ] else ...[
                  const TextSpan(text: "Maintaining your weight is a great goal!"),
                ],
              ],
            ),
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
          const Gap(32),
          Text(
            "90% of users say that the change is obvious after using Bitewise AI and it is not easy to rebound.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
          const Gap(80),
          CustomBottomButton(
            text: "Continue",
            onPressed: onContinue,
          ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}
