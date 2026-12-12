import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';

/// Rounded floating chat input bar with mic, text field, camera, and send
/// button (UI reference page 8).
class ChatInputBar extends StatelessWidget {
  const ChatInputBar({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onMicTap,
    required this.onCameraTap,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMicTap;
  final VoidCallback onCameraTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12191C19),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onMicTap,
            tooltip: l10n.voiceInputTooltip,
            icon: const Icon(
              Icons.mic_none_rounded,
              color: AppColors.textSecondary,
              size: 22,
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              style: AppTypography.localized(
                context,
                size: 14,
                weight: FontWeight.w500,
                height: 1.4,
              ),
              decoration: InputDecoration(
                hintText: l10n.typeQuestionHint,
                hintStyle: AppTypography.localized(
                  context,
                  size: 13.5,
                  weight: FontWeight.w400,
                  color: AppColors.textHint,
                  height: 1.4,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onCameraTap,
            tooltip: l10n.cameraInputTooltip,
            icon: const Icon(
              Icons.camera_alt_outlined,
              color: AppColors.textSecondary,
              size: 21,
            ),
          ),
          Material(
            color: AppColors.primaryDark,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onSend,
              child: Tooltip(
                message: l10n.sendMessageTooltip,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    Icons.send_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
