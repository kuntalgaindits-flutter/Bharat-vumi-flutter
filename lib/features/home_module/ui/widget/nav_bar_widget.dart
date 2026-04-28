import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface1 : Colors.white,
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.4)
                : Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkDivider : Colors.transparent,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            activeIcon: Icons.home_rounded,
            inactiveIcon: Icons.home_outlined,
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            activeIcon: Icons.favorite_rounded,
            inactiveIcon: Icons.favorite_outline_rounded,
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavItem(
            activeIcon: Icons.shopping_bag_rounded,
            inactiveIcon: Icons.shopping_bag_outlined,
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavItem(
            activeIcon: Icons.person_rounded,
            inactiveIcon: Icons.person_outlined,
            isActive: currentIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final IconData activeIcon;
  final IconData inactiveIcon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.activeIcon,
    required this.inactiveIcon,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _barWidth;
  late final Animation<double> _iconBounce;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _barWidth = Tween<double>(
      begin: 0,
      end: 24,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));

    _iconBounce = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.22,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.22,
          end: 1.08,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.08,
          end: 1.13,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 25,
      ),
    ]).animate(_ctrl);

    if (widget.isActive) _ctrl.value = 1.0;
  }

  @override
  void didUpdateWidget(_NavItem old) {
    super.didUpdateWidget(old);
    if (widget.isActive && !old.isActive) {
      _ctrl.forward(from: 0);
    } else if (!widget.isActive && old.isActive) {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final inactiveColor = isDark
        ? AppColors.darkSecondaryText
        : Colors.grey.shade400;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Indicator bar
              Container(
                height: 3,
                width: _barWidth.value,
                margin: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(
                  color: activeColor, // 👈
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              // Icon with crossfade + bounce
              Transform.scale(
                scale: widget.isActive ? _iconBounce.value : 1.0,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Opacity(
                      opacity: (1.0 - _ctrl.value).clamp(0.0, 1.0),
                      child: Icon(
                        widget.inactiveIcon,
                        size: 26,
                        color: inactiveColor,
                      ), // 👈
                    ),
                    Opacity(
                      opacity: _ctrl.value.clamp(0.0, 1.0),
                      child: Icon(
                        widget.activeIcon,
                        size: 26,
                        color: activeColor,
                      ), // 👈
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
