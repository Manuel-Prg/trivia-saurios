import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../providers/game_providers.dart';
import '../theme/app_theme.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return Container(
      height: 78 * s,
      padding: EdgeInsets.symmetric(horizontal: 26 * s),
      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.28)),
      child: CustomPaint(
        foregroundPainter: _DashedLinePainter(
          color: AppColors.gold.withValues(alpha: 0.45),
          gap: 10 * s,
        ),
        child: Row(
          children: [
            const _LogoImage(asset: 'assets/iconos/logoCasaAgua.png'),
            const Spacer(),
            const _LogoImage(asset: 'assets/iconos/ujat-logo-blanco.webp'),
            const Spacer(),
            const _LogoImage(asset: 'assets/iconos/icono_bg.png'),
          ],
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  _DashedLinePainter({required this.color, required this.gap});

  final Color color;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = color;
    var x = 0.0;
    while (x < size.width) {
      final next = (x + gap).clamp(0.0, size.width);
      canvas.drawLine(
        Offset(x, size.height - 1),
        Offset(next, size.height - 1),
        paint,
      );
      x += gap * 2;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.gap != gap;
}

class _LogoImage extends StatelessWidget {
  const _LogoImage({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6 * s),
      child: Image.asset(
        asset,
        height: 58 * s,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
      ),
    );
  }
}

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return Container(
      height: 54 * s,
      padding: EdgeInsets.symmetric(horizontal: 26 * s),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.22),
        border: Border(
          top: BorderSide(color: AppColors.amber.withValues(alpha: 0.25)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '© ${DateTime.now().year} $kOrganizationName. Todos los derechos reservados.',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.foam.withValues(alpha: 0.75),
                fontSize: 13 * s,
              ),
            ),
          ),
          SizedBox(width: 16 * s),
          Flexible(
            child: Text(
              kFooterTagline,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.sand.withValues(alpha: 0.75),
                fontSize: 13 * s,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
