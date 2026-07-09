import 'package:flutter/material.dart';
import 'package:bitewise_ai/core/theme/colors.dart';
import 'package:bitewise_ai/core/theme/typography.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:gap/gap.dart';
import '../widgets/settings_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  _buildPremiumCard(),
                  const Gap(24),
                  _buildAccountSection(),
                  const Gap(16),
                  _buildSubscriptionSection(),
                  const Gap(16),
                  _buildPreferencesSection(),
                  const Gap(16),
                  _buildAIDataSection(),
                  const Gap(16),
                  _buildSupportSection(),
                  const Gap(32),
                  _buildDangerZone(),
                  const Gap(100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.backgroundLight,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
        title: Text(
          'Settings',
          style: AppTypography.heading2.copyWith(
            color: AppColors.textBlack,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: false,
      ),
    );
  }

  Widget _buildPremiumCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.textBlack, Color(0xFF2D2D2D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(LucideIcons.crown, color: Colors.amber, size: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
                ),
                child: const Text(
                  'PRO',
                  style: TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          Text(
            'Premium Active',
            style: AppTypography.heading2.copyWith(color: Colors.white, fontSize: 20),
          ),
          const Gap(4),
          Text(
            'You have full access to all AI features.',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSection() {
    return SettingsSection(
      title: 'Account',
      children: [
        SettingsTile(
          icon: LucideIcons.user,
          title: 'Personal Details',
          subtitle: 'Height, Weight, Age',
          onTap: () {},
        ),
        SettingsTile(
          icon: LucideIcons.target,
          title: 'My Goals',
          subtitle: 'Weight loss, Maintenance',
          onTap: () {},
        ),
        SettingsTile(
          icon: LucideIcons.circleDashed,
          title: 'Macro Targets',
          subtitle: 'Protein, Carbs, Fats',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildSubscriptionSection() {
    return SettingsSection(
      title: 'Subscription',
      children: [
        SettingsTile(
          icon: LucideIcons.creditCard,
          title: 'Manage Plan',
          subtitle: 'Yearly Plan - \$49.99/yr',
          onTap: () {},
        ),
        SettingsTile(
          icon: LucideIcons.refreshCcw,
          title: 'Restore Purchases',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildPreferencesSection() {
    return SettingsSection(
      title: 'Preferences',
      children: [
        SettingsTile(
          icon: _isDarkMode ? LucideIcons.moon : LucideIcons.sun,
          title: 'Dark Mode',
          trailing: Switch.adaptive(
            value: _isDarkMode,
            activeTrackColor: AppColors.textBlack,
            onChanged: (val) => setState(() => _isDarkMode = val),
          ),
          onTap: () => setState(() => _isDarkMode = !_isDarkMode),
        ),
        SettingsTile(
          icon: LucideIcons.bell,
          title: 'Notifications',
          trailing: Switch.adaptive(
            value: _notificationsEnabled,
            activeTrackColor: AppColors.textBlack,
            onChanged: (val) => setState(() => _notificationsEnabled = val),
          ),
          onTap: () => setState(() => _notificationsEnabled = !_notificationsEnabled),
        ),
        SettingsTile(
          icon: LucideIcons.globe,
          title: 'Language',
          subtitle: 'English (US)',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildAIDataSection() {
    return SettingsSection(
      title: 'AI & Data',
      children: [
        SettingsTile(
          icon: LucideIcons.history,
          title: 'AI Scanner History',
          onTap: () {},
        ),
        SettingsTile(
          icon: LucideIcons.download,
          title: 'Export My Data',
          subtitle: 'JSON, CSV',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildSupportSection() {
    return SettingsSection(
      title: 'Support',
      children: [
        SettingsTile(
          icon: LucideIcons.fileText,
          title: 'Terms of Service',
          onTap: () {},
        ),
        SettingsTile(
          icon: LucideIcons.shield,
          title: 'Privacy Policy',
          onTap: () {},
        ),
        SettingsTile(
          icon: LucideIcons.mail,
          title: 'Contact Us',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildDangerZone() {
    return Column(
      children: [
        SettingsTile(
          icon: LucideIcons.logOut,
          title: 'Log Out',
          iconColor: Colors.orange,
          textColor: Colors.orange,
          onTap: () {},
        ),
        const Gap(8),
        SettingsTile(
          icon: LucideIcons.trash2,
          title: 'Delete Account',
          iconColor: Colors.red,
          textColor: Colors.red,
          onTap: () {},
        ),
      ],
    );
  }
}
