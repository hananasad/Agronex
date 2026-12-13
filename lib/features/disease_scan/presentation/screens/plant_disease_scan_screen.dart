import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../data/models/disease_scan_result.dart';
import '../widgets/scan_viewfinder_card.dart';
import '../widgets/scanning_tips_card.dart';

typedef PickPlantImageFn = Future<XFile?> Function(ImageSource source);
typedef RetrieveLostPlantImageFn = Future<XFile?> Function();

/// Plant Disease Scan screen (UI reference page 6) with real camera & gallery
/// integration via [ImagePicker].
class PlantDiseaseScanScreen extends StatefulWidget {
  const PlantDiseaseScanScreen({
    super.key,
    this.pickImage,
    this.retrieveLostImage,
  });

  final PickPlantImageFn? pickImage;
  final RetrieveLostPlantImageFn? retrieveLostImage;

  @override
  State<PlantDiseaseScanScreen> createState() => _PlantDiseaseScanScreenState();
}

class _PlantDiseaseScanScreenState extends State<PlantDiseaseScanScreen> {
  final ImagePicker _picker = ImagePicker();

  Uint8List? _selectedBytes;
  String? _selectedPath;
  bool _isPicking = false;

  @override
  void initState() {
    super.initState();
    _recoverLostImage();
  }

  Future<void> _recoverLostImage() async {
    try {
      final XFile? lostFile;
      if (widget.retrieveLostImage != null) {
        lostFile = await widget.retrieveLostImage!();
      } else {
        final response = await _picker.retrieveLostData();
        lostFile = response.isEmpty ? null : response.file;
      }
      if (lostFile == null || !mounted) return;
      final bytes = await lostFile.readAsBytes();
      if (!mounted) return;
      setState(() {
        _selectedPath = lostFile!.path;
        _selectedBytes = bytes;
      });
    } catch (_) {
      // Ignore lost-data recovery errors on unsupported platforms/tests.
    }
  }

  Future<void> _handlePick(ImageSource source) async {
    if (_isPicking) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _isPicking = true);

    try {
      final file = widget.pickImage != null
          ? await widget.pickImage!(source)
          : await _picker.pickImage(
              source: source,
              imageQuality: 85,
              maxWidth: 1600,
            );

      if (!mounted) return;
      if (file == null) {
        _showSnackBar(l10n.scanCancelledMessage);
        return;
      }

      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _selectedPath = file.path;
        _selectedBytes = bytes;
      });
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.cameraUnavailableMessage);
    } finally {
      if (mounted) {
        setState(() => _isPicking = false);
      }
    }
  }

  void _continueToResult() {
    final result = DiseaseScanResult(
      scanId: 'AG-8092',
      imagePath: _selectedPath,
      imageBytes: _selectedBytes,
      confidence: 0.92,
    );
    Navigator.of(context).pushNamed(AppRoutes.diseaseResult, arguments: result);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasImage = _selectedBytes != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _ScanTopBar(
              title: l10n.plantDiseaseScanTitle,
              onInfoTap: () => _showSnackBar(l10n.plantScanInfoMessage),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.aiOpticalDiagnostic,
                            style: AppTypography.localized(
                              context,
                              size: 13.5,
                              weight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: AppColors.softMint,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.flash_on_rounded,
                            size: 18,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm + 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.field,
                        borderRadius: BorderRadius.circular(AppRadius.field),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.wb_sunny_outlined,
                            size: 18,
                            color: AppColors.primaryDark,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              l10n.goodLightingRecommended,
                              style: AppTypography.localized(
                                context,
                                size: 12.5,
                                weight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ScanViewfinderCard(
                      imageBytes: _selectedBytes,
                      isPicking: _isPicking,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      l10n.uploadOrCapturePrompt,
                      textAlign: TextAlign.center,
                      style: AppTypography.localized(
                        context,
                        size: 17,
                        weight: FontWeight.w800,
                        height:
                            Localizations.localeOf(context).languageCode == 'ur'
                            ? 1.85
                            : 1.4,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 15,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            l10n.demoScanSubtitle,
                            textAlign: TextAlign.center,
                            style: AppTypography.localized(
                              context,
                              size: 12,
                              weight: FontWeight.w600,
                              color: AppColors.textSecondary,
                              height:
                                  Localizations.localeOf(context)
                                          .languageCode ==
                                      'ur'
                                  ? 1.85
                                  : 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (hasImage) ...[
                      BilingualPrimaryButton(
                        label: l10n.analyzeLeafAction,
                        onPressed: _isPicking ? null : _continueToResult,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: _SecondaryActionTile(
                              icon: Icons.camera_alt_outlined,
                              label: l10n.retakeAction,
                              onTap: _isPicking
                                  ? null
                                  : () => _handlePick(ImageSource.camera),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _SecondaryActionTile(
                              icon: Icons.photo_library_outlined,
                              label: l10n.chooseAnotherAction,
                              onTap: _isPicking
                                  ? null
                                  : () => _handlePick(ImageSource.gallery),
                            ),
                          ),
                        ],
                      ),
                    ] else
                      Row(
                        children: [
                          Expanded(
                            child: _UploadButton(
                              label: l10n.uploadAction,
                              onTap: _isPicking
                                  ? null
                                  : () => _handlePick(ImageSource.gallery),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _CaptureButton(
                              label: l10n.captureAction,
                              onTap: _isPicking
                                  ? null
                                  : () => _handlePick(ImageSource.camera),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: AppSpacing.lg),
                    const ScanningTipsCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScanTopBar extends StatelessWidget {
  const _ScanTopBar({required this.title, required this.onInfoTap});

  final String title;
  final VoidCallback onInfoTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.localized(
                context,
                size: 16,
                weight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            onPressed: onInfoTap,
            icon: const Icon(
              Icons.info_outline_rounded,
              color: AppColors.textPrimary,
            ),
          ),
          const CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.softGreen,
            backgroundImage: AssetImage('assets/images/login_hero.jpg'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
    );
  }
}

class _UploadButton extends StatelessWidget {
  const _UploadButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.field),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.field),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSizes.control + 4),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.field),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.softMint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.upload_file_rounded,
                  size: 18,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.localized(
                    context,
                    size: 14,
                    weight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CaptureButton extends StatelessWidget {
  const _CaptureButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryDark,
      borderRadius: BorderRadius.circular(AppRadius.field),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.field),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSizes.control + 4),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(32),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  size: 18,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.localized(
                    context,
                    size: 14,
                    weight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecondaryActionTile extends StatelessWidget {
  const _SecondaryActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.field),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.field),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 46),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.field),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: AppColors.primaryDark),
              const SizedBox(width: AppSpacing.xs + 2),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.localized(
                    context,
                    size: 13,
                    weight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
