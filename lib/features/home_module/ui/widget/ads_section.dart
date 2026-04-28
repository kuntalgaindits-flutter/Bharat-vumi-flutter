import 'dart:async';
import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────────────────────────────────────

class AdBanner {
  /// Main promotion/banner image displayed as the card background.
  final String promotionImage;

  /// Title text overlaid on the banner.
  final String title;

  /// Subtitle/description text overlaid on the banner.
  final String subtitle;

  /// CTA button label.
  final String ctaLabel;

  /// Callback when the banner is tapped.
  final VoidCallback? onTap;

  const AdBanner({
    required this.promotionImage,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    this.onTap,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// DEFAULT ADS — swap / replace with real data from a provider
// ─────────────────────────────────────────────────────────────────────────────

final List<AdBanner> defaultAds = [
  AdBanner(
    promotionImage: 'assets/temp/ad.jpg',
    title: 'Welcome Offer',
    subtitle: 'Get 30% off on your\nfirst order!',
    ctaLabel: 'Shop Now',
  ),
  AdBanner(
    promotionImage: 'assets/temp/ad.png',
    title: 'Monsoon Special',
    subtitle: 'Flat ₹150 off on\nall indoor plants',
    ctaLabel: 'Grab Deal',
  ),
  AdBanner(
    promotionImage: 'assets/temp/ad-2.jpg',
    title: 'Free Delivery',
    subtitle: 'On orders above\n₹299 — today only!',
    ctaLabel: 'Order Now',
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// WIDGET
// ─────────────────────────────────────────────────────────────────────── ──────

class AdsBannerCarousel extends StatefulWidget {
  /// Pass your own list of [AdBanner]s, or leave null to use [defaultAds].
  final List<AdBanner>? banners;

  /// How long each slide stays before auto-advancing. Default: 3.5 s.
  final Duration autoPlayInterval;

  /// Height of the carousel card. Default: 140.
  final double height;

  const AdsBannerCarousel({
    super.key,
    this.banners,
    this.autoPlayInterval = const Duration(milliseconds: 3500),
    this.height = 160,
  });

  @override
  State<AdsBannerCarousel> createState() => _AdsBannerCarouselState();
}

class _AdsBannerCarouselState extends State<AdsBannerCarousel> {
  late final PageController _pageCtrl;
  late final List<AdBanner> _banners;
  Timer? _timer;
  int _current = 0;

  // We use a large virtual page count so the user can swipe "infinitely"
  // in both directions. Real index = virtual % bannerCount.
  static const int _virtualCount = 10000;

  int get _startPage => (_virtualCount ~/ 2);

  @override
  void initState() {
    super.initState();
    _banners = widget.banners ?? defaultAds;
    _pageCtrl = PageController(initialPage: _startPage, viewportFraction: 0.92);
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.autoPlayInterval, (_) => _next());
  }

  void _next() {
    if (!_pageCtrl.hasClients) return;
    _pageCtrl.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  int _realIndex(int virtualPage) => virtualPage % _banners.length;

  @override
  void dispose() {
    _timer?.cancel();
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _pageCtrl,
            itemCount: _virtualCount,
            onPageChanged: (page) {
              setState(() => _current = _realIndex(page));
            },
            itemBuilder: (_, virtualPage) {
              final index = _realIndex(virtualPage);
              final ad = _banners[index];
              return _BannerCard(ad: ad, height: widget.height);
            },
          ),
        ),
        const SizedBox(height: 10),
        _DotsIndicator(count: _banners.length, current: _current),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BANNER CARD
// ─────────────────────────────────────────────────────────────────────────────

class _BannerCard extends StatelessWidget {
  final AdBanner ad;
  final double height;

  const _BannerCard({required this.ad, required this.height});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ad.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(22)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.asset(
            ad.promotionImage,
            fit: BoxFit.fitWidth,
            errorBuilder: (_, _, _) => Container(color: AppColors.leafGreen),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DOTS INDICATOR
// ─────────────────────────────────────────────────────────────────────────────

class _DotsIndicator extends StatelessWidget {
  final int count;
  final int current;

  const _DotsIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.leafGreen
                : AppColors.leafGreen.withOpacity(0.25),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
