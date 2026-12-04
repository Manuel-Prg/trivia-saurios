import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/game_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/chrome.dart';
import '../widgets/decorations.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = sc(context, 1);
    return Scaffold(
      body: OceanBackground(
        child: Stack(
          children: [
            Column(
              children: [
                const AppNavBar(),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        vertical: 24 * s,
                        horizontal: 32 * s,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 1080 * s),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const _FanCardLogo(),
                            SizedBox(height: 68 * s),
                            ConstrainedBox(
                              constraints: BoxConstraints(maxWidth: 760 * s),
                              child: Text(
                                'Viaja millones de años atrás y pon a prueba tus conocimientos sobre los gigantes que dominaron el mar mientras Pangea se partía en pedazos.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20 * s,
                                  height: 1.5,
                                  color: AppColors.foam.withValues(alpha: 0.85),
                                ),
                              ),
                            ),
                            SizedBox(height: 22 * s),
                            SizedBox(height: 34 * s),
                            GlossyButton(
                              label: '¡COMENZAR!',
                              icon: Icons.play_arrow_rounded,
                              fontSize: 26,
                              onPressed: () => ref
                                  .read(screenControllerProvider.notifier)
                                  .openGame(),
                            ),
                            SizedBox(height: 36 * s),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const AppFooter(),
              ],
            ),
            Positioned(
              right: 18 * s,
              bottom: 72 * s,
              child: IconButton(
                tooltip: 'Acerca de / Créditos',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.3),
                  hoverColor: AppColors.teal.withValues(alpha: 0.2),
                ),
                icon: Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.foam.withValues(alpha: 0.6),
                  size: 22 * s,
                ),
                onPressed: () => ref
                    .read(screenControllerProvider.notifier)
                    .openAbout(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FanCardLogo extends StatelessWidget {
  const _FanCardLogo();

  static const _fanColors = [
    AppColors.coral,
    AppColors.skyBlue,
    AppColors.teal,
    AppColors.gold,
    AppColors.moss,
  ];

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        for (var i = 0; i < _fanColors.length; i++)
          Transform.rotate(
            angle: (-24 + i * 12) * pi / 180,
            child: Container(
              width: 74 * s,
              height: 104 * s,
              margin: EdgeInsets.only(bottom: 46 * s),
              decoration: BoxDecoration(
                color: _fanColors[i],
                borderRadius: BorderRadius.circular(10 * s),
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.25),
                  width: 2,
                ),
                boxShadow: AppGlows.card(s),
              ),
              child: Center(
                child: Text(
                  ['🦖', '🦕', '🐙', '🦈', '🐢'][i],
                  style: TextStyle(fontSize: 30 * s),
                ),
              ),
            ),
          ),
        Transform.translate(offset: Offset(0, 52 * s), child: _TiltedBanner()),
      ],
    );
  }
}

class _TiltedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return Transform.rotate(
      angle: -3 * pi / 180,
      child: Transform(
        transform: Matrix4.skewX(-6 * pi / 180),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 44 * s, vertical: 14 * s),
          decoration: BoxDecoration(
            color: AppColors.cream,
            borderRadius: BorderRadius.circular(14 * s),
            border: Border.all(color: AppColors.ink, width: 3 * s),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                offset: Offset(0, 6 * s),
                blurRadius: 18 * s,
              ),
            ],
          ),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'SAURIOS ',
                  style: TextStyle(
                    fontSize: 56 * s,
                    fontWeight: FontWeight.w900,
                    color: AppColors.tealDark,
                    letterSpacing: 4,
                  ),
                ),
                TextSpan(
                  text: 'MARINOS',
                  style: TextStyle(
                    fontSize: 56 * s,
                    fontWeight: FontWeight.w900,
                    color: AppColors.goldDark,
                    letterSpacing: 4,
                    shadows: [
                      Shadow(
                        color: AppColors.ink.withValues(alpha: 0.55),
                        offset: Offset(2.5 * s, 2.5 * s),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 10 * s),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.teal.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.tealLight, size: 18 * s),
          SizedBox(width: 8 * s),
          Text(
            label,
            style: TextStyle(
              color: AppColors.foam.withValues(alpha: 0.85),
              fontSize: 14 * s,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
