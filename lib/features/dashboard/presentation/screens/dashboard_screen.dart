import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:bitewise_ai/core/theme/typography.dart';
import 'package:bitewise_ai/core/theme/colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:bitewise_ai/features/settings/presentation/screens/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  final Map<String, dynamic> generatedPlan;

  const DashboardScreen({super.key, required this.generatedPlan});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  final PageController _carouselController = PageController();
  int _carouselIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeBody(isDark),
          _buildProgressPlaceholder(isDark),
          const SettingsScreen(),
        ],
      ),
      floatingActionButton: _selectedIndex == 0 ? _buildFAB(isDark) : null,
      bottomNavigationBar: _buildBottomNavBar(isDark),
    );
  }

  Widget _buildHomeBody(bool isDark) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isDark),
            const Gap(32),
            _buildDateStrip(isDark),
            const Gap(32),
            _buildMainCalorieCard(isDark),
            const Gap(24),
            _buildNutrientCarousel(isDark),
            const Gap(32),
            _buildRecentlyUploadedSection(isDark),
            const Gap(100), // Space for FAB/Bottom Bar
          ],
        ),
      ),
    );
  }

  Widget _buildProgressPlaceholder(bool isDark) {
    return Center(
      child: Text(
        'Progress Tracking Coming Soon',
        style: TextStyle(
          color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textGrey, 
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(LucideIcons.flame, color: isDark ? Colors.white : AppColors.textBlack, size: 28),
            const Gap(12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bitewise AI',
                  style: AppTypography.heading2.copyWith(
                    color: isDark ? Colors.white : AppColors.textBlack,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (widget.generatedPlan.containsKey('user_profile') && 
                    widget.generatedPlan['user_profile'].containsKey('location'))
                  Text(
                    widget.generatedPlan['user_profile']['location'],
                    style: TextStyle(
                      color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.statusPillBackground,
            borderRadius: BorderRadius.circular(20),
            border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.1)) : null,
            boxShadow: !isDark ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ] : null,
          ),
          child: Text(
            '0',
            style: TextStyle(
              color: isDark ? Colors.white : AppColors.textBlack,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateStrip(bool isDark) {
    final days = ['W', 'T', 'F', 'S', 'S', 'M', 'T'];
    final dates = ['27', '28', '29', '30', '31', '1', '2'];
    final selectedIndex = 5; // Monday 1st

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(days.length, (index) {
        final isSelected = index == selectedIndex;
        final textColor = isSelected 
          ? (isDark ? Colors.white : AppColors.textBlack) 
          : (isDark ? Colors.white.withValues(alpha: 0.4) : AppColors.textGrey);

        return Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: isSelected 
                    ? Border.all(color: isDark ? Colors.white : AppColors.textBlack, width: 1.5) 
                    : Border.all(color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.2), width: 1),
                color: isSelected && isDark ? Colors.white.withValues(alpha: 0.1) : Colors.transparent,
              ),
              child: Center(
                child: Text(
                  days[index],
                  style: TextStyle(
                    color: textColor,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
            ),
            const Gap(12),
            Text(
              dates[index],
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildMainCalorieCard(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1C1E) : AppColors.cardWhite,
        borderRadius: BorderRadius.circular(40),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.1)) : null,
        boxShadow: !isDark ? [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ] : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '2583',
                style: AppTypography.heading1.copyWith(
                  color: isDark ? Colors.white : AppColors.textBlack,
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Gap(4),
              RichText(
                text: TextSpan(
                  style: TextStyle(color: isDark ? Colors.white : AppColors.textBlack, fontSize: 18),
                  children: [
                    const TextSpan(text: 'Calories '),
                    TextSpan(
                      text: 'left',
                      style: TextStyle(
                        color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textBlack.withValues(alpha: 0.5), 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: CircularProgressIndicator(
                  value: 0.3,
                  strokeWidth: 14,
                  backgroundColor: isDark ? Colors.white.withValues(alpha: 0.1) : AppColors.backgroundLight,
                  valueColor: AlwaysStoppedAnimation<Color>(isDark ? Colors.white : AppColors.textBlack),
                ),
              ),
              // Shadow ring/inner circle
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.backgroundLight.withValues(alpha: 0.5),
                ),
                child: Icon(LucideIcons.flame, color: isDark ? Colors.white : AppColors.textBlack, size: 32),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientCarousel(bool isDark) {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView(
            controller: _carouselController,
            onPageChanged: (index) => setState(() => _carouselIndex = index),
            children: [
              Row(
                children: [
                  Expanded(child: _buildNutrientCard('184g', 'Protein', 'left', LucideIcons.beef, AppColors.proteinAccent, isDark)),
                  const Gap(16),
                  Expanded(child: _buildNutrientCard('300g', 'Carbs', 'left', LucideIcons.wheat, AppColors.carbsAccent, isDark)),
                ],
              ),
              Row(
                children: [
                  Expanded(child: _buildNutrientCard('71g', 'Fat', 'left', LucideIcons.droplets, AppColors.fatAccent, isDark)),
                  const Gap(16),
                  const Expanded(child: SizedBox()), // Spacer for alignment
                ],
              ),
            ],
          ),
        ),
        const Gap(16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(2, (index) {
            return Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _carouselIndex == index 
                  ? (isDark ? Colors.white : AppColors.textBlack) 
                  : (isDark ? Colors.white.withValues(alpha: 0.2) : Colors.grey.shade300),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildNutrientCard(String value, String label, String subLabel, IconData icon, Color accentColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1C1E) : AppColors.cardWhite,
        borderRadius: BorderRadius.circular(32),
        border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.1)) : null,
        boxShadow: !isDark ? [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 28, 
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : AppColors.textBlack,
            ),
          ),
          const Gap(4),
          RichText(
            text: TextSpan(
              style: TextStyle(color: isDark ? Colors.white : AppColors.textBlack, fontSize: 14),
              children: [
                TextSpan(text: label, style: const TextStyle(fontWeight: FontWeight.bold)),
                const TextSpan(text: ' '),
                TextSpan(
                  text: subLabel, 
                  style: TextStyle(color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textBlack.withValues(alpha: 0.5)),
                ),
              ],
            ),
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.backgroundLight.withValues(alpha: 0.5),
              ),
              child: Icon(icon, color: accentColor.withValues(alpha: 0.8), size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentlyUploadedSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recently uploaded',
          style: AppTypography.heading2.copyWith(
            fontSize: 22, 
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : AppColors.textBlack,
          ),
        ),
        const Gap(20),
        // Notification Banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1C1C1E) : AppColors.cardWhite,
            borderRadius: BorderRadius.circular(24),
            border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.1)) : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.bell, color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textGrey, size: 24),
              const Gap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'You can switch apps or turn off your phone.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 14,
                        color: isDark ? Colors.white : AppColors.textBlack,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      "We'll notify you when the analysis is done.",
                      style: TextStyle(
                        color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textGrey, 
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(LucideIcons.x, color: isDark ? Colors.white.withValues(alpha: 0.5) : AppColors.textGrey, size: 20),
            ],
          ),
        ),
        const Gap(16),
        // Skeleton List Item
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1C1C1E) : AppColors.cardWhite,
            borderRadius: BorderRadius.circular(24),
            border: isDark ? Border.all(color: Colors.white.withValues(alpha: 0.1)) : null,
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(child: Text('🥗', style: TextStyle(fontSize: 24))),
              ),
              const Gap(20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 12,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const Gap(12),
                    Container(
                      width: 120,
                      height: 12,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.backgroundLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFAB(bool isDark) {
    return Container(
      width: 72,
      height: 72,
      margin: const EdgeInsets.only(bottom: 12),
      child: FloatingActionButton(
        onPressed: () {},
        backgroundColor: isDark ? Colors.white : AppColors.textBlack,
        shape: const CircleBorder(),
        elevation: 10,
        child: Icon(LucideIcons.plus, color: isDark ? AppColors.textBlack : Colors.white, size: 32),
      ),
    );
  }

  Widget _buildBottomNavBar(bool isDark) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1C1E) : AppColors.cardWhite,
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black12, 
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(LucideIcons.house, 'Home', 0, isDark),
          _buildNavItem(LucideIcons.activity, 'Progress', 1, isDark),
          _buildNavItem(LucideIcons.settings, 'Settings', 2, isDark),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, bool isDark) {
    final isSelected = _selectedIndex == index;
    final activeColor = isDark ? Colors.white : AppColors.textBlack;
    final inactiveColor = isDark ? Colors.white.withValues(alpha: 0.4) : AppColors.textGrey;

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        color: Colors.transparent, // Expand tap area
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? activeColor : inactiveColor,
              size: 26,
            ),
            const Gap(4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? activeColor : inactiveColor,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
