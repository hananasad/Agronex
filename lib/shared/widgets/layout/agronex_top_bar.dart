import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../l10n/bilingual.dart';

/// Shared top app bar for Farm Setup (page 2) and Home Dashboard (page 3).
class AgronexTopBar extends StatelessWidget {
  const AgronexTopBar({
    super.key,
    required this.subtitle,
    this.onNotificationTap,
  });

  final String subtitle;
  final VoidCallback? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    final en = Bilingual.en;
    final ur = Bilingual.ur;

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
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          en.appName,
                          style: AppTypography.latin(
                            size: 18,
                            weight: FontWeight.w800,
                            color: AppColors.primaryDark,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          ur.appName,
                          textDirection: TextDirection.rtl,
                          style: AppTypography.urdu(
                            size: 16,
                            weight: FontWeight.w600,
                            color: AppColors.trusted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.latin(
                    size: 12,
                    weight: FontWeight.w500,
                    color: AppColors.textSecondary,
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
          const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.softGreen,
            backgroundImage: AssetImage('assets/images/login_hero.jpg'),
          ),
        ],
      ),
    );
  }
}
