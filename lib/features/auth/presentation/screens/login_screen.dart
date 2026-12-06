import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_routes.dart';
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

/// Login screen (UI reference page 1): phone number + password.
///
/// TEMPORARY: the backend does not exist yet, so after the inputs are
/// validated the screen only tells the user that sign-in is not connected.
/// It never pretends that a login succeeded.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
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

  void _openSignUp() {
    // TEMPORARY: Navigate directly to Farm Setup until backend auth is added.
    // To restore: push MaterialPageRoute(builder: (_) => const SignUpScreen()).
    Navigator.of(context).pushNamed(AppRoutes.farmSetup);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final en = Bilingual.en;
    final ur = Bilingual.ur;

    return AuthLayout(
      heroTitleEnglish: en.welcomeTitle,
      heroTitleUrdu: ur.welcomeTitle,
      heroSubtitleEnglish: en.welcomeSubtitle,
      heroSubtitleUrdu: ur.welcomeSubtitle,
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
              autofillHints: const [AutofillHints.password],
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
              english: en.login,
              urdu: ur.login,
              onPressed: _submit,
            ),
          ],
        ),
      ),
      accountLink: AuthAccountLink(
        question: l10n.noAccount,
        actionEnglish: en.signUp,
        actionUrdu: ur.signUp,
        onTap: _openSignUp,
      ),
    );
  }
}
