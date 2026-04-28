import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/screen_sizes.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlantProductCard extends ConsumerWidget {
  final ProductModel product;
  final Color color;
  final VoidCallback? onFavoriteTap;

  const PlantProductCard({
    super.key,
    this.onFavoriteTap,
    required this.color,
    required this.product,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(wishlistProvider).contains(product.id);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xFF0A2540);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xFF5F6B7A);
    final favBgColor = isDark ? AppColors.darkSurface2 : Colors.white;
    final favIconColor = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return Container(
      height: 150,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ── Main Card ─────────────────────────────────────────────
          Positioned.fill(
            top: 24,
            child: Container(
              decoration: BoxDecoration(
                color: color.withValues(
                  alpha: isDark ? 0.35 : 0.5,
                ), // 👈 softer on dark
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 140),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          product.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: titleColor, // 👈
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.category,
                          style: TextStyle(
                            fontSize: 13,
                            color: subtitleColor, // 👈
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '₹ ${product.price}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: titleColor, // 👈
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Floating Image ────────────────────────────────────────
          Positioned(
            left: 0,
            top: -5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                product.image,
                height: 125,
                width: 125,
                fit: BoxFit.cover,
                // slight dim on dark mode so image doesn't look out of place
                color: isDark ? Colors.white.withValues(alpha: 0.88) : null,
                colorBlendMode: isDark ? BlendMode.modulate : null,
              ),
            ),
          ),

          // ── Wishlist Icon ─────────────────────────────────────────
          Positioned(
            bottom: 6,
            left: 6,
            child: GestureDetector(
              onTap: onFavoriteTap,
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: favBgColor, // 👈
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  size: 22,
                  color: favIconColor, // 👈
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
