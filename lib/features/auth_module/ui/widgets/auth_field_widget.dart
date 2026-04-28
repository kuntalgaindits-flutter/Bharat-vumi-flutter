import 'package:flutter/material.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField>
    with SingleTickerProviderStateMixin {
  bool _hasError = false;
  String? _errorText;
  String? _internalError;

  late final AnimationController _animController;
  late final Animation<double> _expandAnim;
  bool _hasBeenValidated = false;

  static const double _radius = 12;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _expandAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _updateError(String? error) {
    if (!mounted) return;

    if (error != null) {
      setState(() {
        _hasError = true;
        _errorText = error;
      });
      _animController.forward();
    } else {
      setState(() {
        _hasError = false;
        _errorText = null;
      });
      _animController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _hasError
        ? const Color(0xFFFFF5F5)
        : const Color(0xFFE8F5E9);
    final iconColor = _hasError
        ? const Color(0xFFE53935)
        : const Color(0xFF2E7D32);

    final fieldRadius = _hasError
        ? const BorderRadius.only(
            topLeft: Radius.circular(_radius),
            topRight: Radius.circular(_radius),
          )
        : BorderRadius.circular(_radius);

    final border = OutlineInputBorder(
      borderRadius: fieldRadius,
      borderSide: BorderSide.none,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Input Field ───────────────────────────────────────────
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          decoration: BoxDecoration(color: bgColor, borderRadius: fieldRadius),
          child: ClipRRect(
            borderRadius: fieldRadius,
            child: TextFormField(
              controller: widget.controller,
              obscureText: widget.obscureText,
              keyboardType: widget.keyboardType,

              validator: (value) {
                final error = widget.validator?.call(value);

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _hasBeenValidated = true; // ✅ key line
                  _updateError(error);
                });

                return null;
              },

              onChanged: (value) {
                if (!_hasBeenValidated) return;

                final error = widget.validator?.call(value);
                _updateError(error);
              },

              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  color: iconColor.withOpacity(0.5),
                  fontSize: 14,
                ),
                prefixIcon: Icon(widget.prefixIcon, color: iconColor, size: 20),
                suffixIcon: widget.suffixIcon,

                border: border,
                enabledBorder: border,
                focusedBorder: border,
                focusedErrorBorder: border,

                errorText: null,
                errorStyle: const TextStyle(height: 0, fontSize: 0),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),
        ),

        // ── Error Tab ─────────────────────────────────────────────
        SizeTransition(
          sizeFactor: _expandAnim,
          axisAlignment: -1,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 7, 14, 9),
            decoration: const BoxDecoration(
              color: Color(0xFFE53935),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(_radius),
                bottomRight: Radius.circular(_radius),
              ),
            ),
            child: Text(
              _errorText ?? '',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
