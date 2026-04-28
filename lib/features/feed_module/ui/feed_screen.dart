import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:bharat_bhumi/core/helpers/loader.dart';
import 'package:bharat_bhumi/core/helpers/screen_wrapper.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:bharat_bhumi/core/utils/auth_guard.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/categories_provider.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/product_provider.dart';
import 'package:bharat_bhumi/features/home_module/ui/widget/ads_section.dart';
import 'package:bharat_bhumi/features/home_module/ui/widget/product_card.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

enum SortOption { newest, priceLowHigh, priceHighLow, rating }

class _CategoryChip extends StatelessWidget {
  final String name;
  final String? iconPath;
  final bool isSelected;
  final bool isAll;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.name,
    required this.iconPath,
    required this.isSelected,
    required this.isAll,
    required this.isDarkMode,
    required this.onTap,
  });

  Color get _bgColor => isSelected
      ? (isDarkMode ? AppColors.leafGreenDark : AppColors.leafGreen)
      : (isDarkMode ? AppColors.darkSurface2 : const Color(0xFFE8F5E9));

  Color get _iconColor {
    if (isSelected) return AppColors.leafGreen;
    return isDarkMode ? Colors.white : AppColors.leafGreen;
  }

  Color get _textColor => isSelected
      ? Colors.white
      : (isDarkMode ? AppColors.leafGreenDark : AppColors.leafGreen);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 82,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.leafGreen.withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDarkMode ? AppColors.darkSurface1 : Colors.white,
              ),
              child: isAll
                  ? Icon(Icons.apps_rounded, size: 22, color: _iconColor)
                  : iconPath != null && iconPath!.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(iconPath!, color: _iconColor),
                    )
                  : Icon(Icons.category, size: 22, color: _iconColor),
            ),
            const SizedBox(height: 6),
            Text(
              name,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

extension SortOptionExtension on SortOption {
  String get label {
    switch (this) {
      case SortOption.newest:
        return 'Newest';
      case SortOption.priceLowHigh:
        return 'Price: Low-High';
      case SortOption.priceHighLow:
        return 'Price: High-Low';
      case SortOption.rating:
        return 'Top Rated';
    }
  }

  IconData get icon {
    switch (this) {
      case SortOption.newest:
        return Icons.schedule;
      case SortOption.priceLowHigh:
        return Icons.arrow_upward;
      case SortOption.priceHighLow:
        return Icons.arrow_downward;
      case SortOption.rating:
        return Icons.star_rounded;
    }
  }
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  int _selectedIndex = 0;
  String _selectedFilter = 'all';
  SortOption _sortOption = SortOption.newest;
  bool _showSortMenu = false;

  bool get _isDarkMode => Theme.of(context).brightness == Brightness.dark;

  Color get _cardColor =>
      _isDarkMode ? AppColors.darkSurface2 : const Color(0xFFC3D4D9);

  Color get _cardColorAlt =>
      _isDarkMode ? AppColors.darkSurface3 : const Color(0xFFC3DCB7);

  Color get _searchBarColor =>
      _isDarkMode ? AppColors.darkSurface2 : AppColors.white;

  Color get _searchBarBorderColor =>
      _isDarkMode ? AppColors.darkBorder : const Color(0xFF3E5C76);

  Color get _searchBarIconColor =>
      _isDarkMode ? AppColors.darkSecondaryText : const Color(0xFF3E5C76);

  Color get _sortBg => _isDarkMode ? AppColors.darkSurface2 : AppColors.white;

  Color get _sortBorderColor =>
      _isDarkMode ? AppColors.darkBorder : const Color(0xFFBDBDBD);

  Color get _sortTextColor =>
      _isDarkMode ? AppColors.darkPrimaryText : AppColors.primaryText;

  Color get _sortIconColor =>
      _isDarkMode ? AppColors.darkSecondaryText : AppColors.secondaryText;

  List<ProductModel> _applySort(List<ProductModel> products) {
    final sorted = List<ProductModel>.from(products);
    switch (_sortOption) {
      case SortOption.newest:
        // Default order (by id desc - newest first)
        return sorted.reversed.toList();
      case SortOption.priceLowHigh:
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighLow:
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.rating:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return sorted;
  }

  void _selectCategory(int index, {String? categoryId}) {
    setState(() {
      _selectedIndex = index;
      _selectedFilter = categoryId ?? 'all';
    });
  }

  void _selectSort(SortOption option) {
    setState(() {
      _sortOption = option;
      _showSortMenu = false;
    });
  }

  Widget _buildSortButton() {
    return GestureDetector(
      onTap: () => setState(() => _showSortMenu = !_showSortMenu),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _sortBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _sortBorderColor, width: 1.2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_sortOption.icon, size: 18, color: _sortIconColor),
            const SizedBox(width: 6),
            Text(
              _sortOption.label,
              style: TextStyle(fontSize: 13, color: _sortTextColor),
            ),
            const SizedBox(width: 4),
            Icon(
              _showSortMenu
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
              size: 18,
              color: _sortIconColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortMenu() {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: _isDarkMode ? AppColors.darkSurface2 : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _sortBorderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: SortOption.values.map((option) {
          final isSelected = _sortOption == option;
          return GestureDetector(
            onTap: () => _selectSort(option),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    option.icon,
                    size: 18,
                    color: isSelected ? AppColors.leafGreen : _sortIconColor,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    option.label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: isSelected ? AppColors.leafGreen : _sortTextColor,
                    ),
                  ),
                  const Spacer(),
                  if (isSelected)
                    Icon(Icons.check, size: 16, color: AppColors.leafGreen),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActiveFilters() {
    final filters = <String>[];
    if (_selectedFilter != 'all') {
      final cats = ref.read(categoryListItemProvider).value ?? [];
      final cat = cats.where((c) => c.id == _selectedFilter).firstOrNull;
      if (cat != null) filters.add(cat.name);
    }
    filters.add(_sortOption.label);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: filters.isEmpty ? 0 : 36,
      child: filters.isEmpty
          ? const SizedBox.shrink()
          : ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.leafGreen.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.leafGreen.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 14,
                        color: AppColors.leafGreen,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        filters[index],
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.leafGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildCategories() {
    final catAsync = ref.watch(categoryListItemProvider);
    return catAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (error, stackTrace) => errorGuard(
        context,
        error,
        onRefresh: () => ref.invalidate(categoryListItemProvider),
      ),
      data: (cats) {
        if (cats.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cats.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final isAll = index == 0;
              final category = isAll ? null : cats[index - 1];
              return _CategoryChip(
                name: isAll ? 'All' : category?.name ?? '',
                iconPath: category?.icon,
                isSelected: _selectedIndex == index,
                isAll: isAll,
                isDarkMode: _isDarkMode,
                onTap: () => _selectCategory(
                  index,
                  categoryId: isAll ? null : category?.id,
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildFeedList() {
    final productsAsync = ref.watch(productListProvider);

    return productsAsync.when(
      loading: () => loaderWidget(),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (data) {
        var products = _selectedFilter == 'all'
            ? List<ProductModel>.from(data)
            : data
                  .where((product) => product.category == _selectedFilter)
                  .toList();

        products = _applySort(products);

        if (products.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.eco_outlined,
                  size: 64,
                  color: _isDarkMode
                      ? AppColors.darkSecondaryText
                      : Colors.grey.shade400,
                ),
                const SizedBox(height: 16),
                Text(
                  'No plants found',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _isDarkMode
                        ? AppColors.darkSecondaryText
                        : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            ref.watch(categoryByIdProvider(product.category));

            return GestureDetector(
              onTap: () {
                ref.read(selectedProductProvider.notifier).select(product);
                Navigator.of(context).pushNamed('/product');
              },
              child: PlantProductCard(
                product: product,
                color: index % 2 == 0 ? _cardColor : _cardColorAlt,
                onFavoriteTap: () {
                  ref.read(wishlistProvider.notifier).toggle(product.id);
                },
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkMode
          ? AppColors.darkScaffoldBackground
          : AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 30,
              color: AppColors.leafGreen,
            ),
            SizedBox(width: 8),
            Text(
              context.t.appTitle,
              style: TextStyle(
                color: AppColors.leafGreen,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
              ),
            ),
            Spacer(),
            InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(RouteGenerator.kArView);
              },
              child: Icon(
                Icons.qr_code_scanner_rounded,
                color: AppColors.leafGreen,
                size: 32,
              ),
            ),
          ],
        ),
        backgroundColor: _isDarkMode
            ? AppColors
                  .darkSurface1 // 👈 was darkScaffoldBackground (same level, no depth)
            : AppColors.white,
        foregroundColor: _isDarkMode ? AppColors.darkPrimaryText : Colors.black,
        automaticallyImplyLeading: false,
        centerTitle: false,
      ),
      body: CommonScreenWrapper(
        containsScrollable: true,
        body: Column(
          children: [
            // Add your home screen content here
            AdsBannerCarousel(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/search'),
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: _searchBarColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _searchBarBorderColor,
                      width: 1.4,
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/search.png',
                        color: _searchBarIconColor,
                        height: 22,
                        width: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          context.t.search,
                          style: TextStyle(
                            color: _searchBarIconColor,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.crop_free,
                        color: _searchBarIconColor,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            _buildCategories(),

            // Sort bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Sort by',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _isDarkMode
                            ? AppColors.darkSecondaryText
                            : AppColors.secondaryText,
                      ),
                    ),
                  ),
                  _buildSortButton(),
                ],
              ),
            ),

            // Sort dropdown
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _showSortMenu ? _buildSortMenu() : const SizedBox.shrink(),
            ),

            // Active filters
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _buildActiveFilters(),
            ),

            const SizedBox(height: 8),

            _buildFeedList(),
          ],
        ),
      ),
    );
  }
}
