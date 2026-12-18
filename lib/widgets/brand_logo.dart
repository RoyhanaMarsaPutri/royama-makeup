import 'package:flutter/material.dart';

/// Logo Royama Beauty (assets/icon/logo_full.png).
/// [ring] menambahkan bingkai putih + bayangan lembut di sekeliling logo.
class BrandLogo extends StatelessWidget {
  final double size;
  final bool ring;
  const BrandLogo({super.key, this.size = 40, this.ring = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final logo = ClipOval(
      child: Image.asset(
        'assets/icon/logo_full.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (c, e, s) => Container(
          width: size,
          height: size,
          color: cs.primaryContainer,
          child: Icon(Icons.face_retouching_natural,
              size: size * .6, color: cs.primary),
        ),
      ),
    );
    if (!ring) return logo;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: cs.primary.withAlpha(60),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: logo,
    );
  }
}
