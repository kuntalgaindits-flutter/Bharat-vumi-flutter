import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/custom_snackbar.dart';
import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// FORGOT PASSWORD SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;
  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : const Color(0xFF2E7D32);
  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : Colors.white;
  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xFF2D3436);
  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xFF636E72);
  Color get _inputFill =>
      _isDark ? AppColors.darkSurface2 : const Color(0xFFE8F5E9);
  Color get _inputHint => _isDark
      ? AppColors.darkSecondaryText
      : const Color(0xFF2E7D32).withOpacity(0.6);
  Color get _backBtnBg => _isDark ? AppColors.darkSurface2 : Colors.white;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ── Wave image header ──────────────────────────────────────
              Stack(
                children: [
                  ClipPath(
                    clipper: WaveClipper(),
                    child: Container(
                      height: 280,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/splash.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(_isDark ? 0.5 : 0.3),
                              Colors.black.withOpacity(_isDark ? 0.25 : 0.1),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _backBtnBg,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: _activeGreen),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ],
              ),

              // ── Content ────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.t.forgotPassword,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: _titleColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        CustomPaint(
                          size: const Size(40, 40),
                          painter: LeafIconPainter(isDark: _isDark),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Enter your email to reset your password',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: _subtitleColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Email field
                    Container(
                      decoration: BoxDecoration(
                        color: _inputFill,
                        borderRadius: BorderRadius.circular(12),
                        border: _isDark
                            ? Border.all(color: AppColors.darkBorder)
                            : null,
                      ),
                      child: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: TextStyle(
                          color: _isDark
                              ? AppColors.darkPrimaryText
                              : const Color(0xFF2D3436),
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Email Address',
                          hintStyle: TextStyle(color: _inputHint, fontSize: 14),
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: _activeGreen,
                            size: 20,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/otp'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _activeGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Request for OTP',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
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

// ─────────────────────────────────────────────────────────────────────────────
// OTP VERIFICATION SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;
  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : const Color(0xFF2E7D32);
  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : Colors.white;
  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xFF2D3436);
  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xFF636E72);
  Color get _backBtnBg => _isDark ? AppColors.darkSurface2 : Colors.white;

  @override
  void dispose() {
    for (final c in _otpControllers) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ── Wave image header ──────────────────────────────────────
              Stack(
                children: [
                  ClipPath(
                    clipper: WaveClipper(),
                    child: Container(
                      height: 280,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/splash.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(_isDark ? 0.5 : 0.3),
                              Colors.black.withOpacity(_isDark ? 0.25 : 0.1),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _backBtnBg,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: _activeGreen),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ],
              ),

              // ── Content ────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'OTP Verification',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            color: _titleColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        CustomPaint(
                          size: const Size(40, 40),
                          painter: LeafIconPainter(isDark: _isDark),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Enter the 4-digit code sent to your email',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: _subtitleColor),
                    ),

                    const SizedBox(height: 36),

                    // OTP boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        4,
                        (i) => _OtpBox(
                          controller: _otpControllers[i],
                          autoFocus: i == 0,
                          activeGreen: _activeGreen,
                          isDark: _isDark,
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    ElevatedButton(
                      onPressed: () {
                        final otp = _otpControllers.map((e) => e.text).join();
                        debugPrint('Entered OTP: $otp');
                        Navigator.pop(context);
                        Navigator.pop(context);
                        successBar(
                          context,
                          'Check Your Mail for Password Reset Link',
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _activeGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Verify OTP',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextButton(
                      onPressed: () => successBar(
                        context,
                        'OTP resent successfully. Check your email.',
                      ),
                      child: Text(
                        'Resend OTP',
                        style: TextStyle(
                          color: _activeGreen,
                          fontWeight: FontWeight.w500,
                        ),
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

// ─────────────────────────────────────────────────────────────────────────────
// OTP BOX
// ─────────────────────────────────────────────────────────────────────────────

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final bool autoFocus;
  final Color activeGreen;
  final bool isDark;

  const _OtpBox({
    required this.controller,
    required this.activeGreen,
    required this.isDark,
    this.autoFocus = false,
  });

  @override
  Widget build(BuildContext context) {
    final fillColor = isDark ? AppColors.darkSurface2 : const Color(0xFFE8F5E9);
    final textColor = activeGreen;
    final borderColor = isDark ? AppColors.darkBorder : Colors.transparent;

    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: TextField(
        controller: controller,
        autofocus: autoFocus,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onChanged: (value) {
          if (value.isNotEmpty) FocusScope.of(context).nextFocus();
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED — WAVE CLIPPER
// ─────────────────────────────────────────────────────────────────────────────

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 60);
    path.quadraticBezierTo(
      size.width / 4,
      size.height,
      size.width / 2,
      size.height - 30,
    );
    path.quadraticBezierTo(
      size.width * 3 / 4,
      size.height - 60,
      size.width,
      size.height - 20,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED — LEAF ICON PAINTER
// ─────────────────────────────────────────────────────────────────────────────

class LeafIconPainter extends CustomPainter {
  final bool isDark;
  const LeafIconPainter({this.isDark = false});

  @override
  void paint(Canvas canvas, Size size) {
    // Use brighter green on dark backgrounds so the icon is visible
    final Color leafStart = isDark
        ? AppColors.leafGreenDark
        : const Color(0xFF66BB6A);
    final Color leafEnd = isDark
        ? AppColors.leafGreenDarkMuted
        : const Color(0xFF2E7D32);

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        colors: [leafStart, leafEnd],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    // First leaf
    final path1 = Path();
    path1.moveTo(size.width * 0.3, size.height * 0.5);
    path1.quadraticBezierTo(
      size.width * 0.15,
      size.height * 0.2,
      size.width * 0.4,
      size.height * 0.1,
    );
    path1.quadraticBezierTo(
      size.width * 0.45,
      size.height * 0.25,
      size.width * 0.3,
      size.height * 0.5,
    );
    canvas.drawPath(path1, paint);

    // Second leaf
    final path2 = Path();
    path2.moveTo(size.width * 0.5, size.height * 0.6);
    path2.quadraticBezierTo(
      size.width * 0.7,
      size.height * 0.4,
      size.width * 0.75,
      size.height * 0.25,
    );
    path2.quadraticBezierTo(
      size.width * 0.6,
      size.height * 0.45,
      size.width * 0.5,
      size.height * 0.6,
    );
    canvas.drawPath(path2, paint);

    // Stem
    final stemPaint = Paint()
      ..color = leafEnd
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final stemPath = Path();
    stemPath.moveTo(size.width * 0.4, size.height * 0.6);
    stemPath.lineTo(size.width * 0.5, size.height * 0.9);
    canvas.drawPath(stemPath, stemPaint);
  }

  @override
  bool shouldRepaint(LeafIconPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
