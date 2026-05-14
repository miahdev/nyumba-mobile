import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'auth_widgets.dart' show GoogleGMark;

/// Apple + Google uniquement (maquette : deux boutons côte à côte).
class NyumbaSocialRow extends StatelessWidget {
  const NyumbaSocialRow({
    super.key,
    this.onGoogle,
    this.onApple,
  });

  final VoidCallback? onGoogle;
  final VoidCallback? onApple;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RoundSocial(
            onTap: onApple,
            child: const Icon(Icons.apple, size: 28, color: AppColors.title),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _RoundSocial(
            onTap: onGoogle,
            child: const GoogleGMark(size: 24),
          ),
        ),
      ],
    );
  }
}

class _RoundSocial extends StatelessWidget {
  const _RoundSocial({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      elevation: 1,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          height: 54,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border.withValues(alpha: 0.9)),
          ),
          child: child,
        ),
      ),
    );
  }
}
