import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ionicons/ionicons.dart';
import 'package:bharat_bhumi/core/constants/app_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────────────────────────────────────

enum CouponType { percent, flat, freeShipping, gift }

enum CouponStatus { active, expiringSoon, expired }

class CouponModel {
  final String code;
  final String title;
  final String description;
  final CouponType type;
  final CouponStatus status;
  final int discountValue;
  final int? minOrder;
  final int? maxCap;
  final String expiryDate;
  final String category;
  bool isSaved;

  CouponModel({
    required this.code,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    required this.discountValue,
    this.minOrder,
    this.maxCap,
    required this.expiryDate,
    required this.category,
    this.isSaved = false,
  });
}

class RewardTier {
  final String label;
  final int pointsRequired;
  final IconData icon;
  final Color color;

  const RewardTier({
    required this.label,
    required this.pointsRequired,
    required this.icon,
    required this.color,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class RewardsOffersScreen extends StatefulWidget {
  const RewardsOffersScreen({super.key});

  @override
  State<RewardsOffersScreen> createState() => _RewardsOffersScreenState();
}

class _RewardsOffersScreenState extends State<RewardsOffersScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tab;
  String _selectedCategory = 'All';

  final List<String> _categories = ['All', 'Plants', 'Pots', 'Accessories'];
  final int _userPoints = 2001;
  final int _nextTierPoints = 2999;
  final String _currentTier = 'Gold';

  static const _tiers = [
    RewardTier(
      label: 'Bronze',
      pointsRequired: 0,
      icon: Ionicons.shield_outline,
      color: Color(0xFFCD7F32),
    ),
    RewardTier(
      label: 'Silver',
      pointsRequired: 500,
      icon: Ionicons.shield_half_outline,
      color: Color(0xFF9E9E9E),
    ),
    RewardTier(
      label: 'Gold',
      pointsRequired: 2000,
      icon: Ionicons.shield_checkmark_outline,
      color: Color(0xFFFFC107),
    ),
    RewardTier(
      label: 'Platinum',
      pointsRequired: 5000,
      icon: Ionicons.diamond_outline,
      color: Color(0xFF7B68EE),
    ),
  ];

  final List<CouponModel> _coupons = [
    CouponModel(
      code: 'GREEN20',
      title: '20% Off on All Plants',
      description: 'Get flat 20% off on your entire plants order.',
      type: CouponType.percent,
      status: CouponStatus.active,
      discountValue: 20,
      minOrder: 499,
      maxCap: 300,
      expiryDate: '31 Mar 2026',
      category: 'Plants',
    ),
    CouponModel(
      code: 'FREESHIP',
      title: 'Free Delivery',
      description: 'No delivery charges on your next order.',
      type: CouponType.freeShipping,
      status: CouponStatus.active,
      discountValue: 0,
      minOrder: 299,
      expiryDate: '15 Apr 2026',
      category: 'All',
    ),
    CouponModel(
      code: 'POTS150',
      title: '₹150 Off on Pots',
      description: 'Flat ₹150 discount on ceramic and terracotta pots.',
      type: CouponType.flat,
      status: CouponStatus.expiringSoon,
      discountValue: 150,
      minOrder: 599,
      expiryDate: '22 Mar 2026',
      category: 'Pots',
    ),
    CouponModel(
      code: 'WELCOME30',
      title: '30% Welcome Offer',
      description: 'Exclusive 30% off for new members on first order.',
      type: CouponType.percent,
      status: CouponStatus.active,
      discountValue: 30,
      minOrder: 399,
      maxCap: 500,
      expiryDate: '30 Apr 2026',
      category: 'All',
      isSaved: true,
    ),
    CouponModel(
      code: 'TOOLS10',
      title: '10% Off on Accessories',
      description: 'Save 10% on gardening tools and accessories.',
      type: CouponType.percent,
      status: CouponStatus.active,
      discountValue: 10,
      minOrder: 199,
      expiryDate: '10 May 2026',
      category: 'Accessories',
    ),
    CouponModel(
      code: 'BHUMI50',
      title: 'Flat ₹50 Cashback',
      description: 'Earn ₹50 cashback directly to your wallet.',
      type: CouponType.flat,
      status: CouponStatus.expiringSoon,
      discountValue: 50,
      minOrder: 349,
      expiryDate: '25 Mar 2026',
      category: 'All',
    ),
    CouponModel(
      code: 'MONSOON25',
      title: 'Monsoon Special 25% Off',
      description: 'Celebrate the rains with 25% off on all orders.',
      type: CouponType.percent,
      status: CouponStatus.expired,
      discountValue: 25,
      minOrder: 499,
      maxCap: 400,
      expiryDate: '31 Jan 2026',
      category: 'All',
    ),
  ];

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  // ── Semantic helpers ──────────────────────────────────────────────────────
  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : AppColors.white;
  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);
  Color get _cardBg => _isDark ? AppColors.darkSurface2 : AppColors.gray3;
  Color get _cardBorder =>
      _isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.12);
  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
  Color get _tabBarBg => _isDark ? AppColors.darkSurface2 : AppColors.gray3;
  Color get _tabUnselectedText =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);
  Color get _chipUnselectedBg =>
      _isDark ? AppColors.darkSurface2 : AppColors.gray3;
  Color get _chipUnselectedBorder =>
      _isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.2);

  List<CouponModel> get _filtered => _selectedCategory == 'All'
      ? _coupons
      : _coupons
            .where(
              (c) => c.category == _selectedCategory || c.category == 'All',
            )
            .toList();

  List<CouponModel> get _activeCoupons =>
      _filtered.where((c) => c.status != CouponStatus.expired).toList();

  List<CouponModel> get _expiredCoupons =>
      _filtered.where((c) => c.status == CouponStatus.expired).toList();

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffold,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (_, __) => [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildRewardsCard()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: _buildTierProgress()),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
            SliverToBoxAdapter(child: _buildCouponHeader()),
          ],
          body: _buildCouponBody(),
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20,
              color: _subtitleColor,
            ),
          ),
          Text(
            'Rewards & Offers',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _tierGradient[0].withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Ionicons.star, size: 14, color: _tierGradient[0]),
                const SizedBox(width: 5),
                Text(
                  '$_userPoints pts',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _tierGradient[0],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Color> get _tierGradient {
    switch (_currentTier) {
      case 'Bronze':
        return [const Color(0xFFCD7F32), const Color(0xFFE8A45A)];
      case 'Gold':
        return [const Color(0xFFD4930A), const Color(0xFFFFC107)];
      case 'Platinum':
        return [const Color(0xFF5C4FCE), const Color(0xFF9B8FEE)];
      default:
        return [const Color(0xFF757575), const Color(0xFFB0B0B0)];
    }
  }

  // ── Rewards summary card ──────────────────────────────────────────────────

  Widget _buildRewardsCard() {
    final gc = _tierGradient;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gc,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: gc[0].withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Ionicons.diamond_outline,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_currentTier Member',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(
                    'Your Rewards',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Available',
                    style: TextStyle(fontSize: 11, color: Colors.white60),
                  ),
                  Text(
                    '$_userPoints',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  const Text(
                    'points',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_nextTierPoints - _userPoints} pts to Gold',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$_userPoints / $_nextTierPoints',
                style: const TextStyle(fontSize: 12, color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _userPoints / _nextTierPoints,
              minHeight: 7,
              backgroundColor: Colors.white.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _RewardStat(
                label: 'Earned',
                value: '2,400',
                icon: Ionicons.trending_up_outline,
              ),
              _statDivider(),
              _RewardStat(
                label: 'Redeemed',
                value: '1,160',
                icon: Ionicons.gift_outline,
              ),
              _statDivider(),
              _RewardStat(
                label: 'Expiring',
                value: '80',
                icon: Ionicons.time_outline,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statDivider() => Container(
    width: 1,
    height: 32,
    margin: const EdgeInsets.symmetric(horizontal: 8),
    color: Colors.white.withOpacity(0.25),
  );

  // ── Tier progress ─────────────────────────────────────────────────────────

  Widget _buildTierProgress() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel('MEMBERSHIP TIERS'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _cardBorder, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _tiers.map((tier) {
                final currentIdx = _tiers.indexWhere(
                  (t) => t.label == _currentTier,
                );
                final tierIdx = _tiers.indexOf(tier);
                return _TierBadge(
                  tier: tier,
                  isActive: tier.label == _currentTier,
                  isPast: tierIdx < currentIdx,
                  isNext: tierIdx == currentIdx + 1,
                  isDark: _isDark,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ── Coupon section header ─────────────────────────────────────────────────

  Widget _buildCouponHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: _SectionLabel('COUPONS & DEALS'),
        ),
        SizedBox(
          height: 40,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final cat = _categories[i];
              final active = _selectedCategory == cat;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: active ? _activeGreen : _chipUnselectedBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: active ? _activeGreen : _chipUnselectedBorder,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      cat,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: active ? Colors.white : _subtitleColor,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: _tabBarBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tab,
              indicator: BoxDecoration(
                color: _activeGreen,
                borderRadius: BorderRadius.circular(10),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: _tabUnselectedText,
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Active'),
                      const SizedBox(width: 6),
                      _TabBadge(count: _activeCoupons.length),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Expired'),
                      const SizedBox(width: 6),
                      _TabBadge(count: _expiredCoupons.length, isExpired: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildCouponBody() {
    return TabBarView(
      controller: _tab,
      children: [
        _CouponList(
          coupons: _activeCoupons,
          onSaveToggle: (c) => setState(() => c.isSaved = !c.isSaved),
          emptyMessage: 'No active coupons in this category',
        ),
        _CouponList(
          coupons: _expiredCoupons,
          onSaveToggle: null,
          emptyMessage: 'No expired coupons',
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SUB-WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: isDark ? AppColors.darkSecondaryText : const Color(0xff435B71),
        letterSpacing: 0.8,
      ),
    );
  }
}

class _RewardStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  const _RewardStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white70, size: 15),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.white60),
          ),
        ],
      ),
    );
  }
}

class _TierBadge extends StatelessWidget {
  final RewardTier tier;
  final bool isActive;
  final bool isPast;
  final bool isNext;
  final bool isDark;

  const _TierBadge({
    required this.tier,
    required this.isActive,
    required this.isPast,
    required this.isNext,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final inactiveIconColor = isDark
        ? AppColors.darkSecondaryText
        : AppColors.gray7;
    final inactiveBg = isDark ? AppColors.darkSurface3 : Colors.white;

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: isActive ? 54 : 44,
          height: isActive ? 54 : 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? tier.color.withOpacity(0.15)
                : isPast
                ? activeGreen.withOpacity(0.08)
                : inactiveBg,
            border: Border.all(
              color: isActive
                  ? tier.color
                  : isPast
                  ? activeGreen.withOpacity(0.35)
                  : inactiveIconColor,
              width: isActive ? 2.5 : 1.5,
            ),
          ),
          child: Icon(
            isPast ? Icons.check_rounded : tier.icon,
            size: isActive ? 24 : 20,
            color: isActive
                ? tier.color
                : isPast
                ? activeGreen
                : inactiveIconColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          tier.label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            color: isActive
                ? tier.color
                : isPast
                ? activeGreen
                : isDark
                ? AppColors.darkSecondaryText
                : AppColors.colorPrimaryText,
          ),
        ),
        Text(
          tier.pointsRequired == 0 ? 'Start' : '${tier.pointsRequired}+',
          style: TextStyle(
            fontSize: 10,
            color: isActive
                ? tier.color.withOpacity(0.7)
                : isDark
                ? AppColors.darkDisabledText
                : AppColors.gray7,
          ),
        ),
      ],
    );
  }
}

class _TabBadge extends StatelessWidget {
  final int count;
  final bool isExpired;
  const _TabBadge({required this.count, this.isExpired = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: isExpired
            ? Colors.grey.withOpacity(0.2)
            : Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$count',
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      ),
    );
  }
}

// ── Coupon list ───────────────────────────────────────────────────────────────

class _CouponList extends StatelessWidget {
  final List<CouponModel> coupons;
  final ValueChanged<CouponModel>? onSaveToggle;
  final String emptyMessage;

  const _CouponList({
    required this.coupons,
    required this.onSaveToggle,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (coupons.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Ionicons.pricetag_outline,
              size: 52,
              color: isDark ? AppColors.darkSecondaryText : AppColors.gray7,
            ),
            const SizedBox(height: 14),
            Text(
              emptyMessage,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkSecondaryText
                    : AppColors.colorPrimaryText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      itemCount: coupons.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (ctx, i) => _CouponCard(
        coupon: coupons[i],
        onSaveToggle: onSaveToggle != null
            ? () => onSaveToggle!(coupons[i])
            : null,
      ),
    );
  }
}

// ── Coupon card ───────────────────────────────────────────────────────────────

class _CouponCard extends StatelessWidget {
  final CouponModel coupon;
  final VoidCallback? onSaveToggle;
  const _CouponCard({required this.coupon, this.onSaveToggle});

  Color get _typeColor {
    switch (coupon.type) {
      case CouponType.percent:
        return AppColors.leafGreen;
      case CouponType.flat:
        return const Color(0xFF1565C0);
      case CouponType.freeShipping:
        return const Color(0xFF6A1B9A);
      case CouponType.gift:
        return const Color(0xFFE65100);
    }
  }

  // Slightly brightened for dark surfaces
  Color _typeColorFor(bool isDark) {
    if (!isDark) return _typeColor;
    switch (coupon.type) {
      case CouponType.percent:
        return AppColors.leafGreenDark;
      case CouponType.flat:
        return const Color(0xFF42A5F5);
      case CouponType.freeShipping:
        return const Color(0xFFCE93D8);
      case CouponType.gift:
        return const Color(0xFFFFB74D);
    }
  }

  String get _discountLabel {
    switch (coupon.type) {
      case CouponType.percent:
        return '${coupon.discountValue}%\nOFF';
      case CouponType.flat:
        return '₹${coupon.discountValue}\nOFF';
      case CouponType.freeShipping:
        return 'FREE\nSHIP';
      case CouponType.gift:
        return 'GIFT';
    }
  }

  bool get _isExpired => coupon.status == CouponStatus.expired;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tc = _typeColorFor(isDark);
    final cardBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final expiredBadgeBg = isDark ? AppColors.darkSurface3 : AppColors.gray3;
    final expiredBadgeText = isDark
        ? AppColors.darkSecondaryText
        : AppColors.colorPrimaryText;
    final codeBg = isDark ? AppColors.darkSurface3 : AppColors.gray3;
    final expiredBorderColor = isDark ? AppColors.darkBorder : AppColors.gray7;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);

    return Opacity(
      opacity: _isExpired ? 0.55 : 1.0,
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isExpired ? expiredBorderColor : tc.withOpacity(0.25),
            width: 1.5,
          ),
          boxShadow: _isExpired
              ? []
              : [
                  BoxShadow(
                    color: tc.withOpacity(isDark ? 0.12 : 0.07),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          children: [
            // ── Main body ───────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Discount badge
                  Container(
                    width: 66,
                    height: 66,
                    decoration: BoxDecoration(
                      color: _isExpired ? expiredBadgeBg : tc.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _isExpired
                            ? expiredBorderColor
                            : tc.withOpacity(0.2),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        _discountLabel,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: coupon.type == CouponType.freeShipping
                              ? 10
                              : 14,
                          fontWeight: FontWeight.w800,
                          color: _isExpired ? expiredBadgeText : tc,
                          height: 1.25,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                coupon.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: titleColor,
                                ),
                              ),
                            ),
                            if (coupon.status == CouponStatus.expiringSoon)
                              Container(
                                margin: const EdgeInsets.only(left: 6),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.orange.withOpacity(0.15)
                                      : Colors.orange.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isDark
                                        ? Colors.orange.withOpacity(0.4)
                                        : Colors.orange.shade200,
                                  ),
                                ),
                                child: Text(
                                  'Expiring Soon',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? Colors.orange.shade300
                                        : Colors.orange.shade700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          coupon.description,
                          style: TextStyle(
                            fontSize: 12,
                            color: subtitleColor,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            if (coupon.minOrder != null)
                              _TermChip(
                                icon: Ionicons.cart_outline,
                                label: 'Min ₹${coupon.minOrder}',
                              ),
                            if (coupon.maxCap != null)
                              _TermChip(
                                icon: Ionicons.arrow_up_circle_outline,
                                label: 'Upto ₹${coupon.maxCap}',
                              ),
                            _TermChip(
                              icon: Ionicons.calendar_outline,
                              label: coupon.expiryDate,
                              isExpiry: true,
                              isExpired: _isExpired,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Dashed separator ─────────────────────────────────────────
            _DashedDivider(color: _isExpired ? expiredBorderColor : tc),

            // ── Code + actions ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: _isExpired ? codeBg : tc.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _isExpired
                            ? expiredBorderColor
                            : tc.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      coupon.code,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: _isExpired ? expiredBadgeText : tc,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (!_isExpired)
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: coupon.code));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${coupon.code} copied!',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor: tc,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: tc.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Ionicons.copy_outline, size: 14, color: tc),
                            const SizedBox(width: 5),
                            Text(
                              'Copy',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: tc,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const Spacer(),
                  if (!_isExpired && onSaveToggle != null)
                    GestureDetector(
                      onTap: onSaveToggle,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: Icon(
                          coupon.isSaved
                              ? Ionicons.bookmark
                              : Ionicons.bookmark_outline,
                          key: ValueKey(coupon.isSaved),
                          size: 22,
                          color: coupon.isSaved ? tc : subtitleColor,
                        ),
                      ),
                    ),
                  if (_isExpired)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: expiredBadgeBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Expired',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: expiredBadgeText,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Term chip ─────────────────────────────────────────────────────────────────

class _TermChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isExpiry;
  final bool isExpired;

  const _TermChip({
    required this.icon,
    required this.label,
    this.isExpiry = false,
    this.isExpired = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final neutralBg = isDark ? AppColors.darkSurface3 : AppColors.gray3;
    final neutralText = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final neutralIcon = isDark ? AppColors.darkDisabledText : AppColors.gray7;
    final expiryBg = isDark
        ? Colors.orange.withOpacity(0.12)
        : Colors.orange.shade50;
    final expiryText = isDark ? Colors.orange.shade300 : Colors.orange.shade700;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isExpired
            ? neutralBg
            : isExpiry
            ? expiryBg
            : neutralBg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 11,
            color: isExpired
                ? neutralIcon
                : isExpiry
                ? expiryText
                : neutralText,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isExpired
                  ? neutralIcon
                  : isExpiry
                  ? expiryText
                  : neutralText,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Dashed divider ────────────────────────────────────────────────────────────

class _DashedDivider extends StatelessWidget {
  final Color color;
  const _DashedDivider({required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 1),
      painter: _DashedLinePainter(color: color),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const dashWidth = 6.0;
    const dashSpace = 5.0;
    double startX = 0;
    final paint = Paint()
      ..color = color.withOpacity(0.35)
      ..strokeWidth = 1.2;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
