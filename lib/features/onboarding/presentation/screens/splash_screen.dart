import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../core/theme/typography.dart';

class SplashScreen extends StatelessWidget {
  final VoidCallback onFinish;

  const SplashScreen({super.key, required this.onFinish});

  @override
  Widget build(BuildContext context) {
    // Navigate automatically after 2.5 seconds
    Future.delayed(const Duration(milliseconds: 2500), onFinish);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: Theme.of(context).brightness == Brightness.dark ? 0.3 : 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Transform.rotate(
                angle: 0.1, // Slight rotation for character
                child: Icon(
                  LucideIcons.flame,
                  size: 40,
                  color: Theme.of(context).colorScheme.surface,
                ),
              ),
            )
                .animate()
                .fade(duration: 600.ms)
                .scale(delay: 200.ms, duration: 600.ms, curve: Curves.easeOutBack),
            const Gap(16),
            Text(
              "BiteWise AI",
              style: AppTypography.heading1.copyWith(
                fontSize: 40, 
                color: Theme.of(context).colorScheme.onSurface,
              ),
            )
            .animate()
            .fade(delay: 400.ms, duration: 600.ms)
            .slideX(begin: 0.1, end: 0, delay: 400.ms, duration: 600.ms),
          ],
        ),
      ),
    );
  }
}
