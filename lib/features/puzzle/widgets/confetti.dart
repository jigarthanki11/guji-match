import 'dart:math';

import 'package:flutter/material.dart';

/// A one-shot confetti burst that plays when first built.
class ConfettiBurst extends StatefulWidget {
  const ConfettiBurst({super.key, this.count = 60});

  final int count;

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _Particle {
  _Particle(Random r)
      : angle = -pi / 2 + (r.nextDouble() - 0.5) * pi * 0.9,
        speed = 0.6 + r.nextDouble() * 0.7,
        spin = (r.nextDouble() - 0.5) * 12,
        size = 6 + r.nextDouble() * 8,
        color = _colors[r.nextInt(_colors.length)];

  static const _colors = [
    Color(0xFFEF5350),
    Color(0xFFFFCA28),
    Color(0xFF66BB6A),
    Color(0xFF42A5F5),
    Color(0xFFAB47BC),
    Color(0xFFFF7043),
  ];

  final double angle, speed, spin, size;
  final Color color;
}

class _ConfettiBurstState extends State<ConfettiBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..forward();
  late final List<_Particle> _particles =
      List.generate(widget.count, (_) => _Particle(Random()));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          size: Size.infinite,
          painter: _ConfettiPainter(_particles, _c.value),
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.particles, this.t);

  final List<_Particle> particles;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t >= 1) return;
    final origin = Offset(size.width / 2, size.height * 0.55);
    final reach = size.shortestSide * 1.1;
    final paint = Paint();
    for (final p in particles) {
      final d = p.speed * reach * t;
      final pos = origin +
          Offset(cos(p.angle) * d, sin(p.angle) * d + 0.9 * reach * t * t);
      paint.color = p.color.withValues(alpha: (1 - t).clamp(0, 1));
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(p.spin * t);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset.zero, width: p.size, height: p.size * 0.6),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
