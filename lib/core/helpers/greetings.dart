import 'dart:async';
import 'package:flutter/material.dart';

/// A self-updating greeting that returns
/// "Good morning / afternoon / evening / night"
/// based on the current local time.
class TimeGreetingText extends StatefulWidget {
  /// Optional name to personalize the greeting, e.g. "Good morning, Swagata".
  final String? name;

  /// Text style for the greeting.
  final TextStyle? style;

  /// How often to re-check the time. Defaults to once per minute.
  final Duration tick;

  const TimeGreetingText({
    super.key,
    this.name,
    this.style,
    this.tick = const Duration(minutes: 1),
  });

  @override
  State<TimeGreetingText> createState() => _TimeGreetingTextState();
}

class _TimeGreetingTextState extends State<TimeGreetingText> {
  late String _greeting;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _greeting = _buildGreeting(DateTime.now());
    _startTicker();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTicker() {
    // First align to the next minute boundary so changes happen right on time.
    final now = DateTime.now();
    final initialDelay = Duration(seconds: 60 - now.second);
    _timer = Timer(initialDelay, () {
      if (!mounted) return;
      _tick(); // update once at the boundary
      _timer?.cancel();
      _timer = Timer.periodic(widget.tick, (_) => _tick());
    });
  }

  void _tick() {
    final next = _buildGreeting(DateTime.now());
    if (next != _greeting && mounted) {
      setState(() => _greeting = next);
    }
  }

  String _buildGreeting(DateTime now) {
    final h = now.hour; // 0..23
    String base;
    if (h < 12) {
      base = 'Good morning';
    } else if (h < 17) {
      base = 'Good afternoon';
    } else if (h < 21) {
      base = 'Good evening';
    } else {
      base = 'Good night';
    }
    if (widget.name == null || widget.name!.trim().isEmpty) return base;
    return '$base, ${widget.name!.trim()}';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: Text(
        _greeting,
        key: ValueKey(_greeting),
        style:
            widget.style ??
            Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
