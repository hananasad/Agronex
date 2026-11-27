import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/bilingual.dart';

/// Three quick-action cards: Soil Test, Plant Scan, Ask AgriAI (page 3).
class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({
    super.key,
    required this.onSoilTest,
    required this.onPlantScan,
    required this.onAskAi,
  });

  final VoidCallback onSoilTest;
  final VoidCallback onPlantScan;
  final VoidCallback onAskAi;

  @override
  Widget build(BuildContext context) {
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Row(
      children: [
        Expanded(
          child: _ActionTile(
            icon: Icons.eco_rounded,
            iconBg: AppColors.softMint,
            iconColor: AppColors.primaryDark,
            english: en.soilTestTitle,
            urdu: ur.soilTestTitle,
            onTap: onSoilTest,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _ActionTile(
            icon: Icons.qr_code_scanner_rounded,
            iconBg: AppColors.softMint,
            iconColor: AppColors.primaryDark,
            english: en.plantScanTitle,
            urdu: ur.plantScanTitle,
            onTap: onPlantScan,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _ActionTile(
            icon: Icons.smart_toy_rounded,
            iconBg: AppColors.fieldIconBackground,
            iconColor: AppColors.primaryDark,
            english: en.askAgriAiTitle,
            urdu: ur.askAgriAiTitle,
            onTap: onAskAi,
          ),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.english,
    required this.urdu,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String english;
  final String urdu;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(AppRadius.tile),
                ),
                child: Icon(icon, size: 22, color: iconColor),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                english,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.latin(size: 12.5, weight: FontWeight.w700),
              ),
              Text(
                urdu,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.urdu(
                  size: 12,
                  weight: FontWeight.w600,
                  color: AppColors.primaryDark,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
