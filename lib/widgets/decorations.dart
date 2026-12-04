import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class OceanBackground extends StatelessWidget {
  const OceanBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.deep, AppColors.abyss],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const IgnorePointer(child: CustomPaint(painter: _SeabedPainter())),
          const IgnorePointer(child: BubbleField()),
          child,
        ],
      ),
    );
  }
}

class _SeabedPainter extends CustomPainter {
  const _SeabedPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = (size.width / 1280).clamp(0.85, 3.0).toDouble();
    _paintAmmonite(
      canvas,
      Offset(size.width * 0.87, size.height * 0.24),
      size.width * 0.085,
      scale,
    );
    _paintAmmonite(
      canvas,
      Offset(size.width * 0.09, size.height * 0.72),
      size.width * 0.05,
      scale,
    );
    _paintAmmonite(
      canvas,
      Offset(size.width * 0.17, size.height * 0.3),
      size.width * 0.028,
      scale,
    );
    for (var layer = 0; layer < 3; layer++) {
      _paintWave(canvas, size, layer, scale);
    }
  }

  void _paintAmmonite(
    Canvas canvas,
    Offset center,
    double radius,
    double scale,
  ) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2 * scale
      ..color = AppColors.sand.withValues(alpha: 0.1);
    const turns = 3.2;
    const steps = 120;
    final shell = Path();
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final angle = t * turns * 2 * pi;
      final r = radius * t;
      final point = center + Offset(cos(angle) * r, sin(angle) * r);
      if (i == 0) {
        shell.moveTo(point.dx, point.dy);
      } else {
        shell.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(shell, paint);
    canvas.drawCircle(center, radius * 1.02, paint..strokeWidth = 1.2 * scale);
  }

  void _paintWave(Canvas canvas, Size size, int layer, double scale) {
    final baseY = size.height * (0.84 + layer * 0.055);
    final amplitude = (10.0 + layer * 6.0) * scale;
    final halfWave = size.width / (4.8 + layer);
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.teal.withValues(alpha: 0.05 + layer * 0.03);
    final path = Path()..moveTo(-20, baseY);
    var x = -20.0;
    var up = true;
    while (x < size.width + 20) {
      final nextX = x + halfWave;
      path.quadraticBezierTo(
        (x + nextX) / 2,
        baseY + (up ? -amplitude : amplitude),
        nextX,
        baseY,
      );
      x = nextX;
      up = !up;
    }
    path.lineTo(size.width + 20, size.height + 20);
    path.lineTo(-20, size.height + 20);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BubbleField extends StatefulWidget {
  const BubbleField({super.key});

  @override
  State<BubbleField> createState() => _BubbleFieldState();
}

class _BubbleSpec {
  const _BubbleSpec(
    this.xFrac,
    this.radius,
    this.speed,
    this.phase,
    this.sway,
    this.alpha,
  );

  final double xFrac;
  final double radius;
  final double speed;
  final double phase;
  final double sway;
  final double alpha;
}

class _BubbleFieldState extends State<BubbleField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_BubbleSpec> _bubbles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
    final rng = Random(7);
    _bubbles = [
      for (var i = 0; i < 16; i++)
        _BubbleSpec(
          rng.nextDouble(),
          4 + rng.nextDouble() * 10,
          0.45 + rng.nextDouble() * 0.8,
          rng.nextDouble(),
          (rng.nextDouble() - 0.5) * 60,
          0.04 + rng.nextDouble() * 0.06,
        ),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => CustomPaint(
        painter: _BubblePainter(bubbles: _bubbles, progress: _controller.value),
      ),
    );
  }
}

class _BubblePainter extends CustomPainter {
  _BubblePainter({required this.bubbles, required this.progress});

  final List<_BubbleSpec> bubbles;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = (size.width / 1280).clamp(0.85, 3.0).toDouble();
    for (final spec in bubbles) {
      final p = (progress * spec.speed + spec.phase) % 1.0;
      final y = size.height * (1.06 - 1.18 * p);
      final x = size.width * spec.xFrac + sin(p * 6 * pi) * spec.sway * scale;
      final fadeIn = min(1.0, p / 0.06);
      final fadeOut = min(1.0, (1 - p) / 0.15);
      final alpha = spec.alpha * fadeIn * fadeOut;
      final radius = spec.radius * scale * (0.7 + p * 0.6);
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()
          ..style = PaintingStyle.fill
          ..color = Colors.white.withValues(alpha: alpha),
      );
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2 * scale
          ..color = Colors.white.withValues(alpha: alpha * 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BubblePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _ConfettiSpec {
  const _ConfettiSpec(
    this.xFrac,
    this.delay,
    this.speed,
    this.size,
    this.sway,
    this.colorIndex,
    this.shape,
  );

  final double xFrac;
  final double delay;
  final double speed;
  final double size;
  final double sway;
  final int colorIndex;
  final bool shape;
}

class ConfettiRain extends StatefulWidget {
  const ConfettiRain({
    super.key,
    this.pieces = 44,
    this.colors = const [
      AppColors.gold,
      AppColors.teal,
      AppColors.coral,
      AppColors.skyBlue,
      AppColors.moss,
    ],
  });

  final int pieces;
  final List<Color> colors;

  @override
  State<ConfettiRain> createState() => _ConfettiRainState();
}

class _ConfettiRainState extends State<ConfettiRain>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ConfettiSpec> _specs;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    final rng = Random(23);
    _specs = [
      for (var i = 0; i < widget.pieces; i++)
        _ConfettiSpec(
          rng.nextDouble(),
          rng.nextDouble(),
          0.7 + rng.nextDouble() * 0.6,
          6 + rng.nextDouble() * 8,
          (rng.nextDouble() - 0.5) * 90,
          rng.nextInt(widget.colors.length),
          rng.nextBool(),
        ),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => CustomPaint(
        painter: _ConfettiPainter(
          specs: _specs,
          colors: widget.colors,
          progress: _controller.value,
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.specs,
    required this.colors,
    required this.progress,
  });

  final List<_ConfettiSpec> specs;
  final List<Color> colors;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = (size.width / 1280).clamp(0.85, 3.0).toDouble();
    for (final spec in specs) {
      final p = ((progress - spec.delay) * spec.speed) % 1.25;
      if (p > 1.15) continue;
      final y = size.height * (-0.08 + 1.24 * p);
      final x =
          size.width * spec.xFrac +
          sin((p * 4 + spec.delay * 6) * pi) * spec.sway * scale;
      final fadeOut = min(1.0, max(0.0, (1.15 - p) / 0.15));
      final w = spec.size * scale;
      final color = colors[spec.colorIndex].withValues(alpha: 0.9 * fadeOut);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p * 7 * pi + spec.delay * 10);
      canvas.drawRect(
        Rect.fromCenter(center: Offset.zero, width: w * 1.7, height: w * 0.62),
        Paint()..color = color,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class DashedBorder extends StatelessWidget {
  const DashedBorder({
    super.key,
    required this.child,
    this.color = AppColors.goldDark,
    this.radius = 16,
    this.dash = 7,
    this.gap = 5,
    this.strokeWidth = 1.6,
    this.padding,
  });

  final Widget child;
  final Color color;
  final double radius;
  final double dash;
  final double gap;
  final double strokeWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _DashedRRectPainter(
        color: color,
        radius: radius,
        dash: dash,
        gap: gap,
        strokeWidth: strokeWidth,
      ),
      child: padding == null ? child : Padding(padding: padding!, child: child),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  _DashedRRectPainter({
    required this.color,
    required this.radius,
    required this.dash,
    required this.gap,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final double dash;
  final double gap;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = color;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = min(distance + dash, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

class GlossyButton extends StatefulWidget {
  const GlossyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.accent = AppColors.gold,
    this.accentLight,
    this.foreground = AppColors.ink,
    this.fontSize = 22,
    this.horizontalPadding = 52,
    this.verticalPadding = 20,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color accent;
  final Color? accentLight;
  final Color foreground;
  final double fontSize;
  final double horizontalPadding;
  final double verticalPadding;

  @override
  State<GlossyButton> createState() => _GlossyButtonState();
}

class _GlossyButtonState extends State<GlossyButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final s = sc(context, 1);
    final light =
        widget.accentLight ?? Color.lerp(widget.accent, Colors.white, 0.35)!;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          height: (widget.verticalPadding * 2 + widget.fontSize * 1.6) * s,
          padding: EdgeInsets.symmetric(
            horizontal: widget.horizontalPadding * s,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [light, widget.accent],
            ),
            border: Border.all(
              color: Colors.black.withValues(alpha: 0.18),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withValues(alpha: 0.40),
                offset: Offset(0, 5 * s),
                blurRadius: 20 * s,
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                left: 12 * s,
                right: 12 * s,
                top: 3 * s,
                height: (widget.fontSize * 0.55) * s,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
              ),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(
                        widget.icon,
                        size: widget.fontSize * 1.25 * s,
                        color: widget.foreground,
                      ),
                      SizedBox(width: 10 * s),
                    ],
                    Text(
                      widget.label,
                      style: TextStyle(
                        color: widget.foreground,
                        fontSize: widget.fontSize * s,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
