import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import '../../../../core/theme/typography.dart';

class ProcessingScreen extends StatefulWidget {
  final String text;
  final VoidCallback onComplete;

  const ProcessingScreen({
    super.key,
    required this.text,
    required this.onComplete,
  });

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate AI processing time before moving to next screen
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        widget.onComplete();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
            )
            .animate(onPlay: (controller) => controller.repeat())
            .shimmer(duration: 1200.ms),
            const Gap(24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                widget.text,
                textAlign: TextAlign.center,
                style: AppTypography.theme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            )
            .animate()
            .fade(duration: 600.ms)
            .slideY(begin: 0.1, end: 0, duration: 600.ms),
          ],
        ),
      ),
    );
  }
}
