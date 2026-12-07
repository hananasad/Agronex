import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/app_localizations.dart';

/// Shared top app bar for Farm Setup, Home Dashboard, and Soil Report.
///
/// Displays only the active language and exposes [onProfileTap] on the
/// top-right avatar for the Dashboard profile menu.
class AgronexTopBar extends StatelessWidget {
  const AgronexTopBar({
    super.key,
    required this.subtitle,
    this.onNotificationTap,
    this.onProfileTap,
  });

  final String subtitle;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.cardBorder, width: 1),
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.appName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.localized(
                    context,
                    size: 18,
                    weight: FontWeight.w800,
                    color: AppColors.primaryDark,
                    height: 1.4,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.localized(
                    context,
                    size: 12,
                    weight: FontWeight.w500,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onNotificationTap,
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.textPrimary,
              size: 24,
            ),
            tooltip: 'Notifications',
          ),
          Semantics(
            button: onProfileTap != null,
            label: l10n.profileMenuTitle,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onProfileTap,
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.softGreen,
                backgroundImage: AssetImage('assets/images/login_hero.jpg'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
