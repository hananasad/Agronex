import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/locale_scope.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/validators.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../../../shared/widgets/inputs/language_toggle.dart';
import '../../../../shared/widgets/layout/agronex_top_bar.dart';
import '../../../auth/presentation/widgets/field_error_text.dart';
import '../../data/models/farm_profile.dart';
import '../widgets/farm_banner_card.dart';
import '../widgets/farm_input_card.dart';

/// Farm Setup screen (UI reference page 2).
///
/// Can be used standalone (initial onboarding route) or embedded inside the
/// bottom-navigation shell's Farm tab.
class FarmSetupScreen extends StatefulWidget {
  const FarmSetupScreen({super.key, this.embeddedInShell = false});

  final bool embeddedInShell;

  @override
  State<FarmSetupScreen> createState() => _FarmSetupScreenState();
}

class _FarmSetupScreenState extends State<FarmSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _farmNameController;
  late final TextEditingController _villageController;
  late final TextEditingController _districtController;
  late final TextEditingController _areaController;
  String _areaUnit = 'Acres';

  static const List<String> _units = ['Acres', 'Kanals', 'Hectares'];

  @override
  void initState() {
    super.initState();
    final existing = FarmMemoryStore.currentProfile ?? FarmProfile.sample;
    _farmNameController = TextEditingController(text: existing.farmName);
    _villageController = TextEditingController(text: existing.village);
    _districtController = TextEditingController(text: existing.district);
    _areaController = TextEditingController(
      text: existing.area == existing.area.roundToDouble()
          ? existing.area.toInt().toString()
          : existing.area.toString(),
    );
    _areaUnit = _units.contains(existing.areaUnit)
        ? existing.areaUnit
        : 'Acres';
  }

  @override
  void dispose() {
    _farmNameController.dispose();
    _villageController.dispose();
    _districtController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final langCode = LocaleScope.of(context).locale.languageCode;
    final profile = FarmProfile(
      farmerName: FarmProfile.sample.farmerName,
      farmName: _farmNameController.text.trim(),
      village: _villageController.text.trim(),
      district: _districtController.text.trim(),
      area: double.parse(_areaController.text.trim()),
      areaUnit: _areaUnit,
      languageCode: langCode,
    );
    FarmMemoryStore.save(profile);

    if (widget.embeddedInShell) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.offlineSecurityNote)));
      return;
    }

    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    final body = SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HeaderRow(
              showBack:
                  !widget.embeddedInShell && Navigator.of(context).canPop(),
            ),
            const SizedBox(height: AppSpacing.md),
            FarmBannerCard(
              locationLabel:
                  '${_districtController.text.trim().isEmpty ? 'Punjab' : _districtController.text.trim()} Farmland',
              gpsLabel: l10n.gpsActive,
            ),
            const SizedBox(height: AppSpacing.md),
            FarmInputCard(
              icon: Icons.home_work_outlined,
              labelEnglish: en.farmNameLabel,
              labelUrdu: ur.farmNameLabel,
              controller: _farmNameController,
              hint: l10n.farmNameHint,
              validator: (v) => fieldErrorText(
                l10n,
                Validators.requiredField(v, FieldError.farmNameRequired),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FarmInputCard(
              icon: Icons.location_on_outlined,
              labelEnglish: en.villageLabel,
              labelUrdu: ur.villageLabel,
              controller: _villageController,
              hint: l10n.villageHint,
              validator: (v) => fieldErrorText(
                l10n,
                Validators.requiredField(v, FieldError.villageRequired),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FarmInputCard(
              icon: Icons.explore_outlined,
              labelEnglish: en.districtLabel,
              labelUrdu: ur.districtLabel,
              controller: _districtController,
              hint: l10n.districtHint,
              trailing: const Icon(
                Icons.edit_outlined,
                size: 18,
                color: AppColors.textSecondary,
              ),
              validator: (v) => fieldErrorText(
                l10n,
                Validators.requiredField(v, FieldError.districtRequired),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FarmInputCard(
              icon: Icons.square_foot_outlined,
              labelEnglish: en.farmAreaLabel,
              labelUrdu: ur.farmAreaLabel,
              controller: _areaController,
              hint: l10n.farmAreaHint,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.done,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              trailing: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _areaUnit,
                  isDense: true,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondary,
                  ),
                  style: AppTypography.latin(
                    size: 14,
                    weight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  items: _units
                      .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _areaUnit = value);
                  },
                ),
              ),
              validator: (v) => fieldErrorText(l10n, Validators.farmArea(v)),
            ),
            const SizedBox(height: AppSpacing.md),
            _PreferredLanguageCard(),
            const SizedBox(height: AppSpacing.lg),
            BilingualPrimaryButton(
              english: en.continueAction,
              urdu: ur.continueAction,
              onPressed: _submit,
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.offlineSecurityNote,
                    textAlign: TextAlign.center,
                    style: AppTypography.latin(
                      size: 12,
                      weight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (widget.embeddedInShell) {
      return body;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            AgronexTopBar(subtitle: l10n.farmSetupTitle),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.showBack});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Row(
      children: [
        if (showBack)
          Material(
            color: AppColors.surface,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.of(context).pop(),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Icon(Icons.arrow_back, size: 20),
              ),
            ),
          )
        else
          const SizedBox(width: 40),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            children: [
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        en.farmSetupTitle,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.latin(
                          size: 19,
                          weight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        ur.farmSetupTitle,
                        textDirection: TextDirection.rtl,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.urdu(
                          size: 16,
                          weight: FontWeight.w600,
                          color: AppColors.primaryDark,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${en.farmSetupSubtitle} • ${ur.farmSetupSubtitle}',
                textAlign: TextAlign.center,
                style: AppTypography.latin(
                  size: 11.5,
                  weight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: AppColors.softGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.eco_outlined,
            size: 20,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}

class _PreferredLanguageCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.translate,
                      size: 18,
                      color: AppColors.primaryDark,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        en.preferredLanguage,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.latin(
                          size: 14,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  ur.preferredLanguage,
                  textDirection: TextDirection.rtl,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.urdu(
                    size: 14,
                    weight: FontWeight.w600,
                    color: AppColors.primary,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Center(child: LanguageToggle()),
        ],
      ),
    );
  }
}
