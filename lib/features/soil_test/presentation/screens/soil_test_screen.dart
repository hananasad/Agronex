import 'package:flutter/material.dart';

import '../../../../core/constants/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/validators.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../../auth/presentation/widgets/field_error_text.dart';
import '../../../farm/data/models/farm_profile.dart';
import '../../data/models/soil_test_record.dart';
import '../widgets/soil_parameter_card.dart';

/// Soil Test screen (UI reference page 4).
///
/// Supports manual laboratory entry for pH, N, P, K (prominent) and optional
/// Moisture, Temperature, EC (expandable). Smart Soil Analyzer scanning is
/// kept visible as a Phase 11 coming-soon option.
class SoilTestScreen extends StatefulWidget {
  const SoilTestScreen({super.key});

  @override
  State<SoilTestScreen> createState() => _SoilTestScreenState();
}

class _SoilTestScreenState extends State<SoilTestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phController = TextEditingController(text: '6.5');
  final _nitrogenController = TextEditingController(text: '50');
  final _phosphorusController = TextEditingController(text: '20');
  final _potassiumController = TextEditingController(text: '80');
  final _moistureController = TextEditingController();
  final _temperatureController = TextEditingController();
  final _ecController = TextEditingController();

  @override
  void dispose() {
    _phController.dispose();
    _nitrogenController.dispose();
    _phosphorusController.dispose();
    _potassiumController.dispose();
    _moistureController.dispose();
    _temperatureController.dispose();
    _ecController.dispose();
    super.dispose();
  }

  double? _parseOptional(TextEditingController c) {
    final text = c.text.trim();
    return text.isEmpty ? null : double.parse(text);
  }

  void _analyzeSoil() {
    if (!_formKey.currentState!.validate()) return;

    final farm = FarmMemoryStore.currentProfile ?? FarmProfile.sample;
    final record = SoilTestRecord(
      id: 'manual-${DateTime.now().microsecondsSinceEpoch}',
      farmName: farm.farmName,
      district: farm.district,
      source: SoilDataSource.manualLab,
      createdAt: DateTime.now(),
      ph: double.parse(_phController.text.trim()),
      nitrogen: double.parse(_nitrogenController.text.trim()),
      phosphorus: double.parse(_phosphorusController.text.trim()),
      potassium: double.parse(_potassiumController.text.trim()),
      moisture: _parseOptional(_moistureController),
      temperature: _parseOptional(_temperatureController),
      ec: _parseOptional(_ecController),
    );

    Navigator.of(context).pushNamed(AppRoutes.soilReport, arguments: record);
  }

  void _showSensorComingSoon() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.sensorComingSoonMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _SoilTestTopBar(onInfoTap: _showSensorComingSoon),
            Expanded(
              child: SingleChildScrollView(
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
                      _SoilTestBanner(
                        tag: en.precisionAgronomyTag,
                        title: en.diagnosticLabParameters,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        en.enterSoilManually,
                        style: AppTypography.latin(
                          size: 16,
                          weight: FontWeight.w700,
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          ur.enterSoilManually,
                          textDirection: TextDirection.rtl,
                          style: AppTypography.urdu(
                            size: 14,
                            weight: FontWeight.w500,
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SoilParameterCard(
                        icon: Icons.science_outlined,
                        iconColor: AppColors.primaryDark,
                        labelEnglish: en.soilPhFieldLabel,
                        labelUrdu: ur.soilPhFieldLabel,
                        controller: _phController,
                        hint: '6.5',
                        validator: (v) =>
                            fieldErrorText(l10n, Validators.soilPh(v)),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SoilParameterCard(
                        icon: Icons.water_drop_outlined,
                        iconColor: AppColors.primary,
                        labelEnglish: en.nitrogenFieldLabel,
                        labelUrdu: ur.nitrogenFieldLabel,
                        controller: _nitrogenController,
                        hint: '50',
                        unit: 'ppm',
                        validator: (v) =>
                            fieldErrorText(l10n, Validators.soilNutrient(v)),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SoilParameterCard(
                        icon: Icons.grain_rounded,
                        iconColor: AppColors.amberIcon,
                        labelEnglish: en.phosphorusFieldLabel,
                        labelUrdu: ur.phosphorusFieldLabel,
                        controller: _phosphorusController,
                        hint: '20',
                        unit: 'ppm',
                        validator: (v) =>
                            fieldErrorText(l10n, Validators.soilNutrient(v)),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SoilParameterCard(
                        icon: Icons.eco_outlined,
                        iconColor: AppColors.primaryDark,
                        labelEnglish: en.potassiumFieldLabel,
                        labelUrdu: ur.potassiumFieldLabel,
                        controller: _potassiumController,
                        hint: '80',
                        unit: 'ppm',
                        validator: (v) =>
                            fieldErrorText(l10n, Validators.soilNutrient(v)),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _OptionalSensorSection(
                        title: l10n.additionalSensorParams,
                        children: [
                          SoilParameterCard(
                            icon: Icons.opacity_outlined,
                            iconColor: AppColors.primary,
                            labelEnglish: en.moistureFieldLabel,
                            labelUrdu: ur.moistureFieldLabel,
                            controller: _moistureController,
                            hint: l10n.optionalHint,
                            unit: '%',
                            validator: (v) => fieldErrorText(
                              l10n,
                              Validators.optionalMoisture(v),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          SoilParameterCard(
                            icon: Icons.thermostat_outlined,
                            iconColor: AppColors.amberIcon,
                            labelEnglish: en.temperatureFieldLabel,
                            labelUrdu: ur.temperatureFieldLabel,
                            controller: _temperatureController,
                            hint: l10n.optionalHint,
                            unit: '°C',
                            validator: (v) => fieldErrorText(
                              l10n,
                              Validators.optionalTemperature(v),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          SoilParameterCard(
                            icon: Icons.bolt_outlined,
                            iconColor: AppColors.primaryDark,
                            labelEnglish: en.ecFieldLabel,
                            labelUrdu: ur.ecFieldLabel,
                            controller: _ecController,
                            hint: l10n.optionalHint,
                            unit: 'mS',
                            textInputAction: TextInputAction.done,
                            validator: (v) =>
                                fieldErrorText(l10n, Validators.optionalEc(v)),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _FertileRangeReferenceCard(
                        english: en.standardFertileRange,
                        urdu: ur.standardFertileRange,
                        badge: en.soilPhStatusOptimal,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      BilingualPrimaryButton(
                        english: en.analyzeSoilAction,
                        urdu: ur.analyzeSoilAction,
                        onPressed: _analyzeSoil,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Center(
                        child: TextButton.icon(
                          onPressed: _showSensorComingSoon,
                          icon: const Icon(
                            Icons.camera_alt_outlined,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                          label: Text(
                            l10n.scanSensorStickAction,
                            style: AppTypography.latin(
                              size: 13,
                              weight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoilTestTopBar extends StatelessWidget {
  const _SoilTestTopBar({required this.onInfoTap});

  final VoidCallback onInfoTap;

  @override
  Widget build(BuildContext context) {
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, size: 22),
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  en.soilTestTitle,
                  style: AppTypography.latin(size: 17, weight: FontWeight.w800),
                ),
                Text(
                  ur.soilTestTitle,
                  textDirection: TextDirection.rtl,
                  style: AppTypography.urdu(
                    size: 12.5,
                    weight: FontWeight.w600,
                    color: AppColors.primary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onInfoTap,
            icon: const Icon(
              Icons.info_outline,
              size: 22,
              color: AppColors.textPrimary,
            ),
            tooltip: 'Info',
          ),
          const CircleAvatar(
            radius: 17,
            backgroundColor: AppColors.softGreen,
            backgroundImage: AssetImage('assets/images/login_hero.jpg'),
          ),
        ],
      ),
    );
  }
}

class _SoilTestBanner extends StatelessWidget {
  const _SoilTestBanner({required this.tag, required this.title});

  final String tag;
  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 152,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/soil_test_banner.jpg',
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x11000000), Color(0x99000000)],
                ),
              ),
            ),
            Positioned(
              left: AppSpacing.md,
              right: AppSpacing.md,
              bottom: AppSpacing.md,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.biotech_outlined,
                        size: 15,
                        color: AppColors.onHeroAccent,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        tag,
                        style: AppTypography.latin(
                          size: 11,
                          weight: FontWeight.w700,
                          color: AppColors.onHeroAccent,
                          letterSpacing: 0.7,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: AppTypography.latin(
                      size: 17,
                      weight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionalSensorSection extends StatelessWidget {
  const _OptionalSensorSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          childrenPadding: const EdgeInsets.fromLTRB(
            AppSpacing.sm,
            0,
            AppSpacing.sm,
            AppSpacing.md,
          ),
          leading: const Icon(Icons.tune_rounded, color: AppColors.primaryDark),
          title: Text(
            title,
            style: AppTypography.latin(size: 13.5, weight: FontWeight.w700),
          ),
          children: children,
        ),
      ),
    );
  }
}

class _FertileRangeReferenceCard extends StatelessWidget {
  const _FertileRangeReferenceCard({
    required this.english,
    required this.urdu,
    required this.badge,
  });

  final String english;
  final String urdu;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.verified_outlined,
            size: 20,
            color: AppColors.primaryDark,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  english,
                  style: AppTypography.latin(
                    size: 13.5,
                    weight: FontWeight.w700,
                  ),
                ),
                Text(
                  urdu,
                  textDirection: TextDirection.rtl,
                  style: AppTypography.urdu(
                    size: 12,
                    weight: FontWeight.w500,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.healthyBadge,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              badge,
              style: AppTypography.latin(
                size: 12,
                weight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
