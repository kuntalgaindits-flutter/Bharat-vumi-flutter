import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/screen_sizes.dart';
import 'package:bharat_bhumi/core/helpers/screen_wrapper.dart';
import 'package:bharat_bhumi/features/cart/ui/cart_screen.dart';
import 'package:bharat_bhumi/features/feed_module/ui/feed_screen.dart';
import 'package:bharat_bhumi/features/home_module/ui/widget/nav_bar_widget.dart';
import 'package:bharat_bhumi/features/profile_module/ui/profile_screen.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/wishlist_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  int _previousIndex = 0;

  final List<Widget> _pages = [
    FeedScreen(),
    WishlistScreen(),
    CartScreen(isHome: true),
    UserProfileScreen(isHome: true),
  ];

  void _onTabTapped(int i) {
    if (i == _index) return;
    setState(() {
      _previousIndex = _index;
      _index = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _onTabTapped(0);
      },
      child: Scaffold(
        body: _AnimatedPageSwitcher(
          index: _index,
          previousIndex: _previousIndex,
          pages: _pages,
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _index,
          onTap: _onTabTapped,
        ),
      ),
    );
  }
}

// ── Animated page switcher ────────────────────────────────────────────────────

class _AnimatedPageSwitcher extends StatefulWidget {
  final int index;
  final int previousIndex;
  final List<Widget> pages;

  const _AnimatedPageSwitcher({
    required this.index,
    required this.previousIndex,
    required this.pages,
  });

  @override
  State<_AnimatedPageSwitcher> createState() => _AnimatedPageSwitcherState();
}

class _AnimatedPageSwitcherState extends State<_AnimatedPageSwitcher>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideIn;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    _fadeIn = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    _slideIn = Tween<Offset>(
      begin: const Offset(0, 0.03), // subtle upward slide
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    _ctrl.value = 1.0; // start fully visible on first load
  }

  @override
  void didUpdateWidget(_AnimatedPageSwitcher old) {
    super.didUpdateWidget(old);
    if (widget.index != old.index) {
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return FadeTransition(
          opacity: _fadeIn,
          child: SlideTransition(
            position: _slideIn,
            child: widget.pages[widget.index],
          ),
        );
      },
    );
  }
}
