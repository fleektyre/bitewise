import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import '../../../../core/theme/typography.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/custom_bottom_button.dart';

class BirthYearScreen extends StatefulWidget {
  final int initialYear;
  final Function(int) onYearChanged;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final double progress;

  const BirthYearScreen({
    super.key,
    required this.initialYear,
    required this.onYearChanged,
    required this.onContinue,
    required this.onBack,
    required this.progress,
  });

  @override
  State<BirthYearScreen> createState() => _BirthYearScreenState();
}

class _BirthYearScreenState extends State<BirthYearScreen> {
  late int currentYear;
  final int startYear = 1940;
  final int endYear = DateTime.now().year - 13; // Minimum age 13

  @override
  void initState() {
    super.initState();
    currentYear = widget.initialYear;
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: "When were you born?",
      subtitle: "This helps us calculate your metabolic rate more accurately.",
      progress: widget.progress,
      onBack: widget.onBack,
      onContinue: widget.onContinue,
      child: Column(
        children: [
          const Gap(60),
          Text(
            currentYear.toString(),
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w900,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
          const Gap(40),
          SizedBox(
            height: 250,
            child: CupertinoPicker.builder(
              itemExtent: 60,
              scrollController: FixedExtentScrollController(
                initialItem: currentYear - startYear,
              ),
              onSelectedItemChanged: (index) {
                setState(() {
                  currentYear = startYear + index;
                });
                widget.onYearChanged(currentYear);
              },
              childCount: endYear - startYear + 1,
              itemBuilder: (context, index) {
                return Center(
                  child: Text(
                    (startYear + index).toString(),
                    style: AppTypography.theme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ).animate().fade(delay: 200.ms),
          const Gap(40),
          CustomBottomButton(
            text: "Continue",
            onPressed: widget.onContinue,
          ).animate().fade(delay: 400.ms).slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}
