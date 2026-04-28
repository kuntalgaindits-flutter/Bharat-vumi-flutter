import 'dart:ui';

import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

// ── Theme-aware color helpers ────────────────────────────────────────────────

class _ArTheme {
  final BuildContext context;
  _ArTheme(this.context);

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  // Active green — lighter in dark mode for pop on dark surfaces
  Color get activeGreen =>
      isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

  // ── Room background ──────────────────────────────────────────────────────

  // Wall gradient (top of screen)
  List<Color> get wallColors => isDark
      ? [const Color(0xFF3A3A3A), const Color(0xFF2A2A2A)]
      : [const Color(0xFFF5F0EB), const Color(0xFFE8E0D5)];

  // Floor gradient (bottom of screen)
  List<Color> get floorColors => isDark
      ? [const Color(0xFF2D2D2D), const Color(0xFF1A1A1A)]
      : [const Color(0xFFCDB98A), const Color(0xFFB09060)];

  // Floor edge line
  Color get floorEdge =>
      isDark ? const Color(0xFF3D3D3D) : const Color(0xFFB09060);

  // Baseboard color
  Color get baseboard =>
      isDark ? const Color(0xFF404040) : const Color(0xFFF0EBE3);

  // Wall bottom fade (tints the floor into the wall)
  Color get wallFade => isDark
      ? const Color(0xFF2E2E2E).withValues(alpha: 0.5)
      : const Color(0xFFE8E0D5).withValues(alpha: 0.4);

  // ── Glass overlay surfaces ───────────────────────────────────────────────

  // Primary glass bg used in top bar and bottom sheet
  Color get glassBg => isDark
      ? Colors.black.withValues(alpha: 0.45)
      : Colors.white.withValues(alpha: 0.72);

  // Bottom controls panel bg (slightly more opaque)
  Color get panelBg => isDark
      ? Colors.black.withValues(alpha: 0.55)
      : Colors.white.withValues(alpha: 0.85);

  // Glass border / divider
  Color get glassBorder => isDark
      ? Colors.white.withValues(alpha: 0.12)
      : Colors.white.withValues(alpha: 0.5);

  // Icon / text on glass overlays
  Color get glassIcon => Colors.white;
  Color get glassLabel => isDark
      ? Colors.white.withValues(alpha: 0.7)
      : Colors.black.withValues(alpha: 0.65);

  // Slider inactive track
  Color get sliderInactive => isDark
      ? Colors.white.withValues(alpha: 0.2)
      : Colors.black.withValues(alpha: 0.12);

  // Slider thumb overlay
  Color get sliderOverlay => activeGreen.withValues(alpha: 0.2);

  // ── Bottom sheet surface ─────────────────────────────────────────────────

  Color get sheetBg => isDark
      ? const Color(0xFF2A2A2A).withValues(alpha: 0.97)
      : Colors.white.withValues(alpha: 0.97);

  Color get sheetHandle =>
      isDark ? Colors.white.withValues(alpha: 0.3) : Colors.grey.shade300;

  Color get sheetTitle => isDark ? Colors.white : const Color(0xFF1B1B1B);

  Color get sheetSubtitle =>
      isDark ? Colors.white.withValues(alpha: 0.6) : const Color(0xFF616161);

  Color get sheetIcon => activeGreen;

  // ── Plant ───────────────────────────────────────────────────────────────

  // Shadow under plant
  Color get plantShadow => isDark
      ? Colors.black.withValues(alpha: 0.45)
      : Colors.black.withValues(alpha: 0.18);

  // ── Control buttons ──────────────────────────────────────────────────────

  Color get controlBtnBg => isDark
      ? Colors.white.withValues(alpha: 0.12)
      : Colors.black.withValues(alpha: 0.06);

  Color get controlBtnBorder => isDark
      ? Colors.white.withValues(alpha: 0.18)
      : Colors.black.withValues(alpha: 0.1);
}

// ── Screen ───────────────────────────────────────────────────────────────────

class ArViewScreen extends StatefulWidget {
  final String productImage;
  final String productName;

  const ArViewScreen({
    super.key,
    required this.productImage,
    this.productName = 'Plant',
  });

  @override
  State<ArViewScreen> createState() => _ArViewScreenState();
}

class _ArViewScreenState extends State<ArViewScreen>
    with SingleTickerProviderStateMixin {
  double _plantScale = 1.0;
  double _rotationAngle = 0.0;
  bool _autoScaleEnabled = true;
  int _selectedPotIndex = 0;
  bool _isCameraInitialized = false;
  String? _cameraError;

  CameraController? _cameraController;
  List<CameraDescription>? _cameras;

  final List<Color> _potColors = [
    const Color(0xFF8B5A2B), // Terracotta
    const Color(0xFF2E2E2E), // Charcoal
    const Color(0xFFF5F5DC), // Cream
    const Color(0xFF6B8E23), // Olive
  ];

  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras == null || _cameras!.isEmpty) {
        setState(() => _cameraError = 'No cameras found');
        return;
      }

      // Use back camera for AR
      final camera = _cameras!.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras!.first,
      );

      _cameraController = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();

      if (mounted) {
        setState(() => _isCameraInitialized = true);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _cameraError = e.toString());
      }
    }
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _cameraController?.dispose();
    super.dispose();
  }

  void _rotatePlant() {
    setState(() => _rotationAngle = (_rotationAngle + 45.0) % 360.0);
  }

  void _captureSnapshot() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Snapshot captured!'),
        backgroundColor: AppColors.leafGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showPotSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _PotSelectorSheet(
        potColors: _potColors,
        selectedIndex: _selectedPotIndex,
        onSelect: (index) {
          setState(() => _selectedPotIndex = index);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showPlantDetails() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const _PlantDetailsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = _ArTheme(context);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── AR Camera Background ───────────────────────────────────────────
          _ArCameraBackground(
            theme: theme,
            pulseAnim: _pulseAnim,
            isCameraInitialized: _isCameraInitialized,
            cameraController: _cameraController,
            cameraError: _cameraError,
          ),

          // ── AR Plant Object ───────────────────────────────────────────────
          Center(
            child: Transform.scale(
              scale: _plantScale,
              child: Transform.rotate(
                angle: _rotationAngle * 3.14159 / 180,
                child: _ArPlant(
                  potColor: _potColors[_selectedPotIndex],
                  theme: theme,
                  productImage: widget.productImage,
                  isDark: theme.isDark,
                ),
              ),
            ),
          ),

          // ── Scan Instruction Overlay ───────────────────────────────────────
          Positioned(
            top: MediaQuery.of(context).padding.top + 80,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _pulseAnim,
                builder: (_, __) => Opacity(
                  opacity: 0.6 + (_pulseAnim.value * 0.4),
                  child: _InstructionChip(theme: theme),
                ),
              ),
            ),
          ),

          // ── Top Bar ────────────────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _GlassAppBar(
              onBack: () => Navigator.pop(context),
              title: 'View in Your Space',
              theme: theme,
            ),
          ),

          // ── Bottom Controls ───────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomControls(
              scale: _plantScale,
              autoScaleEnabled: _autoScaleEnabled,
              theme: theme,
              onScaleChanged: (v) => setState(() => _plantScale = v),
              onAutoScaleToggled: (v) => setState(() => _autoScaleEnabled = v),
              onRotate: _rotatePlant,
              onChangePot: _showPotSelector,
              onCapture: _captureSnapshot,
              onInfo: _showPlantDetails,
            ),
          ),
        ],
      ),
    );
  }
}

// ── AR Camera Background ──────────────────────────────────────────────────────

class _ArCameraBackground extends StatelessWidget {
  final _ArTheme theme;
  final Animation<double> pulseAnim;
  final bool isCameraInitialized;
  final CameraController? cameraController;
  final String? cameraError;

  const _ArCameraBackground({
    required this.theme,
    required this.pulseAnim,
    required this.isCameraInitialized,
    this.cameraController,
    this.cameraError,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Actual camera preview
          if (isCameraInitialized && cameraController != null)
            ClipRect(
              child: OverflowBox(
                alignment: Alignment.center,
                maxWidth: double.infinity,
                maxHeight: double.infinity,
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: cameraController!.value.previewSize!.height,
                    height: cameraController!.value.previewSize!.width,
                    child: CameraPreview(cameraController!),
                  ),
                ),
              ),
            )
          else if (cameraError != null)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white.withValues(alpha: 0.5),
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Camera unavailable',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
          else
            const Center(
              child: CircularProgressIndicator(color: Colors.greenAccent),
            ),

          // AR surface detection grid overlay
          if (isCameraInitialized) CustomPaint(painter: _ArGridPainter()),

          // Scanning line animation
          if (isCameraInitialized)
            AnimatedBuilder(
              animation: pulseAnim,
              builder: (_, __) => CustomPaint(
                painter: _ArScanLinePainter(progress: pulseAnim.value),
                size: Size.infinite,
              ),
            ),

          // Corner AR brackets (viewfinder style)
          if (isCameraInitialized) _ArViewfinder(theme: theme),
        ],
      ),
    );
  }
}

class _ArGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 0.5;

    const spacing = 40.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    final dotPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.5, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ArScanLinePainter extends CustomPainter {
  final double progress;

  _ArScanLinePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height * progress;
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Colors.transparent,
          Colors.greenAccent.withValues(alpha: 0.3),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromLTWH(0, y - 30, size.width, 60));

    canvas.drawRect(Rect.fromLTWH(0, y - 30, size.width, 60), paint);
    canvas.drawLine(
      Offset(0, y),
      Offset(size.width, y),
      Paint()
        ..color = Colors.greenAccent.withValues(alpha: 0.5)
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _ArScanLinePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _ArViewfinder extends StatelessWidget {
  final _ArTheme theme;

  const _ArViewfinder({required this.theme});

  @override
  Widget build(BuildContext context) {
    const cornerSize = 30.0;
    const margin = 40.0;
    final color = Colors.greenAccent.withValues(alpha: 0.7);

    return Padding(
      padding: const EdgeInsets.all(margin),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: _CornerBracket(color: color, size: cornerSize, rotation: 0),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: _CornerBracket(color: color, size: cornerSize, rotation: 90),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: _CornerBracket(
              color: color,
              size: cornerSize,
              rotation: 270,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: _CornerBracket(
              color: color,
              size: cornerSize,
              rotation: 180,
            ),
          ),
        ],
      ),
    );
  }
}

class _CornerBracket extends StatelessWidget {
  final Color color;
  final double size;
  final double rotation;

  const _CornerBracket({
    required this.color,
    required this.size,
    required this.rotation,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotation * 3.14159 / 180,
      child: CustomPaint(
        size: Size(size, size),
        painter: _BracketPainter(color: color),
      ),
    );
  }
}

class _BracketPainter extends CustomPainter {
  final Color color;

  _BracketPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.4)
      ..lineTo(0, 0)
      ..lineTo(size.width * 0.4, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BracketPainter oldDelegate) =>
      oldDelegate.color != color;
}

// ── Instruction Chip ──────────────────────────────────────────────────────────

class _InstructionChip extends StatelessWidget {
  final _ArTheme theme;

  const _InstructionChip({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: theme.glassBg,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: theme.glassBorder, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.view_in_ar_rounded,
            color: theme.glassIcon.withValues(alpha: 0.7),
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            'Move your phone to detect surface',
            style: TextStyle(
              color: theme.glassIcon.withValues(alpha: 0.7),
              fontSize: 13,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ── AR Plant Widget ───────────────────────────────────────────────────────────

class _ArPlant extends StatelessWidget {
  final Color potColor;
  final _ArTheme theme;
  final String productImage;
  final bool isDark;

  const _ArPlant({
    required this.potColor,
    required this.theme,
    required this.productImage,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 340,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Shadow
          Positioned(
            bottom: 4,
            child: Container(
              width: 100,
              height: 16,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: theme.plantShadow,
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),

          // Product image
          Image.asset(
            productImage,
            width: 220,
            height: 320,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              // Fallback to drawn plant if image not found
              return CustomPaint(
                size: const Size(220, 320),
                painter: _PlantPainter(potColor: potColor, isDark: isDark),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PlantPainter extends CustomPainter {
  final Color potColor;
  final bool isDark;

  _PlantPainter({required this.potColor, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final potTop = size.height * 0.58;
    final potH = size.height * 0.32;
    final potW = size.width * 0.38;

    // Pot body
    final potRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - potW / 2, potTop, potW, potH),
      const Radius.circular(8),
    );
    canvas.drawRRect(potRect, Paint()..color = potColor);

    // Pot rim
    final rimRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(cx - potW / 2 - 4, potTop - 6, potW + 8, 14),
      topLeft: const Radius.circular(6),
      topRight: const Radius.circular(6),
      bottomLeft: const Radius.circular(2),
      bottomRight: const Radius.circular(2),
    );
    canvas.drawRRect(rimRect, Paint()..color = potColor);

    // Pot rim highlight
    final rimHighlight = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(cx - potW / 2 + 4, potTop - 3),
      Offset(cx + potW / 2 - 4, potTop - 3),
      rimHighlight,
    );

    // Soil
    canvas.drawOval(
      Rect.fromLTWH(cx - potW / 2 + 4, potTop + 2, potW - 8, 12),
      Paint()..color = const Color(0xFF3D2B1F),
    );

    _drawMonsteraLeaves(canvas, size, cx, potTop);
  }

  void _drawMonsteraLeaves(Canvas canvas, Size size, double cx, double potTop) {
    // Darker, richer leaves in dark mode; slightly brighter in light mode
    final leafColors = isDark
        ? [
            const Color(0xFF388E3C),
            const Color(0xFF2E7D32),
            const Color(0xFF1B5E20),
          ]
        : [
            const Color(0xFF43A047),
            const Color(0xFF388E3C),
            const Color(0xFF2E7D32),
          ];

    final stemColor = isDark
        ? const Color(0xFF1B5E20)
        : const Color(0xFF2E7D32);

    final leaves = [
      _LeafData(offset: const Offset(0, 0), width: 70, height: 90, angle: -15),
      _LeafData(offset: const Offset(0, 0), width: 80, height: 100, angle: 10),
      _LeafData(offset: const Offset(0, 0), width: 65, height: 85, angle: -35),
      _LeafData(offset: const Offset(0, 0), width: 75, height: 95, angle: 30),
      _LeafData(offset: const Offset(0, 0), width: 55, height: 70, angle: -5),
    ];

    for (int i = 0; i < leaves.length; i++) {
      final leaf = leaves[i];
      final baseY = potTop - 20;
      final stemLen = 80.0 + (i * 12);
      final stemAngle = leaf.angle * 3.14159 / 180;

      final stemEndX = cx + (stemLen * (leaf.angle / 90)) * 0.5;
      final stemEndY = baseY - stemLen;

      // Stem
      canvas.drawLine(
        Offset(cx + leaf.offset.dx, baseY + leaf.offset.dy),
        Offset(stemEndX, stemEndY),
        Paint()
          ..color = stemColor
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round,
      );

      // Leaf blade
      canvas.save();
      canvas.translate(stemEndX, stemEndY);
      canvas.rotate(stemAngle);

      final leafPath = _createMonsteraLeafPath(leaf.width, leaf.height);
      canvas.drawPath(
        leafPath,
        Paint()
          ..shader =
              LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: leafColors,
              ).createShader(
                Rect.fromLTWH(
                  -leaf.width / 2,
                  -leaf.height,
                  leaf.width,
                  leaf.height,
                ),
              ),
      );

      // Leaf vein
      canvas.drawLine(
        Offset.zero,
        Offset(0, -leaf.height * 0.85),
        Paint()
          ..color = stemColor.withValues(alpha: 0.5)
          ..strokeWidth = 1.5,
      );

      canvas.restore();
    }
  }

  Path _createMonsteraLeafPath(double w, double h) {
    final path = Path();
    path.moveTo(0, 0);
    path.cubicTo(w * 0.4, -h * 0.15, w * 0.5, -h * 0.3, w * 0.35, -h * 0.5);
    path.cubicTo(w * 0.45, -h * 0.55, w * 0.35, -h * 0.65, w * 0.2, -h * 0.7);
    path.cubicTo(w * 0.3, -h * 0.8, w * 0.15, -h * 0.95, 0, -h);
    path.cubicTo(-w * 0.15, -h * 0.95, -w * 0.3, -h * 0.8, -w * 0.2, -h * 0.7);
    path.cubicTo(
      -w * 0.35,
      -h * 0.65,
      -w * 0.45,
      -h * 0.55,
      -w * 0.35,
      -h * 0.5,
    );
    path.cubicTo(-w * 0.5, -h * 0.3, -w * 0.4, -h * 0.15, 0, 0);
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _PlantPainter oldDelegate) =>
      oldDelegate.potColor != potColor || oldDelegate.isDark != isDark;
}

class _LeafData {
  final Offset offset;
  final double width;
  final double height;
  final double angle;

  _LeafData({
    required this.offset,
    required this.width,
    required this.height,
    required this.angle,
  });
}

// ── Glass App Bar ─────────────────────────────────────────────────────────────

class _GlassAppBar extends StatelessWidget {
  final VoidCallback onBack;
  final String title;
  final _ArTheme theme;

  const _GlassAppBar({
    required this.onBack,
    required this.title,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top,
            left: 8,
            right: 16,
            bottom: 12,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [theme.glassBg, theme.glassBg.withValues(alpha: 0.5)],
            ),
            border: Border(
              bottom: BorderSide(color: theme.glassBorder, width: 0.5),
            ),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: theme.glassIcon,
                  size: 22,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                title,
                style: TextStyle(
                  color: theme.glassIcon,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Bottom Controls ───────────────────────────────────────────────────────────

class _BottomControls extends StatelessWidget {
  final double scale;
  final bool autoScaleEnabled;
  final _ArTheme theme;
  final ValueChanged<double> onScaleChanged;
  final ValueChanged<bool> onAutoScaleToggled;
  final VoidCallback onRotate;
  final VoidCallback onChangePot;
  final VoidCallback onCapture;
  final VoidCallback onInfo;

  const _BottomControls({
    required this.scale,
    required this.autoScaleEnabled,
    required this.theme,
    required this.onScaleChanged,
    required this.onAutoScaleToggled,
    required this.onRotate,
    required this.onChangePot,
    required this.onCapture,
    required this.onInfo,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).padding.bottom + 20,
          ),
          decoration: BoxDecoration(
            color: theme.panelBg,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
            border: Border(top: BorderSide(color: theme.glassBorder, width: 1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Resize slider
              Row(
                children: [
                  Icon(
                    Icons.photo_size_select_small_rounded,
                    color: theme.glassLabel,
                    size: 20,
                  ),
                  Expanded(
                    child: SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: theme.activeGreen,
                        inactiveTrackColor: theme.sliderInactive,
                        thumbColor: Colors.white,
                        overlayColor: theme.sliderOverlay,
                        trackHeight: 3,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 7,
                        ),
                      ),
                      child: Slider(
                        value: scale,
                        min: 0.5,
                        max: 1.8,
                        onChanged: onScaleChanged,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.photo_size_select_large_rounded,
                    color: theme.glassLabel,
                    size: 24,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Control buttons row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ControlButton(
                    icon: Icons.rotate_right_rounded,
                    label: 'Rotate',
                    theme: theme,
                    onTap: onRotate,
                  ),
                  _ControlButton(
                    icon: Icons.inventory_2_outlined,
                    label: 'Change Pot',
                    theme: theme,
                    onTap: onChangePot,
                  ),
                  _CaptureButton(theme: theme, onTap: onCapture),
                  _ControlButton(
                    icon: Icons.info_outline_rounded,
                    label: 'Info',
                    theme: theme,
                    onTap: onInfo,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Auto-scale toggle
              _GlassToggle(
                label: 'Auto-scale plant',
                value: autoScaleEnabled,
                theme: theme,
                onChanged: onAutoScaleToggled,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final _ArTheme theme;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: theme.controlBtnBg,
              shape: BoxShape.circle,
              border: Border.all(color: theme.controlBtnBorder, width: 1),
            ),
            child: Icon(icon, color: theme.glassIcon, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: theme.glassLabel,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _CaptureButton extends StatelessWidget {
  final _ArTheme theme;
  final VoidCallback onTap;

  const _CaptureButton({required this.theme, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [theme.activeGreen, AppColors.leafGreenLight],
          ),
          boxShadow: [
            BoxShadow(
              color: theme.activeGreen.withValues(alpha: 0.4),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.4),
              width: 2.5,
            ),
          ),
          child: const Icon(
            Icons.camera_alt_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}

class _GlassToggle extends StatelessWidget {
  final String label;
  final bool value;
  final _ArTheme theme;
  final ValueChanged<bool> onChanged;

  const _GlassToggle({
    required this.label,
    required this.value,
    required this.theme,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: value
              ? theme.activeGreen.withValues(alpha: 0.25)
              : theme.controlBtnBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: value
                ? theme.activeGreen.withValues(alpha: 0.5)
                : theme.controlBtnBorder,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: value
                    ? theme.activeGreen
                    : Colors.white.withValues(alpha: 0.2),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: theme.glassLabel,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Pot Selector Bottom Sheet ──────────────────────────────────────────────────

class _PotSelectorSheet extends StatelessWidget {
  final List<Color> potColors;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _PotSelectorSheet({
    required this.potColors,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final theme = _ArTheme(context);

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(28),
        topRight: Radius.circular(28),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).padding.bottom + 24,
          ),
          decoration: BoxDecoration(
            color: theme.sheetBg,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.sheetHandle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Choose Pot Color',
                style: TextStyle(
                  color: theme.sheetTitle,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(potColors.length, (index) {
                  final isSelected = index == selectedIndex;
                  return GestureDetector(
                    onTap: () => onSelect(index),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: isSelected ? 64 : 56,
                          height: isSelected ? 64 : 56,
                          decoration: BoxDecoration(
                            color: potColors[index],
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? theme.glassIcon
                                  : theme.glassBorder,
                              width: isSelected ? 3 : 2,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: potColors[index].withValues(
                                        alpha: 0.5,
                                      ),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check_rounded,
                                  color: Colors.white,
                                  size: 28,
                                )
                              : null,
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Plant Details Bottom Sheet ────────────────────────────────────────────────

class _PlantDetailsSheet extends StatelessWidget {
  const _PlantDetailsSheet();

  @override
  Widget build(BuildContext context) {
    final theme = _ArTheme(context);

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(28),
        topRight: Radius.circular(28),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).padding.bottom + 24,
          ),
          decoration: BoxDecoration(
            color: theme.sheetBg,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.sheetHandle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: theme.activeGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.eco_rounded,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Monstera Deliciosa',
                          style: TextStyle(
                            color: theme.sheetTitle,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Swiss Cheese Plant',
                          style: TextStyle(
                            color: theme.sheetSubtitle,
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _DetailRow(
                icon: Icons.wb_sunny_outlined,
                label: 'Bright indirect light',
                theme: theme,
              ),
              const SizedBox(height: 12),
              _DetailRow(
                icon: Icons.water_drop_outlined,
                label: 'Water every 1-2 weeks',
                theme: theme,
              ),
              const SizedBox(height: 12),
              _DetailRow(
                icon: Icons.thermostat_outlined,
                label: '18-30\u00B0C ideal temperature',
                theme: theme,
              ),
              const SizedBox(height: 12),
              _DetailRow(
                icon: Icons.height_rounded,
                label: 'Grows up to 3m indoors',
                theme: theme,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.activeGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Add to Cart',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final _ArTheme theme;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: theme.sheetIcon, size: 22),
        const SizedBox(width: 12),
        Text(label, style: TextStyle(color: theme.sheetSubtitle, fontSize: 14)),
      ],
    );
  }
}
