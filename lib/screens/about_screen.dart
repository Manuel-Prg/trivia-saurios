import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/game_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/decorations.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = sc(context, 1);
    return Scaffold(
      body: OceanBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar with back button
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24 * s,
                  vertical: 16 * s,
                ),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Volver al inicio',
                      icon: Icon(Icons.arrow_back_rounded, size: 28 * s),
                      onPressed: () =>
                          ref.read(screenControllerProvider.notifier).goHome(),
                    ),
                    SizedBox(width: 12 * s),
                    Text(
                      'ACERCA DE',
                      style: TextStyle(
                        color: AppColors.foam,
                        fontSize: 20 * s,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 32 * s,
                      vertical: 24 * s,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 800 * s),
                      child: Container(
                        padding: EdgeInsets.all(36 * s),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(28 * s),
                          border: Border.all(
                            color: AppColors.teal.withValues(alpha: 0.25),
                            width: 2 * s,
                          ),
                          boxShadow: AppGlows.tealGlow(s, alpha: 0.15),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'CASA UNIVERSITARIA DEL AGUA',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.gold,
                                fontSize: 26 * s,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 12 * s),
                            Text(
                              'Un espacio dedicado a la divulgación científica y la preservación del conocimiento sobre la historia geológica y de los recursos hídricos.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.foam.withValues(alpha: 0.85),
                                fontSize: 16 * s,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 36 * s),
                            // Institutional Logos Row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _LogoBox(
                                  asset: 'assets/iconos/logo-agua.webp',
                                  height: 90 * s,
                                ),
                                SizedBox(width: 48 * s),
                                _LogoBox(
                                  asset: 'assets/iconos/ujat-logo-blanco.webp',
                                  height: 90 * s,
                                ),
                              ],
                            ),
                            SizedBox(height: 40 * s),
                            // Divider
                            Container(
                              height: 1.5 * s,
                              width: 200 * s,
                              color: AppColors.teal.withValues(alpha: 0.3),
                            ),
                            SizedBox(height: 40 * s),
                            // Developer Section
                            Text(
                              'DESARROLLADO POR',
                              style: TextStyle(
                                color: AppColors.sand,
                                fontSize: 13 * s,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 3,
                              ),
                            ),
                            SizedBox(height: 16 * s),
                            _LogoBox(
                              asset: 'assets/iconos/icono_bg.png',
                              height: 64 * s,
                            ),
                            SizedBox(height: 10 * s),
                            Text(
                              'Future Devs',
                              style: TextStyle(
                                color: AppColors.cream,
                                fontSize: 18 * s,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(height: 6 * s),
                            Text(
                              'Innovación y desarrollo tecnológico para el mañana',
                              style: TextStyle(
                                color: AppColors.foam.withValues(alpha: 0.65),
                                fontSize: 12 * s,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoBox extends StatelessWidget {
  const _LogoBox({required this.asset, required this.height});

  final String asset;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      height: height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
  }
}
