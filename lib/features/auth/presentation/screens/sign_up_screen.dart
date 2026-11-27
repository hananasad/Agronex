import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/utils/validators.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/bilingual.dart';
import '../../../../shared/widgets/buttons/bilingual_primary_button.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../widgets/auth_account_link.dart';
import '../widgets/auth_layout.dart';
import '../widgets/field_error_text.dart';

/// Sign Up screen: Farmer Name, Phone Number and Password.
///
/// The reference PDF does not contain a Sign Up page. This screen reuses the
/// Login design (same hero, card, fields and button) and is waiting for the
/// user's review. It is TEMPORARY in behaviour: no account is created until
/// the backend exists.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.authNotConnected)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return AuthLayout(
      heroTitleEnglish: en.createAccountTitle,
      heroTitleUrdu: ur.createAccountTitle,
      heroSubtitleEnglish: en.welcomeSubtitle,
      heroSubtitleUrdu: ur.welcomeSubtitle,
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              labelEnglish: en.farmerName,
              labelUrdu: ur.farmerName,
              icon: Icons.person,
              hint: l10n.farmerNameHint,
              controller: _nameController,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              textDirection: Directionality.of(context),
              autofillHints: const [AutofillHints.name],
              validator: (v) => fieldErrorText(l10n, Validators.name(v)),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              labelEnglish: en.phoneNumber,
              labelUrdu: ur.phoneNumber,
              icon: Icons.phone,
              prefixText: '+92',
              hint: l10n.phoneHint,
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumberNational],
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
                LengthLimitingTextInputFormatter(12),
              ],
              validator: (v) => fieldErrorText(l10n, Validators.phone(v)),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              labelEnglish: en.password,
              labelUrdu: ur.password,
              icon: Icons.lock,
              hint: '••••••••',
              controller: _passwordController,
              obscureText: _hidePassword,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.newPassword],
              onFieldSubmitted: (_) => _submit(),
              validator: (v) => fieldErrorText(l10n, Validators.password(v)),
              suffix: IconButton(
                tooltip: _hidePassword ? l10n.showPassword : l10n.hidePassword,
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
                icon: Icon(
                  _hidePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            BilingualPrimaryButton(
              english: en.createAccount,
              urdu: ur.createAccount,
              onPressed: _submit,
            ),
          ],
        ),
      ),
      accountLink: AuthAccountLink(
        question: l10n.haveAccount,
        actionEnglish: en.login,
        actionUrdu: ur.login,
        onTap: () => Navigator.of(context).pop(),
      ),
    );
  }
}
