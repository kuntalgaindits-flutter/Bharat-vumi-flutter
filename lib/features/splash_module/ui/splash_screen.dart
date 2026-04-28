import 'dart:async';
import 'dart:math' as math;

import 'package:bharat_bhumi/core/helpers/screen_sizes.dart';
import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:bharat_bhumi/features/auth_module/data/auth_usecase.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // ── master fade-in
  late AnimationController _fadeController;
  late Animation<double> _fade;

  // ── quote + name slide from top
  late AnimationController _slideController;
  late Animation<Offset> _topSlide;

  // ── leaf grow animation (loops)
  late AnimationController _leafController;

  // ── tagline fade (delayed)
  late AnimationController _tagController;
  late Animation<double> _tagFade;

  bool _navigated = false;
  final SharedPref _pref = getIt<SharedPref>();

  @override
  void initState() {
    super.initState();

    // 1. Overall fade in
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);

    // 2. Text slides
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _topSlide = Tween<Offset>(begin: const Offset(0, -0.25), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    // 3. Leaf loader — repeating
    _leafController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    // 4. Tagline fades in after delay
    _tagController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _tagFade = CurvedAnimation(parent: _tagController, curve: Curves.easeIn);

    // Kick off sequence
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _slideController.forward();
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) _tagController.forward();
    });

    // Navigate after 4 s
    Timer(const Duration(seconds: 4), () {
      if (mounted) _setTimerNavigation();
    });
  }

  void _setTimerNavigation() async {
    if (_navigated) return;
    _navigated = true;

    try {
      final repository = getIt<AuthUsecase>();
      final res = await repository.getLoginUser();

      if (res.status == STATUS.ERROR ||
          res.data == null ||
          res.statusCode == 401) {
        throw res;
      }

      _pref.setLoginStatus(true);
      _pref.setUserId(res.data?.loggedInUser.userId ?? '');
      _pref.setUserType(res.data?.loggedInUser.userType ?? '');

      Navigator.pushReplacementNamed(context, '/home');
    } catch (_) {
      Navigator.pushReplacementNamed(context, '/auth');
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _leafController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = ScreenUtils().screenHeight(context);
    final w = ScreenUtils().screenWidth(context);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Background photo (UNCHANGED) ──────────────────────────
          Image.asset(
            'assets/images/splash.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // ── Rich earthy overlay gradient ──────────────────────────
          // Deep forest at top, warm amber-earth at bottom
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xCC0D2B0F), // deep forest, 80% opacity
                  Color(0x881B4A1A), // mid green, 53%
                  Color(0xAA3D2B10), // warm earthy brown, 67%
                  Color(0xDD1A1000), // deep soil, 87%
                ],
                stops: [0.0, 0.35, 0.65, 1.0],
              ),
            ),
          ),

          // ── Subtle organic texture overlay ────────────────────────
          Positioned.fill(child: CustomPaint(painter: _OrganicDotsPainter())),

          // ── Main content ──────────────────────────────────────────
          FadeTransition(
            opacity: _fade,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.08),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: h * 0.08),

                    // ── Leaf accent line ─────────────────────────────
                    SlideTransition(
                      position: _topSlide,
                      child: Row(
                        children: [
                          Container(
                            width: 3,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFF8BC34A),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // small leaf icon drawn via CustomPaint
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: CustomPaint(
                              painter: _LeafIconPainter(
                                color: const Color(0xFF8BC34A),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: h * 0.025),

                    // ── App name ─────────────────────────────────────
                    SlideTransition(
                      position: _topSlide,
                      child: const Text(
                        'Bharat\nBhumi',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 56,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.05,
                          letterSpacing: -1,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 4),
                              blurRadius: 20,
                              color: Color(0x88000000),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: h * 0.025),

                    // ── Quote ─────────────────────────────────────────
                    SlideTransition(
                      position: _topSlide,
                      child: FadeTransition(
                        opacity: _tagFade,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x338BC34A),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: const Color(0x558BC34A),
                              width: 1,
                            ),
                          ),
                          child: const Text(
                            '"Life looks better in green"',
                            style: TextStyle(
                              fontSize: 15,
                              fontStyle: FontStyle.italic,
                              color: Color(0xFFD4EDAA),
                              height: 1.5,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),

                    // ── Growing leaf loader ───────────────────────────
                    Center(
                      child: FadeTransition(
                        opacity: _tagFade,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 64,
                              height: 64,
                              child: AnimatedBuilder(
                                animation: _leafController,
                                builder: (_, __) => CustomPaint(
                                  painter: _GrowingLeafLoaderPainter(
                                    progress: _leafController.value,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Growing your world…',
                              style: TextStyle(
                                color: Color(0xAAD4EDAA),
                                fontSize: 12.5,
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: h * 0.07),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Growing leaf loader painter
// Draws 3 leaves that grow in sequence around a centre stem
// ─────────────────────────────────────────────────────────────────────────────
class _GrowingLeafLoaderPainter extends CustomPainter {
  final double progress; // 0..1 looping

  const _GrowingLeafLoaderPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Stem
    final stemPaint = Paint()
      ..color = const Color(0xFF8BC34A)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(cx, cy + 22), Offset(cx, cy - 20), stemPaint);

    // 3 leaves, each offset by 1/3 in phase
    for (int i = 0; i < 3; i++) {
      final phase = (progress - i / 3).remainder(1.0);
      final t = phase < 0 ? phase + 1.0 : phase;
      // grow 0→0.5, fade 0.5→1
      final grow = t < 0.5 ? t * 2.0 : 1.0;
      final alpha = t < 0.5 ? 1.0 : 1.0 - (t - 0.5) * 2.0;

      _drawLeaf(
        canvas,
        centre: Offset(cx, cy),
        index: i,
        grow: grow,
        alpha: alpha,
      );
    }
  }

  void _drawLeaf(
    Canvas canvas, {
    required Offset centre,
    required int index,
    required double grow,
    required double alpha,
  }) {
    if (alpha <= 0 || grow <= 0) return;

    // Each leaf sits at a different height on the stem and alternates sides
    final yOffsets = [-14.0, -4.0, 6.0];
    final sides = [1.0, -1.0, 1.0]; // right, left, right
    final angles = [-0.3, 0.3, -0.3]; // slight tilt

    final y = centre.dy + yOffsets[index];
    final x = centre.dx;
    final side = sides[index];
    final angle = angles[index];

    final leafLen = 18.0 * grow;
    final leafWidth = 9.0 * grow;

    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(angle * side);

    final path = Path();
    path.moveTo(0, 0);
    path.cubicTo(
      side * leafWidth,
      -leafLen * 0.3,
      side * leafWidth * 1.1,
      -leafLen * 0.7,
      0,
      -leafLen,
    );
    path.cubicTo(
      side * leafWidth * 0.4,
      -leafLen * 0.7,
      side * leafWidth * 0.3,
      -leafLen * 0.3,
      0,
      0,
    );

    final color = Color.lerp(
      const Color(0xFF4CAF50),
      const Color(0xFFC5E1A5),
      grow,
    )!.withOpacity(alpha * 0.9);

    canvas.drawPath(path, Paint()..color = color);

    // Leaf vein
    final veinPaint = Paint()
      ..color = Colors.white.withOpacity(alpha * 0.3)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(0, 0), Offset(0, -leafLen * 0.85), veinPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_GrowingLeafLoaderPainter old) => old.progress != progress;
}

// ─────────────────────────────────────────────────────────────────────────────
// Small static leaf icon for the header accent
// ─────────────────────────────────────────────────────────────────────────────
class _LeafIconPainter extends CustomPainter {
  final Color color;
  const _LeafIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(w * 0.5, h)
      ..cubicTo(0, h * 0.6, 0, h * 0.1, w * 0.5, 0)
      ..cubicTo(w, h * 0.1, w, h * 0.6, w * 0.5, h);

    canvas.drawPath(path, paint);

    // vein
    canvas.drawLine(
      Offset(w * 0.5, h * 0.9),
      Offset(w * 0.5, h * 0.1),
      Paint()
        ..color = Colors.white.withOpacity(0.4)
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_LeafIconPainter old) => old.color != color;
}

// ─────────────────────────────────────────────────────────────────────────────
// Subtle organic dots texture — scattered, very low opacity
// ─────────────────────────────────────────────────────────────────────────────
class _OrganicDotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(42);
    final paint = Paint()..color = const Color(0x0A8BC34A);

    for (int i = 0; i < 60; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      final r = rng.nextDouble() * 40 + 10;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(_OrganicDotsPainter _) => false;
}
