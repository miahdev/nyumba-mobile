import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Illustration légère « maison / clés » pour l’onboarding Nyumba.
class PropertyHeroIllustration extends StatelessWidget {
  const PropertyHeroIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final s = c.maxWidth.clamp(200.0, 280.0);
        return SizedBox(
          width: s,
          height: s * 0.72,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: s * 0.88,
                height: s * 0.55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      AppColors.brand.withValues(alpha: 0.15),
                      AppColors.purpleLight,
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                child: Icon(
                  Icons.home_rounded,
                  size: s * 0.52,
                  color: AppColors.brand,
                  shadows: [
                    BoxShadow(
                      color: AppColors.brand.withValues(alpha: 0.35),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: s * 0.06,
                top: s * 0.08,
                child: Icon(
                  Icons.vpn_key_rounded,
                  size: s * 0.22,
                  color: AppColors.title.withValues(alpha: 0.85),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
