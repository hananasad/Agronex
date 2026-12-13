import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';

/// Rounded farmer photo with the welcome text on top, as in the reference.
class AuthHero extends StatelessWidget {
  const AuthHero({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    const shadow = Shadow(color: Color(0x66000000), blurRadius: 6);

    return SizedBox(
      height: AppSizes.heroHeight,
      child: ClipPath(
        clipper: const _HeroClipper(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/login_hero.jpg',
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.35),
              excludeFromSemantics: true,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x00000000),
                    Color(0x00000000),
                    Color(0x66000000),
                  ],
                  stops: [0, 0.45, 1],
                ),
              ),
            ),
            Positioned.directional(
              textDirection: Directionality.of(context),
              start: 20,
              end: 20,
              bottom: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.localized(
                      context,
                      size: 24,
                      weight: FontWeight.w800,
                      color: Colors.white,
                      height:
                          Localizations.localeOf(context).languageCode == 'ur'
                          ? 1.85
                          : 1.4,
                    ).copyWith(shadows: const [shadow]),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: AppTypography.localized(
                      context,
                      size: 15,
                      weight: FontWeight.w600,
                      color: AppColors.onHeroAccent,
                      height:
                          Localizations.localeOf(context).languageCode == 'ur'
                          ? 1.85
                          : 1.4,
                    ).copyWith(shadows: const [shadow]),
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

/// Rounded corners with a gently curved bottom edge (bulging downwards).
class _HeroClipper extends CustomClipper<Path> {
  const _HeroClipper();

  @override
  Path getClip(Size size) {
    const r = AppRadius.hero;
    const edge = 16.0;
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(0, r)
      ..arcToPoint(const Offset(r, 0), radius: const Radius.circular(r))
      ..lineTo(w - r, 0)
      ..arcToPoint(Offset(w, r), radius: const Radius.circular(r))
      ..lineTo(w, h - edge - r)
      ..quadraticBezierTo(w, h - edge, w - r, h - edge)
      ..quadraticBezierTo(w / 2, h + edge, r, h - edge)
      ..quadraticBezierTo(0, h - edge, 0, h - edge - r)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
