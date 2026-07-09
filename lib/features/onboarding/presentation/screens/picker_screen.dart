import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/typography.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/custom_bottom_button.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

class PickerScreen extends StatefulWidget {
  final double initialHeight; // Always in CM
  final double initialWeight; // Always in KG
  final Function(double, double) onValuesChanged;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final double progress;

  const PickerScreen({
    super.key,
    required this.initialHeight,
    required this.initialWeight,
    required this.onValuesChanged,
    required this.onContinue,
    required this.onBack,
    required this.progress,
  });

  @override
  State<PickerScreen> createState() => _PickerScreenState();
}

class _PickerScreenState extends State<PickerScreen> {
  bool isMetric = true;
  late double currentHeightCm;
  late double currentWeightKg;

  // Constants
  static const double minHeightCm = 100.0;
  static const double maxHeightCm = 250.0;
  static const double minWeightKg = 30.0;
  static const double maxWeightKg = 250.0;

  @override
  void initState() {
    super.initState();
    currentHeightCm = widget.initialHeight;
    currentWeightKg = widget.initialWeight;
  }

  void _notifyChanges() {
    widget.onValuesChanged(currentHeightCm, currentWeightKg);
  }

  // Conversion helpers
  double cmToInches(double cm) => cm / 2.54;
  double inchesToCm(double inches) => inches * 2.54;
  double kgToLbs(double kg) => kg / 0.45359237;
  double lbsToKg(double lbs) => lbs * 0.45359237;

  String formatImperialHeight(double cm) {
    double totalInches = cmToInches(cm);
    int feet = (totalInches / 12).floor();
    int inches = (totalInches % 12).round();
    if (inches == 12) {
      feet++;
      inches = 0;
    }
    return "$feet' $inches\"";
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: "Height & weight",
      subtitle: "This will be used to calibrate your custom plan.",
      progress: widget.progress,
      onBack: widget.onBack,
      onContinue: widget.onContinue,
      child: Column(
        children: [
          _buildToggle()
              .animate()
              .fade(duration: 400.ms)
              .slideY(begin: 0.1, end: 0, duration: 400.ms),
          const Gap(40),
          Row(
            children: [
              // --- HEIGHT PICKER ---
              Expanded(
                child: Column(
                  children: [
                    Text("Height", style: AppTypography.theme.titleMedium),
                    const Gap(16),
                    SizedBox(
                      height: 200,
                      child: CupertinoPicker.builder(
                        itemExtent: 40,
                        scrollController: FixedExtentScrollController(
                          initialItem: (currentHeightCm - minHeightCm).toInt(),
                        ),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            currentHeightCm = minHeightCm + index;
                            _notifyChanges();
                          });
                        },
                        childCount: (maxHeightCm - minHeightCm).toInt() + 1,
                        itemBuilder: (context, index) {
                          double cm = minHeightCm + index;
                          return Center(
                            child: Text(
                              isMetric ? "${cm.toInt()} cm" : formatImperialHeight(cm),
                              style: AppTypography.theme.titleMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              
              // --- WEIGHT PICKER ---
              Expanded(
                child: Column(
                  children: [
                    Text("Weight", style: AppTypography.theme.titleMedium),
                    const Gap(16),
                    SizedBox(
                      height: 200,
                      child: CupertinoPicker.builder(
                        itemExtent: 40,
                        scrollController: FixedExtentScrollController(
                          initialItem: (currentWeightKg - minWeightKg).toInt(),
                        ),
                        onSelectedItemChanged: (index) {
                          setState(() {
                            currentWeightKg = minWeightKg + index;
                            _notifyChanges();
                          });
                        },
                        childCount: (maxWeightKg - minWeightKg).toInt() + 1,
                        itemBuilder: (context, index) {
                          double kg = minWeightKg + index;
                          return Center(
                            child: Text(
                              isMetric ? "${kg.toInt()} kg" : "${kgToLbs(kg).round()} lbs",
                              style: AppTypography.theme.titleMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fade(delay: 200.ms, duration: 400.ms),
          
          const Gap(40),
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
          color: isActive 
              ? (isDark ? Colors.white : Colors.white) 
              : Colors.transparent,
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
