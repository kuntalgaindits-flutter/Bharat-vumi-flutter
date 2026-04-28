import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Circular leaf ring loader.
/// 8 teardrop leaves arranged in a circle, rotating together.
/// Each leaf fades in opacity based on its position — leading leaf
/// is brightest, trailing leaves fade out — like a classic spinner
/// but organic and leafy.
///
///   LeafLoader()
///   LeafLoader(size: 120, leafCount: 8)
class LeafLoader extends StatefulWidget {
  final double size;
  final int leafCount;
  final Color leafColor;
  final Duration duration;

  const LeafLoader({
    super.key,
    this.size = 100,
    this.leafCount = 8,
    this.leafColor = const Color(0xFF1ED97A),
    this.duration = const Duration(milliseconds: 1400),
  });

  @override
  State<LeafLoader> createState() => _LeafLoaderState();
}

class _LeafLoaderState extends State<LeafLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) => SizedBox(
      width: widget.size,
      height: widget.size,
      child: CustomPaint(
        painter: _RingLeafPainter(
          progress: _ctrl.value,
          leafCount: widget.leafCount,
          leafColor: widget.leafColor,
        ),
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────

class _RingLeafPainter extends CustomPainter {
  final double progress; // 0..1 full rotation
  final int leafCount;
  final Color leafColor;

  const _RingLeafPainter({
    required this.progress,
    required this.leafCount,
    required this.leafColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = size.width * 0.33; // orbit radius
    final lSize = size.width * 0.165; // individual leaf size

    for (int i = 0; i < leafCount; i++) {
      // Each leaf's angle in the ring, offset by overall rotation
      final fraction = i / leafCount;
      final angle = (fraction + progress) * math.pi * 2 - math.pi / 2;

      // Position on the ring
      final lx = cx + math.cos(angle) * radius;
      final ly = cy + math.sin(angle) * radius;

      // Opacity: leading leaf (i==0 position) is full, trailing fade
      // We measure how far behind the "head" this leaf is
      final trailFraction = i / leafCount; // 0 = head, approaches 1 = tail
      final opacity = _trailOpacity(trailFraction);

      // Each leaf points outward (tip away from centre) + tilted 45°
      // to give a natural scatter feel
      final leafAngle = angle + math.pi / 2; // tip points outward

      canvas.save();
      canvas.translate(lx, ly);
      canvas.rotate(leafAngle);

      _drawLeaf(canvas, size: lSize, color: leafColor.withOpacity(opacity));

      canvas.restore();
    }
  }

  /// Opacity curve: head = 1.0, smoothly fades toward tail = 0.15
  double _trailOpacity(double trailFraction) {
    // trailFraction: 0 = newest (brightest), close to 1 = oldest (faintest)
    return (1.0 - trailFraction * 0.85).clamp(0.12, 1.0);
  }

  /// Draw a single teardrop leaf centred at origin, pointing UP (+y = tip).
  /// Matches the reference icon shape.
  void _drawLeaf(Canvas canvas, {required double size, required Color color}) {
    final w = size;
    final h = size;
    // Offset so the leaf is centred on its visual midpoint
    canvas.translate(-w / 2, -h / 2);

    final path = Path();

    // Tip — top centre-right
    final tx = w * 0.62;
    final ty = h * 0.10;
    // Base — bottom-left anchor
    final bx = w * 0.30;
    final by = h * 0.88;

    path.moveTo(tx, ty);
    // Right outer arc
    path.cubicTo(w * 1.00, h * 0.06, w * 0.88, h * 0.94, bx, by);
    // Left inner arc back to tip
    path.cubicTo(w * 0.08, h * 0.88, w * 0.06, h * 0.20, tx, ty);
    path.close();

    // Fill leaf
    canvas.drawPath(path, Paint()..color = color);

    // Vein — bold dark crescent sweep
    final vein = Path()
      ..moveTo(w * 0.33, h * 0.80)
      ..cubicTo(w * 0.27, h * 0.56, w * 0.20, h * 0.36, w * 0.26, h * 0.22);

    canvas.drawPath(
      vein,
      Paint()
        ..color = Colors.black.withOpacity(color.opacity * 0.55)
        ..strokeWidth = w * 0.09
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingLeafPainter o) => o.progress != progress;
}

// ── Demo ──────────────────────────────────────────────────────────────────────
class LeafLoaderDemo extends StatelessWidget {
  const LeafLoaderDemo({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF0D0D0D),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          LeafLoader(size: 130),
          SizedBox(height: 36),
          Text(
            'Growing your world…',
            style: TextStyle(
              color: Color(0xAAD4EDAA),
              fontSize: 13,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}
