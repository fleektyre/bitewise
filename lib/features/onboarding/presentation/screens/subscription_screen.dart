import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../widgets/custom_bottom_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SubscriptionScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const SubscriptionScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int _selectedPlanIndex = 1; // Default to Yearly (Best Value)

  final List<Map<String, dynamic>> _plans = [
    {
      'title': 'Monthly',
      'price': '\$9.99',
      'period': '/ month',
      'tag': '',
    },
    {
      'title': 'Yearly',
      'price': '\$49.99',
      'period': '/ year',
      'tag': 'BEST VALUE',
      'savings': 'Save 58%',
    },
    {
      'title': 'Lifetime',
      'price': '\$99.99',
      'period': 'one-time',
      'tag': '',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(LucideIcons.x, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.54)),
                    onPressed: widget.onBack,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      // Restore purchases logic
                    },
                    child: Text(
                      "Restore",
                      style: AppTypography.theme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.54),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const Gap(20),
                    // Header
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        LucideIcons.flame,
                        color: Theme.of(context).colorScheme.surface,
                        size: 32,
                      ),
                    ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
                    const Gap(24),
                    Text(
                      "Unlock BiteWise AI\nPremium",
                      textAlign: TextAlign.center,
                      style: AppTypography.heading1.copyWith(
                        fontSize: 28,
                        height: 1.2,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ).animate().fade(delay: 200.ms),
                    const Gap(32),

                    // Features
                    _buildFeatureItem(
                      LucideIcons.sparkles,
                      "Personalized AI Diet Plans",
                      "Tailored to your location & goals.",
                    ),
                    const Gap(16),
                    _buildFeatureItem(
                      LucideIcons.scan,
                      "Unlimited Food Scans",
                      "Scan anything, anytime with AI.",
                    ),
                    const Gap(16),
                    _buildFeatureItem(
                      LucideIcons.mapPin,
                      "Regional Insights",
                      "Access local African ingredient data.",
                    ),
                    const Gap(16),
                    _buildFeatureItem(
                      LucideIcons.shieldCheck,
                      "Ad-Free Experience",
                      "Focus entirely on your health journey.",
                    ),

                    const Gap(40),

                    // Plan Selection
                    ...List.generate(_plans.length, (index) {
                      final plan = _plans[index];
                      final isSelected = _selectedPlanIndex == index;

                      return _buildPlanCard(index, plan, isSelected)
                          .animate()
                          .fade(delay: (400 + (index * 100)).ms)
                          .slideX(begin: 0.1, end: 0);
                    }),
                    
                    const Gap(20),
                  ],
                ),
              ),
            ),

            // Bottom Action
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  CustomBottomButton(
                    text: _selectedPlanIndex == 1 ? "Start 3-Day Free Trial" : "Continue",
                    onPressed: () {
                      // Purchase logic would go here
                      widget.onContinue();
                    },
                  ),
                  const Gap(16),
                  Text(
                    "Cancel anytime. Plan renews automatically.",
                    style: AppTypography.theme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.38),
                    ),
                  ),
                  const Gap(8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _footerLink("Terms of Service", context),
                      const Gap(12),
                      Text("•", style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.26))),
                      const Gap(12),
                      _footerLink("Privacy Policy", context),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String subtitle) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.cardBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: Theme.of(context).colorScheme.onSurface),
        ),
        const Gap(16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.theme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              Text(
                subtitle,
                style: AppTypography.theme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.54),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    ).animate().fade(delay: 300.ms).slideX(begin: -0.05, end: 0);
  }

  Widget _buildPlanCard(int index, Map<String, dynamic> plan, bool isSelected) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return GestureDetector(
      onTap: () => setState(() => _selectedPlanIndex = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected 
              ? (isDark ? Colors.white : Colors.black) 
              : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
                ? (isDark ? Colors.white : Colors.black) 
                : (isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black12),
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ]
              : [],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        plan['title'],
                        style: AppTypography.theme.titleMedium?.copyWith(
                          color: isSelected 
                              ? (isDark ? Colors.black : Colors.white) 
                              : onSurface,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (plan['tag'].isNotEmpty) ...[
                        const Gap(8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? (isDark ? Colors.black : Colors.white) 
                                : onSurface,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            plan['tag'],
                            style: TextStyle(
                              color: isDark ? Colors.orange[400] : Colors.orange[700],
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (plan['savings'] != null)
                    Text(
                      plan['savings'],
                      style: TextStyle(
                        color: isSelected 
                            ? (isDark ? Colors.black54 : Colors.white70) 
                            : (isDark ? Colors.white54 : Colors.black45),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  plan['price'],
                  style: AppTypography.theme.titleMedium?.copyWith(
                    color: isSelected 
                        ? (isDark ? Colors.black : Colors.white) 
                        : onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  plan['period'],
                  style: TextStyle(
                    color: isSelected 
                        ? (isDark ? Colors.black45 : Colors.white60) 
                        : (isDark ? Colors.white60 : Colors.black45),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _footerLink(String text, BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        text,
        style: AppTypography.theme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.45),
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
