import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive_utils.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/language_switcher.dart';
import '../widgets/responsive_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.home),
        actions: [
          const LanguageSwitcher(),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                _showLogoutDialog(context, ref, l10n);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    const Icon(Icons.logout),
                    const SizedBox(width: 8),
                    Text(l10n.logout),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: ResponsiveUtils.getScreenPadding(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: ResponsiveUtils.getResponsiveHeight(context, 0.03)),
              
              // Welcome Section
              Text(
                l10n.welcome,
                style: AppTextStyles.headline2,
              ),
              
              SizedBox(height: ResponsiveUtils.getResponsiveHeight(context, 0.02)),
              
              Text(
                l10n.welcomeMessage,
                style: AppTextStyles.bodyLarge,
              ),
              
              SizedBox(height: ResponsiveUtils.getResponsiveHeight(context, 0.04)),
              
              // Feature Cards
              Expanded(
                child: GridView.count(
                  crossAxisCount: ResponsiveUtils.isMobile(context) ? 2 : 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _buildFeatureCard(
                      context,
                      icon: Icons.dashboard,
                      title: l10n.dashboard,
                      subtitle: l10n.dashboardDescription,
                      onTap: () {
                        // Navigate to dashboard
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.settings,
                      title: l10n.settings,
                      subtitle: l10n.settingsDescription,
                      onTap: () {
                        // Navigate to settings
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.person,
                      title: l10n.profile,
                      subtitle: l10n.profileDescription,
                      onTap: () {
                        // Navigate to profile
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      icon: Icons.help,
                      title: l10n.help,
                      subtitle: l10n.helpDescription,
                      onTap: () {
                        // Navigate to help
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ResponsiveCard(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 48,
            color: AppColors.primary,
          ),
          SizedBox(height: ResponsiveUtils.getResponsiveHeight(context, 0.01)),
          Text(
            title,
            style: AppTextStyles.headline4,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: ResponsiveUtils.getResponsiveHeight(context, 0.005)),
          Text(
            subtitle,
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(authNotifierProvider.notifier).logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
  }
}
