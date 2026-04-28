// import 'package:bharat_bhumi/core/constants/app_colors.dart';
// import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
// import 'package:bharat_bhumi/core/services/route_generator.dart';
// import 'package:bharat_bhumi/features/cart/model/cart_model.dart';
// import 'package:bharat_bhumi/features/cart/ui/provider/cart_provider.dart';

// import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
// import 'package:bharat_bhumi/features/feed_module/ui/provider/categories_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ionicons/ionicons.dart';

// class CartScreen extends ConsumerWidget {
//   final bool isHome;
//   const CartScreen({super.key, this.isHome = false});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final cartAsync = ref.watch(cartProvider);
//     final cartProducts = ref.watch(cartProductsProvider);

//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: cartAsync.when(
//           loading: () => const Center(
//             child: CircularProgressIndicator(color: AppColors.leafGreen),
//           ),
//           error: (err, _) => Center(
//             child: Text(
//               'Something went wrong.\n$err',
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Color(0xff435B71)),
//             ),
//           ),
//           data: (_) {
//             return Column(
//               children: [
//                 _AppBar(isHome: isHome, itemCount: cartProducts.length),
//                 Expanded(
//                   child: cartProducts.isEmpty
//                       ? _EmptyCart(isHome: isHome)
//                       : ListView.builder(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 10,
//                           ),
//                           itemCount: cartProducts.length,
//                           itemBuilder: (context, index) {
//                             final (product, quantity) = cartProducts[index];
//                             return _CartItemTile(
//                               product: product,
//                               quantity: quantity,
//                             );
//                           },
//                         ),
//                 ),
//                 if (cartProducts.isNotEmpty)
//                   _PriceSummary(cartProducts: cartProducts),
//                 if (cartProducts.isNotEmpty) const _CheckoutButton(),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // APP BAR
// // ─────────────────────────────────────────────────────────────────────────────

// class _AppBar extends StatelessWidget {
//   final bool isHome;
//   final int itemCount;

//   const _AppBar({required this.isHome, required this.itemCount});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           if (!isHome)
//             IconButton(
//               onPressed: () => Navigator.pop(context),
//               icon: const Icon(
//                 Icons.arrow_back_ios_new,
//                 size: 24,
//                 color: Color(0xff435B71),
//               ),
//             ),
//           Text(
//             context.t.myCart,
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
//               color: AppColors.leafGreen.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               '$itemCount ${context.t.items}',
//               style: const TextStyle(
//                 color: AppColors.leafGreen,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // CART ITEM TILE
// // ─────────────────────────────────────────────────────────────────────────────

// class _CartItemTile extends ConsumerWidget {
//   final ProductModel product;
//   final int quantity;

//   const _CartItemTile({required this.product, required this.quantity});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final notifier = ref.read(cartProvider.notifier);

//     final category = ref.watch(categoryByIdProvider(product.category));

//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.1),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         children: [
//           // Product image
//           Container(
//             height: 90,
//             width: 90,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.leafGreen.withOpacity(0.1),
//                   blurRadius: 10,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(16),
//               child: product.image != null && product.image!.isNotEmpty
//                   // ? Image.network(
//                   //     product.image!,
//                   //     fit: BoxFit.cover,
//                   //     errorBuilder: (_, __, ___) => _plantPlaceholder(),
//                   //   )
//                   ? Image.asset(product.image)
//                   : _plantPlaceholder(),
//             ),
//           ),
//           const SizedBox(width: 12),
//           // Details
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 4,
//                       ),
//                       decoration: BoxDecoration(
//                         color: AppColors.leafGreen.withOpacity(0.15),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         category?.name ?? "",
//                         style: const TextStyle(
//                           fontSize: 10,
//                           color: AppColors.leafGreen,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                     const Spacer(),
//                     GestureDetector(
//                       onTap: () => notifier.removeFromCart(product.id ?? ''),
//                       child: Icon(
//                         Ionicons.trash_outline,
//                         color: Colors.red.shade400,
//                         size: 20,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   product.name ?? 'Unknown Product',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   '${context.t.size}: ${product.size}',
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Color(0xff435B71),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     Text(
//                       '₹${product.price?.toStringAsFixed(0) ?? '0'}',
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.leafGreen,
//                       ),
//                     ),
//                     const Spacer(),
//                     _QuantityControl(
//                       quantity: quantity,
//                       onDecrement: () =>
//                           notifier.updateQuantity(product.id ?? '', -1),
//                       onIncrement: () =>
//                           notifier.updateQuantity(product.id ?? '', 1),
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

//   Widget _plantPlaceholder() {
//     return Container(
//       color: AppColors.leafGreen.withOpacity(0.1),
//       child: const Icon(
//         Icons.local_florist,
//         color: AppColors.leafGreen,
//         size: 40,
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // QUANTITY CONTROL
// // ─────────────────────────────────────────────────────────────────────────────

// class _QuantityControl extends StatelessWidget {
//   final int quantity;
//   final VoidCallback onDecrement;
//   final VoidCallback onIncrement;

//   const _QuantityControl({
//     required this.quantity,
//     required this.onDecrement,
//     required this.onIncrement,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.2),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         children: [
//           InkWell(
//             onTap: onDecrement,
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(12),
//               bottomLeft: Radius.circular(12),
//             ),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//               child: const Icon(
//                 Icons.remove,
//                 size: 18,
//                 color: AppColors.leafGreen,
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Text(
//               '$quantity',
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xff002140),
//               ),
//             ),
//           ),
//           InkWell(
//             onTap: onIncrement,
//             borderRadius: const BorderRadius.only(
//               topRight: Radius.circular(12),
//               bottomRight: Radius.circular(12),
//             ),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//               child: const Icon(
//                 Icons.add,
//                 size: 18,
//                 color: AppColors.leafGreen,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // PRICE SUMMARY
// // ─────────────────────────────────────────────────────────────────────────────

// class _PriceSummary extends StatelessWidget {
//   final List<(ProductModel, int)> cartProducts;

//   const _PriceSummary({required this.cartProducts});

//   double get subtotal =>
//       cartProducts.fold(0, (sum, e) => sum + ((e.$1.price ?? 0) * e.$2));

//   double get delivery => 50.0;
//   double get discount => subtotal * 0.1;
//   double get total => subtotal + delivery - discount;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.cardBackgroundLight,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.15),
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         children: [
//           _PriceRow(label: context.t.subtotal, amount: subtotal),
//           const SizedBox(height: 12),
//           _PriceRow(label: context.t.delivered, amount: delivery),
//           const SizedBox(height: 12),
//           _PriceRow(
//             label: context.t.discount,
//             amount: -discount,
//             isDiscount: true,
//           ),
//           const SizedBox(height: 16),
//           Container(height: 1, color: AppColors.leafGreen.withOpacity(0.2)),
//           const SizedBox(height: 16),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 context.t.total,
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xff002140),
//                 ),
//               ),
//               Text(
//                 '₹${total.toStringAsFixed(0)}',
//                 style: const TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.leafGreen,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PriceRow extends StatelessWidget {
//   final String label;
//   final double amount;
//   final bool isDiscount;

//   const _PriceRow({
//     required this.label,
//     required this.amount,
//     this.isDiscount = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(fontSize: 16, color: Color(0xff435B71)),
//         ),
//         Text(
//           '${isDiscount ? '-' : ''}₹${amount.abs().toStringAsFixed(0)}',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: isDiscount ? Colors.red.shade400 : const Color(0xff002140),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // CHECKOUT BUTTON
// // ─────────────────────────────────────────────────────────────────────────────

// class _CheckoutButton extends StatelessWidget {
//   const _CheckoutButton();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Container(
//         width: double.infinity,
//         height: 60,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [AppColors.leafGreen, AppColors.leafGreenLight],
//             begin: Alignment.centerLeft,
//             end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.leafGreen.withOpacity(0.3),
//               blurRadius: 20,
//               offset: const Offset(0, 10),
//             ),
//           ],
//         ),
//         child: ElevatedButton(
//           onPressed: () {
//             Navigator.pushNamed(context, RouteGenerator.kCheckout);
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Ionicons.card_outline, color: Colors.white, size: 24),
//               SizedBox(width: 12),
//               Text(
//                 context.t.proceedToCheckout,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // EMPTY CART
// // ─────────────────────────────────────────────────────────────────────────────

// class _EmptyCart extends StatelessWidget {
//   final bool isHome;
//   const _EmptyCart({required this.isHome});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(40),
//             decoration: BoxDecoration(
//               color: AppColors.leafGreen.withOpacity(0.1),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Ionicons.cart_outline,
//               size: 80,
//               color: AppColors.leafGreen,
//             ),
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             'Your cart is empty',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Color(0xff002140),
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             'Add some plants to get started!',
//             style: TextStyle(fontSize: 16, color: Color(0xff435B71)),
//           ),
//           const SizedBox(height: 32),
//           ElevatedButton(
//             onPressed: () => isHome ? null : Navigator.pop(context),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.leafGreen,
//               padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             child: const Text(
//               'Browse Plants',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:bharat_bhumi/features/cart/model/cart_model.dart';
import 'package:bharat_bhumi/features/cart/ui/provider/cart_provider.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/categories_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ionicons/ionicons.dart';

class CartScreen extends ConsumerWidget {
  final bool isHome;
  const CartScreen({super.key, this.isHome = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cartAsync = ref.watch(cartProvider);
    final cartProducts = ref.watch(cartProductsProvider);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffoldBackground
          : AppColors.scaffoldBackground,
      body: SafeArea(
        child: cartAsync.when(
          loading: () => Center(
            child: CircularProgressIndicator(
              color: isDark ? AppColors.leafGreenDark : AppColors.leafGreen,
            ),
          ),
          error: (err, _) => Center(
            child: Text(
              'Something went wrong.\n$err',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark
                    ? AppColors.darkSecondaryText
                    : const Color(0xff435B71),
              ),
            ),
          ),
          data: (_) => Column(
            children: [
              _AppBar(isHome: isHome, itemCount: cartProducts.length),
              Expanded(
                child: cartProducts.isEmpty
                    ? _EmptyCart(isHome: isHome)
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        itemCount: cartProducts.length,
                        itemBuilder: (context, index) {
                          final (product, quantity) = cartProducts[index];
                          return _CartItemTile(
                            product: product,
                            quantity: quantity,
                          );
                        },
                      ),
              ),
              if (cartProducts.isNotEmpty)
                _PriceSummary(cartProducts: cartProducts),
              if (cartProducts.isNotEmpty) const _CheckoutButton(),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// APP BAR
// ─────────────────────────────────────────────────────────────────────────────

class _AppBar extends StatelessWidget {
  final bool isHome;
  final int itemCount;
  const _AppBar({required this.isHome, required this.itemCount});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (!isHome)
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: 24,
                color: isDark
                    ? AppColors.darkSecondaryText
                    : const Color(0xff435B71),
              ),
            ),
          Text(
            context.t.myCart,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.darkPrimaryText
                  : const Color(0xff002140),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: activeGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$itemCount ${context.t.items}',
              style: TextStyle(
                color: activeGreen,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CART ITEM TILE
// ─────────────────────────────────────────────────────────────────────────────

class _CartItemTile extends ConsumerWidget {
  final ProductModel product;
  final int quantity;
  const _CartItemTile({required this.product, required this.quantity});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final notifier = ref.read(cartProvider.notifier);
    final category = ref.watch(categoryByIdProvider(product.category));

    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final cardBg = isDark ? AppColors.darkSurface2 : Colors.white;
    final cardBorder = isDark
        ? AppColors.darkBorder
        : AppColors.leafGreen.withOpacity(0.1);
    final imageBg = isDark ? AppColors.darkSurface1 : Colors.white;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final chipBg = isDark
        ? AppColors.leafGreenDarkMuted.withOpacity(0.2)
        : AppColors.leafGreen.withOpacity(0.15);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Row(
        children: [
          // Product image
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              color: imageBg,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: activeGreen.withOpacity(_isDark(context) ? 0.08 : 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: product.image != null && product.image!.isNotEmpty
                  ? Image.asset(
                      product.image,
                      fit: BoxFit.cover,
                      color: isDark ? Colors.white.withOpacity(0.88) : null,
                      colorBlendMode: isDark ? BlendMode.modulate : null,
                    )
                  : _plantPlaceholder(activeGreen),
            ),
          ),
          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: chipBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        category?.name ?? "",
                        style: TextStyle(
                          fontSize: 10,
                          color: activeGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => notifier.removeFromCart(product.id ?? ''),
                      child: Icon(
                        Ionicons.trash_outline,
                        color: isDark
                            ? AppColors.darkError
                            : Colors.red.shade400,
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  product.name ?? 'Unknown Product',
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
                  '${context.t.size}: ${product.size}',
                  style: TextStyle(fontSize: 13, color: subtitleColor),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '₹${product.price?.toStringAsFixed(0) ?? '0'}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: activeGreen,
                      ),
                    ),
                    const Spacer(),
                    _QuantityControl(
                      quantity: quantity,
                      onDecrement: () =>
                          notifier.updateQuantity(product.id ?? '', -1),
                      onIncrement: () =>
                          notifier.updateQuantity(product.id ?? '', 1),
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

  bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  Widget _plantPlaceholder(Color activeGreen) {
    return Container(
      color: activeGreen.withOpacity(0.1),
      child: Icon(Icons.local_florist, color: activeGreen, size: 40),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// QUANTITY CONTROL
// ─────────────────────────────────────────────────────────────────────────────

class _QuantityControl extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  const _QuantityControl({
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final bg = isDark ? AppColors.darkSurface3 : Colors.white;
    final border = isDark
        ? AppColors.darkBorder
        : AppColors.leafGreen.withOpacity(0.2);
    final countColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border, width: 1),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: onDecrement,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Icon(Icons.remove, size: 18, color: activeGreen),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '$quantity',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: countColor,
              ),
            ),
          ),
          InkWell(
            onTap: onIncrement,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(12),
              bottomRight: Radius.circular(12),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Icon(Icons.add, size: 18, color: activeGreen),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PRICE SUMMARY
// ─────────────────────────────────────────────────────────────────────────────

class _PriceSummary extends StatelessWidget {
  final List<(ProductModel, int)> cartProducts;
  const _PriceSummary({required this.cartProducts});

  double get subtotal =>
      cartProducts.fold(0, (sum, e) => sum + ((e.$1.price ?? 0) * e.$2));
  double get delivery => 50.0;
  double get discount => subtotal * 0.1;
  double get total => subtotal + delivery - discount;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final bg = isDark ? AppColors.darkSurface2 : AppColors.cardBackgroundLight;
    final border = isDark
        ? AppColors.darkBorder
        : AppColors.leafGreen.withOpacity(0.15);
    final dividerColor = isDark
        ? AppColors.darkDivider
        : AppColors.leafGreen.withOpacity(0.2);
    final totalColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border, width: 1.5),
      ),
      child: Column(
        children: [
          _PriceRow(label: context.t.subtotal, amount: subtotal),
          const SizedBox(height: 12),
          _PriceRow(label: context.t.delivered, amount: delivery),
          const SizedBox(height: 12),
          _PriceRow(
            label: context.t.discount,
            amount: -discount,
            isDiscount: true,
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: dividerColor),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.t.total,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: totalColor,
                ),
              ),
              Text(
                '₹${total.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: activeGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool isDiscount;
  const _PriceRow({
    required this.label,
    required this.amount,
    this.isDiscount = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final valueColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final discountColor = isDark ? AppColors.darkError : Colors.red.shade400;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: subtitleColor)),
        Text(
          '${isDiscount ? '-' : ''}₹${amount.abs().toStringAsFixed(0)}',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDiscount ? discountColor : valueColor,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CHECKOUT BUTTON
// ─────────────────────────────────────────────────────────────────────────────

class _CheckoutButton extends StatelessWidget {
  const _CheckoutButton();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [AppColors.leafGreenDark, AppColors.leafGreenDarkMuted]
                : [AppColors.leafGreen, AppColors.leafGreenLight],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: (isDark ? AppColors.leafGreenDark : AppColors.leafGreen)
                  .withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () =>
              Navigator.pushNamed(context, RouteGenerator.kCheckout),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Ionicons.card_outline, color: Colors.white, size: 24),
              const SizedBox(width: 12),
              Text(
                context.t.proceedToCheckout,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EMPTY CART
// ─────────────────────────────────────────────────────────────────────────────

class _EmptyCart extends StatelessWidget {
  final bool isHome;
  const _EmptyCart({required this.isHome});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: activeGreen.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Ionicons.cart_outline, size: 80, color: activeGreen),
          ),
          const SizedBox(height: 24),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Add some plants to get started!',
            style: TextStyle(fontSize: 16, color: subtitleColor),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => isHome ? null : Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: activeGreen,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Browse Plants',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
