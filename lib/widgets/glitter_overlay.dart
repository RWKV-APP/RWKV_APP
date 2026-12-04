// Dart imports:
import 'dart:math';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:zone/model/app_style.dart';
import 'package:zone/store/p.dart';

/// Soft holographic aura plus a light dusting of twinkling sparkles,
/// drawn above the UI for the Glitter style only. Never takes touches.
class GlitterOverlay extends ConsumerWidget {
  const GlitterOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final style = ref.watch(P.preference.appStyle);
    if (style != AppStyle.glitter) return const SizedBox.shrink();
    final isLight = ref.watch(P.app.theme).isLight;
    final still = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    return Positioned.fill(
      child: IgnorePointer(
        child: RepaintBoundary(child: _Sparkles(isLight: isLight, still: still)),
      ),
    );
  }
}

class _Sparkles extends StatefulWidget {
  final bool isLight;
  final bool still;
  const _Sparkles({required this.isLight, required this.still});

  @override
  State<_Sparkles> createState() => _SparklesState();
}

class _SparklesState extends State<_Sparkles> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 6));

  @override
  void initState() {
    super.initState();
    if (!widget.still) _c.repeat();
  }

  @override
  void didUpdateWidget(covariant _Sparkles old) {
    super.didUpdateWidget(old);
    if (widget.still) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GlitterPainter(_c, widget.isLight), size: Size.infinite);
  }
}

class _Spark {
  final double x, y, size, phase;
  final Color color;
  const _Spark(this.x, this.y, this.size, this.phase, this.color);
}

class _GlitterPainter extends CustomPainter {
  final Animation<double> t;
  final bool isLight;
  _GlitterPainter(this.t, this.isLight) : super(repaint: t);

  static final List<_Spark> _sparks = () {
    final r = Random(7);
    const colors = [
      Color(0xFFFFFFFF),
      Color(0xFFFF9CCB),
      Color(0xFFF6D58A), // soft gold
      Color(0xFFB9E8F5), // aqua
      Color(0xFFD9B8F7), // lilac
    ];
    return List.generate(26, (i) {
      // keep most sparkles toward the edges so text stays clean
      double x = r.nextDouble();
      if (r.nextDouble() < .7) x = r.nextBool() ? x * .14 : 1 - x * .14;
      return _Spark(x, r.nextDouble(), 2.2 + r.nextDouble() * 4.2, r.nextDouble(), colors[i % colors.length]);
    });
  }();

  @override
  void paint(Canvas canvas, Size size) {
    // Holographic aura in two corners.
    final a = isLight ? .16 : .10;
    void aura(Offset c, double radius, List<Color> cols) {
      final rect = Rect.fromCircle(center: c, radius: radius);
      canvas.drawCircle(
        c,
        radius,
        Paint()..shader = RadialGradient(colors: [...cols.map((e) => e.withValues(alpha: a)), Colors.transparent]).createShader(rect),
      );
    }

    aura(Offset(0, 0), size.shortestSide * .75, const [Color(0xFFFFA6D5), Color(0xFFD7B6FF)]);
    aura(Offset(size.width, size.height), size.shortestSide * .8, const [Color(0xFFAEE6F5), Color(0xFFFFC2E2)]);

    for (final s in _sparks) {
      final phase = (t.value + s.phase) % 1.0;
      final tw = pow(sin(phase * pi), 3).toDouble(); // brief bright twinkle
      final alpha = (isLight ? .30 : .22) + tw * .55;
      final center = Offset(s.x * size.width, s.y * size.height);
      final len = s.size * (.7 + tw * .6);
      final paint = Paint()..color = s.color.withValues(alpha: alpha.clamp(0.0, 1.0).toDouble());
      final glow = Paint()
        ..color = s.color.withValues(alpha: alpha * .35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
      canvas.drawCircle(center, len * .9, glow);
      final path = Path()
        ..moveTo(center.dx, center.dy - len * 1.6)
        ..quadraticBezierTo(center.dx, center.dy, center.dx + len * 1.6, center.dy)
        ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy + len * 1.6)
        ..quadraticBezierTo(center.dx, center.dy, center.dx - len * 1.6, center.dy)
        ..quadraticBezierTo(center.dx, center.dy, center.dx, center.dy - len * 1.6)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GlitterPainter old) => old.isLight != isLight;
}
