import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_typography.dart';
import '../../features/dashboard/presentation/screens/home_dashboard_screen.dart';
import '../../features/farm/presentation/screens/farm_setup_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/layout/agronex_top_bar.dart';

/// Main bottom-navigation shell hosting Home, Farm, History, and AI tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  void _openProfileMenu() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.card),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage(
                          'assets/images/login_hero.jpg',
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          l10n.profileMenuTitle,
                          style: AppTypography.localized(
                            context,
                            size: 16,
                            weight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.cardBorder),
                ListTile(
                  leading: const Icon(
                    Icons.feedback_outlined,
                    color: AppColors.primaryDark,
                  ),
                  title: Text(
                    l10n.customerFeedbackTitle,
                    style: AppTypography.localized(
                      context,
                      size: 14.5,
                      weight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).pushNamed(AppRoutes.feedback);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.support_agent_outlined,
                    color: AppColors.primaryDark,
                  ),
                  title: Text(
                    l10n.contactUsTitle,
                    style: AppTypography.localized(
                      context,
                      size: 14.5,
                      weight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).pushNamed(AppRoutes.contactUs);
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.language_rounded,
                    color: AppColors.primaryDark,
                  ),
                  title: Text(
                    l10n.changeLanguageTitle,
                    style: AppTypography.localized(
                      context,
                      size: 14.5,
                      weight: FontWeight.w600,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.languageSelection, arguments: true);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final subtitle = switch (_index) {
      0 => l10n.homeDashboardTitle,
      1 => l10n.farmSetupTitle,
      2 => l10n.navHistory,
      _ => l10n.askAgriAiTitle,
    };

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            AgronexTopBar(
              subtitle: subtitle,
              onNotificationTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(l10n.featureComingSoon)),
                  );
              },
              onProfileTap: _openProfileMenu,
            ),
            Expanded(
              child: switch (_index) {
                0 => HomeDashboardScreen(
                  onOpenFarmSetup: () => setState(() => _index = 1),
                  onSoilTest: () async {
                    await Navigator.of(context).pushNamed(AppRoutes.soilTest);
                    if (mounted) setState(() {});
                  },
                ),
                1 => const FarmSetupScreen(embeddedInShell: true),
                2 => HistoryScreen(
                  onRunNewTest: () async {
                    await Navigator.of(context).pushNamed(AppRoutes.soilTest);
                    if (mounted) setState(() {});
                  },
                ),
                _ => _TabPlaceholder(
                  icon: Icons.psychology_outlined,
                  title: l10n.askAgriAiTitle,
                  message: l10n.featureComingSoon,
                ),
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.cardBorder)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Row(
              children: [
                _NavTab(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home_rounded,
                  label: l10n.navHome,
                  selected: _index == 0,
                  onTap: () => setState(() => _index = 0),
                ),
                _NavTab(
                  icon: Icons.agriculture_outlined,
                  activeIcon: Icons.agriculture_rounded,
                  label: l10n.navFarm,
                  selected: _index == 1,
                  onTap: () => setState(() => _index = 1),
                ),
                _NavTab(
                  icon: Icons.history_rounded,
                  activeIcon: Icons.history_rounded,
                  label: l10n.navHistory,
                  selected: _index == 2,
                  onTap: () => setState(() => _index = 2),
                ),
                _NavTab(
                  icon: Icons.psychology_outlined,
                  activeIcon: Icons.psychology_rounded,
                  label: l10n.navAi,
                  selected: _index == 3,
                  onTap: () => setState(() => _index = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primaryDark : AppColors.textSecondary;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(selected ? activeIcon : icon, size: 22, color: color),
            const SizedBox(height: 2),
            Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.localized(
                context,
                size: 12,
                weight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  const _TabPlaceholder({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.softGreen,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: AppColors.primaryDark),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.localized(
                context,
                size: 18,
                weight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.localized(
                context,
                size: 13.5,
                weight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
