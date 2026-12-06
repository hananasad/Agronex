import 'package:flutter/material.dart';

import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_typography.dart';
import '../../features/dashboard/presentation/screens/home_dashboard_screen.dart';
import '../../features/farm/presentation/screens/farm_setup_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/bilingual.dart';
import '../../shared/widgets/layout/agronex_top_bar.dart';

/// Main bottom-navigation shell hosting Home, Farm, History, and AI tabs.
///
/// In Phase 3, Home and Farm are implemented; History and AI show simple
/// coming-soon placeholders until Phases 4 and 10.
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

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
                  title: '${en.askAgriAiTitle} • ${ur.askAgriAiTitle}',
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
                  english: en.navHome,
                  urdu: ur.navHome,
                  selected: _index == 0,
                  onTap: () => setState(() => _index = 0),
                ),
                _NavTab(
                  icon: Icons.agriculture_outlined,
                  activeIcon: Icons.agriculture_rounded,
                  english: en.navFarm,
                  urdu: ur.navFarm,
                  selected: _index == 1,
                  onTap: () => setState(() => _index = 1),
                ),
                _NavTab(
                  icon: Icons.history_rounded,
                  activeIcon: Icons.history_rounded,
                  english: en.navHistory,
                  urdu: ur.navHistory,
                  selected: _index == 2,
                  onTap: () => setState(() => _index = 2),
                ),
                _NavTab(
                  icon: Icons.psychology_outlined,
                  activeIcon: Icons.psychology_rounded,
                  english: en.navAi,
                  urdu: ur.navAi,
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
    required this.english,
    required this.urdu,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String english;
  final String urdu;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    english,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.latin(
                      size: 11.5,
                      weight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: color,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    urdu,
                    textDirection: TextDirection.rtl,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.urdu(
                      size: 11,
                      weight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: color,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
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
              style: AppTypography.latin(size: 18, weight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.latin(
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
