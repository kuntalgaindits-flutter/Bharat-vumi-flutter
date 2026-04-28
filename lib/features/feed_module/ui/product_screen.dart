import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:bharat_bhumi/core/helpers/screen_sizes.dart';
import 'package:bharat_bhumi/core/helpers/screen_wrapper.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:bharat_bhumi/features/cart/ui/provider/cart_provider.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/categories_provider.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/product_provider.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  ConsumerState<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  int _qty = 1;

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : AppColors.white;
  Color get _cardBg =>
      _isDark ? AppColors.darkSurface2 : AppColors.cardBackgroundLight;
  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);
  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
  Color get _overviewValueColor =>
      _isDark ? AppColors.leafGreenDark : const Color(0xff0D986A);
  Color get _iconBtnBg => _isDark ? AppColors.darkSurface3 : AppColors.white;
  Color get _qtyBg =>
      _isDark ? AppColors.darkSurface3 : const Color(0xFFF5F5F5);
  Color get _qtyBorder =>
      _isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.2);
  Color get _bottomBarBg => _isDark ? AppColors.darkSurface1 : AppColors.white;

  // ── Helpers ───────────────────────────────────────────────────────────

  Widget _buildLabel(String label, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: _subtitleColor, fontSize: 16)),
          Text(value, style: TextStyle(color: _titleColor, fontSize: 19)),
        ],
      ),
    );
  }

  Widget _buildActionBtn({
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: ScreenUtils().screenHeight(context) * 0.07,
        width: ScreenUtils().screenHeight(context) * 0.07,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Icon(icon, color: iconColor, size: isActive ? 28 : 24),
        ),
      ),
    );
  }

  Widget _buildOverviewItemWidget(String icon, String label, String value) {
    return Column(
      spacing: 10,
      children: [
        Image.asset(
          icon,
          height: 28,
          width: 28,
          color: _isDark ? AppColors.darkPrimaryText : null,
          colorBlendMode: _isDark ? BlendMode.srcIn : null,
        ),
        Text(label, style: TextStyle(color: _subtitleColor, fontSize: 14)),
        Text(value, style: TextStyle(color: _overviewValueColor, fontSize: 18)),
      ],
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final product = ref.watch(selectedProductProvider);

    return Scaffold(
      backgroundColor: _scaffold,
      body: CommonScreenWrapper(
        body: Column(
          children: [
            _buildProductCard(product ?? ProductModel.empty()),
            _buildProductOverview(product ?? ProductModel.empty()),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: _buildBottomBar(product ?? ProductModel.empty()),
      ),
    );
  }

  // ── Product card ───────────────────────────────────────────────────────

  Widget _buildProductCard(ProductModel product) {
    final category = ref.watch(categoryByIdProvider(product.category));

    return Container(
      height: ScreenUtils().screenHeight(context) * 0.52,
      padding: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(50)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 28,
                      color: _subtitleColor,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.search, size: 28, color: _subtitleColor),
                  Icon(Ionicons.share_social, size: 28, color: _subtitleColor),
                  sizeVer(5),
                ],
              ),

              sizeHor(10),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      category?.name ?? "N/A",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: _subtitleColor,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 25,
                    width: 60,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: _activeGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.star, color: Colors.white, size: 18),
                        sizeVer(5),
                        Text(
                          product.rating.toString(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  product.name,
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Montserrat',
                    color: _titleColor,
                  ),
                ),
              ),

              _buildLabel(context.t.priceLabel, '₹ ${product.price}'),
              _buildLabel(context.t.sizeLabel, product.size),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Consumer(
                      builder: (context, ref, _) {
                        final isWishlisted = ref.watch(
                          wishlistProvider.select(
                            (ids) => ids.contains(product.id),
                          ),
                        );
                        return _buildActionBtn(
                          icon: isWishlisted
                              ? Ionicons.heart
                              : Ionicons.heart_outline,
                          bgColor: _iconBtnBg,
                          iconColor: _activeGreen,
                          isActive: isWishlisted,
                          onTap: () => ref
                              .read(wishlistProvider.notifier)
                              .toggle(product.id),
                        );
                      },
                    ),
                    sizeVer(15),
                    Consumer(
                      builder: (context, ref, _) {
                        final isInCart = ref.watch(
                          cartProvider.select(
                            (asyncCart) => (asyncCart.value ?? []).any(
                              (item) => item.productId == product.id,
                            ),
                          ),
                        );
                        return _buildActionBtn(
                          icon: isInCart
                              ? Ionicons.checkmark_circle
                              : Icons.shopping_cart,
                          bgColor: isInCart
                              ? _activeGreen.withOpacity(0.12)
                              : _activeGreen,
                          iconColor: isInCart ? _activeGreen : AppColors.white,
                          onTap: () {
                            if (!isInCart) {
                              ref
                                  .read(cartProvider.notifier)
                                  .addToCart(product.id);
                              ref.invalidate(cartProvider);
                            }
                          },
                        );
                      },
                    ),
                    sizeVer(15),
                    // _buildActionBtn(
                    //   icon: Icons.view_in_ar_rounded,
                    //   bgColor: _iconBtnBg,
                    //   iconColor: _activeGreen,
                    //   onTap: () {
                    //     print("AR CLICKED");
                    //     Navigator.of(context).pushNamed(
                    //       RouteGenerator.kArView,
                    //       arguments: {
                    //         'productImage': product.image,
                    //         'productName': product.name,
                    //       },
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
            ],
          ),

          Positioned(
            bottom: -70,
            right: -55,
            child: Image.asset(
              product.image,
              height: ScreenUtils().screenHeight(context) * 0.6,
              width: ScreenUtils().screenWidth(context) * 0.8,
              color: _isDark ? Colors.white.withOpacity(0.85) : null,
              colorBlendMode: _isDark ? BlendMode.modulate : null,
            ),
          ),
        ],
      ),
    );
  }

  // ── Product overview ───────────────────────────────────────────────────

  Widget _buildProductOverview(ProductModel product) {
    return Container(
      height: ScreenUtils().screenHeight(context) * 0.4,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sizeHor(10),
          Text(
            context.t.overview,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
          sizeHor(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildOverviewItemWidget(
                'assets/images/icons/light.png',
                'LIGHT',
                product.overview.light,
              ),
              _buildOverviewItemWidget(
                'assets/images/icons/seed.png',
                'TEMPERATURE',
                product.overview.temperature,
              ),
              _buildOverviewItemWidget(
                'assets/images/icons/water.png',
                'WATER',
                product.overview.water,
              ),
            ],
          ),
          sizeHor(20),
          Text(
            context.t.about,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
          sizeHor(20),
          Text(
            product.description,
            style: TextStyle(
              fontSize: 16,
              color: _subtitleColor,
              fontWeight: FontWeight.normal,
              fontFamily: 'Montserrat',
            ),
          ),
        ],
      ),
    );
  }

  // ── Bottom bar: qty + add to cart ──────────────────────────────────────

  Widget _buildBottomBar(ProductModel product) {
    final totalPrice = product.price * _qty;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: _bottomBarBg,
        border: Border(
          top: BorderSide(
            color: _isDark ? AppColors.darkDivider : AppColors.divider,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(_isDark ? 0.3 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Qty controller ─────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: _qtyBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _qtyBorder, width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _QtyButton(
                  icon: Icons.remove,
                  onTap: () {
                    if (_qty > 1) setState(() => _qty--);
                  },
                  activeGreen: _activeGreen,
                  enabled: _qty > 1,
                  isDark: _isDark,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    '$_qty',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _titleColor,
                    ),
                  ),
                ),
                _QtyButton(
                  icon: Icons.add,
                  onTap: () => setState(() => _qty++),
                  activeGreen: _activeGreen,
                  enabled: true,
                  isDark: _isDark,
                ),
              ],
            ),
          ),

          const SizedBox(width: 14),

          // ── Add to cart / Go to cart ───────────────────────────
          Expanded(
            child: Consumer(
              builder: (context, ref, _) {
                final isInCart = ref.watch(
                  cartProvider.select(
                    (asyncCart) => (asyncCart.value ?? []).any(
                      (item) => item.productId == product.id,
                    ),
                  ),
                );

                return GestureDetector(
                  onTap: () {
                    if (isInCart) {
                      Navigator.pushNamed(context, '/cart');
                    } else {
                      for (var i = 0; i < _qty; i++) {
                        ref.read(cartProvider.notifier).addToCart(product.id);
                      }
                      ref.invalidate(cartProvider);
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: isInCart
                          ? null
                          : LinearGradient(
                              colors: _isDark
                                  ? [
                                      AppColors.leafGreenDark,
                                      AppColors.leafGreenDarkMuted,
                                    ]
                                  : [
                                      AppColors.leafGreen,
                                      AppColors.leafGreenLight,
                                    ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                      color: isInCart ? _activeGreen.withOpacity(0.12) : null,
                      borderRadius: BorderRadius.circular(14),
                      border: isInCart
                          ? Border.all(
                              color: _activeGreen.withOpacity(0.4),
                              width: 1.5,
                            )
                          : null,
                      boxShadow: isInCart
                          ? null
                          : [
                              BoxShadow(
                                color: _activeGreen.withOpacity(0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isInCart
                              ? Ionicons.checkmark_circle_outline
                              : Ionicons.cart_outline,
                          color: isInCart ? _activeGreen : Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isInCart
                              ? 'Go to Cart'
                              : '₹${totalPrice.toStringAsFixed(0)}  •  Add to Cart',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isInCart ? _activeGreen : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// QTY BUTTON
// ─────────────────────────────────────────────────────────────────────────────

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color activeGreen;
  final bool enabled;
  final bool isDark;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    required this.activeGreen,
    required this.enabled,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = enabled
        ? activeGreen
        : isDark
        ? AppColors.darkDisabledText
        : Colors.grey.shade300;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Icon(icon, size: 20, color: iconColor),
      ),
    );
  }
}
