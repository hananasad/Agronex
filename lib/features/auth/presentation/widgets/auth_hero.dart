import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';

/// Rounded farmer photo with the welcome text on top, as in the reference.
/// Heights and text positions follow the 390 dp wide reference screen.
class AuthHero extends StatelessWidget {
  const AuthHero({
    super.key,
    required this.titleEnglish,
    required this.titleUrdu,
    required this.subtitleEnglish,
    required this.subtitleUrdu,
  });

  final String titleEnglish;
  final String titleUrdu;
  final String subtitleEnglish;
  final String subtitleUrdu;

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
            // Left/right here are physical, so the reference layout is kept
            // even when the app is shown in Urdu.
            Positioned(
              left: 20,
              right: 20,
              bottom: 22,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titleEnglish,
                      style: AppTypography.latin(
                        size: 24,
                        weight: FontWeight.w800,
                        color: Colors.white,
                      ).copyWith(shadows: const [shadow]),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        titleUrdu,
                        textDirection: TextDirection.rtl,
                        style: AppTypography.urdu(
                          size: 20,
                          weight: FontWeight.w600,
                          color: AppColors.onHeroAccent,
                          height: 1.7,
                        ).copyWith(shadows: const [shadow]),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            subtitleEnglish,
                            style: AppTypography.latin(
                              size: 15,
                              weight: FontWeight.w500,
                              color: Colors.white,
                            ).copyWith(shadows: const [shadow]),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            subtitleUrdu,
                            textAlign: TextAlign.end,
                            textDirection: TextDirection.rtl,
                            style: AppTypography.urdu(
                              size: 16,
                              weight: FontWeight.w600,
                              color: Colors.white,
                              height: 1.7,
                            ).copyWith(shadows: const [shadow]),
                          ),
                        ),
                      ],
                    ),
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
