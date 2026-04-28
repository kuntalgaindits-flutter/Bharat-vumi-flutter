import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/features/cart/ui/provider/cart_provider.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/product_provider.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ionicons/ionicons.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  List<ProductModel> _results = [];
  bool _hasSearched = false;

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;
  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : AppColors.white;
  Color get _appBarBg => _isDark ? AppColors.darkSurface1 : AppColors.white;
  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);
  Color get _inputFill => _isDark ? AppColors.darkSurface2 : AppColors.offWhite;
  Color get _inputBorder =>
      _isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.2);
  Color get _inputText =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get _inputHint =>
      _isDark ? AppColors.darkSecondaryText : Colors.grey.shade400;
  Color get _inputIcon =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    setState(() => _hasSearched = query.isNotEmpty);

    if (query.isEmpty) {
      setState(() => _results = []);
      return;
    }

    final products = ref.read(productListProvider).value ?? [];
    final lower = query.toLowerCase();

    setState(() {
      _results = products.where((p) {
        return p.name.toLowerCase().contains(lower) ||
            p.category.toLowerCase().contains(lower) ||
            p.description.toLowerCase().contains(lower);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffold,
      appBar: AppBar(
        backgroundColor: _appBarBg,
        surfaceTintColor: _appBarBg,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: _subtitleColor, size: 24),
        ),
        titleSpacing: 0,
        title: Container(
          height: 48,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: _inputFill,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _inputBorder),
          ),
          child: TextField(
            controller: _searchController,
            focusNode: _focusNode,
            onChanged: _onSearch,
            style: TextStyle(fontSize: 15, color: _inputText),
            decoration: InputDecoration(
              hintText: 'Search plants...',
              hintStyle: TextStyle(color: _inputHint, fontSize: 15),
              prefixIcon: Icon(
                Ionicons.search_outline,
                color: _inputIcon,
                size: 22,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        _onSearch('');
                      },
                      icon: Icon(
                        Ionicons.close_circle,
                        color: _inputIcon,
                        size: 20,
                      ),
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (!_hasSearched) {
      return _buildEmptyState(
        icon: Ionicons.search_outline,
        title: 'Search for plants',
        subtitle: 'Find indoor plants, flowers, succulents and more',
      );
    }

    if (_results.isEmpty) {
      return _buildEmptyState(
        icon: Ionicons.leaf_outline,
        title: 'No results found',
        subtitle: 'Try a different search term',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _results.length,
      itemBuilder: (_, index) => _SearchResultCard(product: _results[index]),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _activeGreen.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 48, color: _activeGreen),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: _titleColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(fontSize: 14, color: _subtitleColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SEARCH RESULT CARD
// ─────────────────────────────────────────────────────────────────────────────

class _SearchResultCard extends ConsumerWidget {
  final ProductModel product;
  const _SearchResultCard({required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    final isWishlisted = ref.watch(
      wishlistProvider.select((ids) => ids.contains(product.id)),
    );
    final isInCart = ref.watch(
      cartProvider.select(
        (asyncCart) =>
            (asyncCart.value ?? []).any((item) => item.productId == product.id),
      ),
    );

    final cardBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final cardBorder = isDark
        ? AppColors.darkBorder
        : AppColors.leafGreen.withOpacity(0.1);
    final cardShadow = isDark
        ? Colors.black.withOpacity(0.25)
        : AppColors.leafGreen.withOpacity(0.06);
    final imageBg = isDark
        ? AppColors.darkSurface3
        : AppColors.cardBackgroundLight;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final favColor = isWishlisted ? Colors.red.shade400 : activeGreen;
    final cartIconColor = isInCart
        ? activeGreen
        : isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final cartBg = isInCart ? activeGreen.withOpacity(0.12) : null;

    return GestureDetector(
      onTap: () {
        ref.read(selectedProductProvider.notifier).select(product);
        Navigator.pushNamed(context, '/product');
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: cardBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: cardShadow,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // ── Product image ──────────────────────────────────────
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: imageBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: product.image.isNotEmpty
                    ? Image.asset(
                        product.image,
                        fit: BoxFit.cover,
                        color: isDark ? Colors.white.withOpacity(0.88) : null,
                        colorBlendMode: isDark ? BlendMode.modulate : null,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.local_florist,
                          color: activeGreen,
                          size: 32,
                        ),
                      )
                    : Icon(Icons.local_florist, color: activeGreen, size: 32),
              ),
            ),
            const SizedBox(width: 14),

            // ── Details ───────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.size.isNotEmpty ? product.size : 'Standard',
                    style: TextStyle(fontSize: 13, color: subtitleColor),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '₹${product.price.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: activeGreen,
                        ),
                      ),
                      const Spacer(),
                      // Wishlist
                      _ActionIcon(
                        icon: isWishlisted
                            ? Ionicons.heart
                            : Ionicons.heart_outline,
                        color: favColor,
                        onTap: () => ref
                            .read(wishlistProvider.notifier)
                            .toggle(product.id),
                      ),
                      const SizedBox(width: 8),
                      // Cart
                      _ActionIcon(
                        icon: isInCart
                            ? Ionicons.checkmark_circle
                            : Ionicons.cart_outline,
                        color: cartIconColor,
                        bgColor: cartBg,
                        onTap: () {
                          if (!isInCart) {
                            ref
                                .read(cartProvider.notifier)
                                .addToCart(product.id);
                          }
                        },
                      ),
                    ],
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

// ─────────────────────────────────────────────────────────────────────────────
// ACTION ICON
// ─────────────────────────────────────────────────────────────────────────────

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color? bgColor;
  final VoidCallback onTap;

  const _ActionIcon({
    required this.icon,
    required this.color,
    this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: bgColor ?? Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}
