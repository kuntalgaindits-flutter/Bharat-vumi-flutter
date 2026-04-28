// import 'package:bharat_bhumi/core/constants/app_colors.dart';
// import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
// import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
// import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:ionicons/ionicons.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class WishlistScreen extends ConsumerStatefulWidget {
//   const WishlistScreen({super.key});

//   @override
//   ConsumerState<WishlistScreen> createState() => _WishlistScreenState();
// }

// class _WishlistScreenState extends ConsumerState<WishlistScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final wishlistItems = ref.watch(wishlistProductsProvider);

//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildHeader(wishlistItems.length),
//             Expanded(
//               child: wishlistItems.isEmpty
//                   ? _buildEmptyWishlist()
//                   : GridView.builder(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 10,
//                       ),
//                       gridDelegate:
//                           const SliverGridDelegateWithFixedCrossAxisCount(
//                             crossAxisCount: 2,
//                             childAspectRatio: 0.66,
//                             crossAxisSpacing: 16,
//                             mainAxisSpacing: 16,
//                           ),
//                       itemCount: wishlistItems.length,
//                       itemBuilder: (context, index) {
//                         return _buildWishlistItem(wishlistItems[index], index);
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(int count) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           // IconButton(
//           //   onPressed: () => Navigator.pop(context),
//           //   icon: const Icon(
//           //     Icons.arrow_back_ios_new,
//           //     size: 24,
//           //     color: Color(0xff435B71),
//           //   ),
//           // ),
//           Text(
//             context.t.myWishlist,
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Color(0xff002140),
//             ),
//           ),
//           const Spacer(),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.leafGreen.withOpacity(0.2),
//                   AppColors.leafGreenLight.withOpacity(0.2),
//                 ],
//               ),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               children: [
//                 const Icon(
//                   Ionicons.heart,
//                   color: AppColors.leafGreen,
//                   size: 16,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   count.toString(),
//                   style: const TextStyle(
//                     color: AppColors.leafGreen,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildWishlistItem(ProductModel item, int index) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.cardBackgroundLight,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.15),
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Image Section
//           Stack(
//             children: [
//               Container(
//                 height: 128,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(20),
//                     topRight: Radius.circular(20),
//                   ),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(20),
//                     topRight: Radius.circular(20),
//                   ),
//                   child: Image.asset(
//                     item.image,
//                     fit: BoxFit.cover,
//                     width: double.infinity,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: AppColors.leafGreen.withOpacity(0.1),
//                         child: const Center(
//                           child: Icon(
//                             Icons.local_florist,
//                             color: AppColors.leafGreen,
//                             size: 60,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               // Heart Button
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: GestureDetector(
//                   onTap: () {
//                     ref.read(wishlistProvider.notifier).toggle(item.id);
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 10,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Ionicons.heart,
//                       color: Colors.red,
//                       size: 20,
//                     ),
//                   ),
//                 ),
//               ),
//               // Stock Status Badge
//               // if (!item.inStock)
//               //   Positioned(
//               //     top: 8,
//               //     left: 8,
//               //     child: Container(
//               //       padding: const EdgeInsets.symmetric(
//               //         horizontal: 10,
//               //         vertical: 4,
//               //       ),
//               //       decoration: BoxDecoration(
//               //         color: Colors.red.shade400,
//               //         borderRadius: BorderRadius.circular(12),
//               //       ),
//               //       child: const Text(
//               //         'Out of Stock',
//               //         style: TextStyle(
//               //           color: Colors.white,
//               //           fontSize: 10,
//               //           fontWeight: FontWeight.bold,
//               //         ),
//               //       ),
//               //     ),
//               //   ),
//             ],
//           ),
//           // Details Section
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: AppColors.leafGreen.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     item.category,
//                     style: const TextStyle(
//                       fontSize: 10,
//                       color: AppColors.leafGreen,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   item.name,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     const Icon(Icons.star, color: Colors.amber, size: 14),
//                     const SizedBox(width: 4),
//                     Text(
//                       item.rating.toString(),
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xff435B71),
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Container(
//                       width: 4,
//                       height: 4,
//                       decoration: const BoxDecoration(
//                         color: Color(0xff435B71),
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Text(
//                       'Size ${item.size}',
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xff435B71),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '₹${item.price}',
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.leafGreen,
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         // TODO : IMPLEMENT
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               AppColors.leafGreen,
//                               AppColors.leafGreenLight,
//                             ],
//                           ),

//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [
//                             BoxShadow(
//                               color: AppColors.leafGreen.withOpacity(0.3),
//                               blurRadius: 8,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Icon(
//                           Ionicons.cart_outline,
//                           color: Colors.white,
//                           size: 18,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEmptyWishlist() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(40),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.leafGreen.withOpacity(0.1),
//                   AppColors.leafGreenLight.withOpacity(0.1),
//                 ],
//               ),
//               shape: BoxShape.circle,
//             ),
//             child: Container(
//               padding: const EdgeInsets.all(30),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     AppColors.leafGreen.withOpacity(0.2),
//                     AppColors.leafGreenLight.withOpacity(0.2),
//                   ],
//                 ),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Ionicons.heart_outline,
//                 size: 80,
//                 color: AppColors.leafGreen,
//               ),
//             ),
//           ),
//           const SizedBox(height: 32),
//           Text(
//             context.t.yourWishlistIsEmpty,
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Color(0xff002140),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 40),
//             child: Text(
//               context.t.startAddingYourFavoritePlantsToCreateYourDreamGarden,
//               style: TextStyle(fontSize: 15, color: Color(0xff435B71)),
//               textAlign: TextAlign.center,
//             ),
//           ),
//           const SizedBox(height: 32),
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [AppColors.leafGreen, AppColors.leafGreenLight],
//               ),
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.leafGreen.withOpacity(0.3),
//                   blurRadius: 20,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: ElevatedButton.icon(
//               onPressed: () {},
//               icon: const Icon(Icons.explore, size: 20),
//               label: Text(
//                 context.t.explorePlants,
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.transparent,
//                 foregroundColor: Colors.white,
//                 shadowColor: Colors.transparent,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 32,
//                   vertical: 16,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class WishlistItem {
//   final String name;
//   final String category;
//   final double price;
//   final String size;
//   final double rating;
//   final String image;
//   final bool inStock;

//   WishlistItem({
//     required this.name,
//     required this.category,
//     required this.price,
//     required this.size,
//     required this.rating,
//     required this.image,
//     required this.inStock,
//   });
// }

import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WishlistScreen extends ConsumerStatefulWidget {
  const WishlistScreen({super.key});

  @override
  ConsumerState<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends ConsumerState<WishlistScreen> {
  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  // ── Semantic color helpers ───────────────────────────────────────────────
  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : AppColors.scaffoldBackground;

  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xff002140);

  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);

  Color get _cardBg =>
      _isDark ? AppColors.darkSurface2 : AppColors.cardBackgroundLight;

  Color get _cardBorder =>
      _isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.15);

  Color get _imageBg => _isDark ? AppColors.darkSurface1 : Colors.white;

  Color get _chipBg => _isDark
      ? AppColors.leafGreenDarkMuted.withOpacity(0.2)
      : AppColors.leafGreen.withOpacity(0.15);

  Color get _chipText =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

  Color get _favBg => _isDark ? AppColors.darkSurface3 : Colors.white;

  Color get _dotColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);

  @override
  Widget build(BuildContext context) {
    final wishlistItems = ref.watch(wishlistProductsProvider);

    return Scaffold(
      backgroundColor: _scaffold,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(wishlistItems.length),
            Expanded(
              child: wishlistItems.isEmpty
                  ? _buildEmptyWishlist()
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.66,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                      itemCount: wishlistItems.length,
                      itemBuilder: (context, index) =>
                          _buildWishlistItem(wishlistItems[index], index),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(int count) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text(
            context.t.myWishlist,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _activeGreen.withOpacity(0.2),
                  (_isDark
                          ? AppColors.leafGreenDarkMuted
                          : AppColors.leafGreenLight)
                      .withOpacity(0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Ionicons.heart, color: _activeGreen, size: 16),
                const SizedBox(width: 6),
                Text(
                  count.toString(),
                  style: TextStyle(
                    color: _activeGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistItem(ProductModel item, int index) {
    return Container(
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Image ─────────────────────────────────────────────────
          Stack(
            children: [
              Container(
                height: 128,
                decoration: BoxDecoration(
                  color: _imageBg,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: Image.asset(
                    item.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    color: _isDark ? Colors.white.withOpacity(0.88) : null,
                    colorBlendMode: _isDark ? BlendMode.modulate : null,
                    errorBuilder: (_, __, ___) => Container(
                      color: _activeGreen.withOpacity(0.1),
                      child: Center(
                        child: Icon(
                          Icons.local_florist,
                          color: _activeGreen,
                          size: 60,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Heart button
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () =>
                      ref.read(wishlistProvider.notifier).toggle(item.id),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _favBg,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(_isDark ? 0.4 : 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Ionicons.heart,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ── Details ───────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category chip
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _chipBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item.category,
                    style: TextStyle(
                      fontSize: 10,
                      color: _chipText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _titleColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      item.rating.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        color: _subtitleColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: _dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Size ${item.size}',
                      style: TextStyle(fontSize: 12, color: _subtitleColor),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${item.price}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _activeGreen,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _isDark
                                ? [
                                    AppColors.leafGreenDark,
                                    AppColors.leafGreenDarkMuted,
                                  ]
                                : [
                                    AppColors.leafGreen,
                                    AppColors.leafGreenLight,
                                  ],
                          ),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: _activeGreen.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Ionicons.cart_outline,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _activeGreen.withOpacity(0.1),
                  (_isDark
                          ? AppColors.leafGreenDarkMuted
                          : AppColors.leafGreenLight)
                      .withOpacity(0.1),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _activeGreen.withOpacity(0.2),
                    (_isDark
                            ? AppColors.leafGreenDarkMuted
                            : AppColors.leafGreenLight)
                        .withOpacity(0.2),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Ionicons.heart_outline,
                size: 80,
                color: _activeGreen,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            context.t.yourWishlistIsEmpty,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              context.t.startAddingYourFavoritePlantsToCreateYourDreamGarden,
              style: TextStyle(fontSize: 15, color: _subtitleColor),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _isDark
                    ? [AppColors.leafGreenDark, AppColors.leafGreenDarkMuted]
                    : [AppColors.leafGreen, AppColors.leafGreenLight],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _activeGreen.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.explore, size: 20),
              label: Text(
                context.t.explorePlants,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
