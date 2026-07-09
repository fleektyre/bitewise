import 'package:flutter/material.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/option_card.dart';
import '../widgets/custom_bottom_button.dart';
import '../../../../core/constants/brand_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

class QuestionnaireScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Map<String, dynamic>> options;
  final String? selectedOption;
  final Function(String) onOptionSelected;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final double progress;

  const QuestionnaireScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.options,
    required this.selectedOption,
    required this.onOptionSelected,
    required this.onContinue,
    required this.onBack,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: title,
      subtitle: subtitle,
      progress: progress,
      onBack: onBack,
      onContinue: onContinue,
      child: Column(
        children: [
          for (int i = 0; i < options.length; i++)
            OptionCard(
              title: options[i]['title']!,
              subtitle: options[i]['subtitle'],
              icon: BrandIcons.getIcon(options[i]['icon']),
              isSelected: selectedOption == options[i]['title'],
              onTap: () => onOptionSelected(options[i]['title']!),
            )
            .animate()
            .fade(delay: (i * 100).ms, duration: 400.ms)
            .slideY(begin: 0.1, end: 0, delay: (i * 100).ms, duration: 400.ms),
          
          // Provide bottom button space
          const Gap(20),
          CustomBottomButton(
            text: "Continue",
            onPressed: selectedOption != null ? onContinue : null,
          )
          .animate()
          .fade(delay: 500.ms)
          .slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}
