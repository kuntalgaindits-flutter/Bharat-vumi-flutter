// import 'package:bharat_bhumi/core/constants/app_colors.dart';
// import 'package:bharat_bhumi/features/cart/ui/provider/cart_provider.dart';
// import 'package:bharat_bhumi/features/cart/ui/provider/checkout_provider.dart';
// import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ionicons/ionicons.dart';

// class CheckoutScreen extends ConsumerWidget {
//   const CheckoutScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final cartProducts = ref.watch(cartProductsProvider);
//     final checkoutState = ref.watch(checkoutProvider);

//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBackground,
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         surfaceTintColor: AppColors.white,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: const Icon(
//             Icons.arrow_back_ios_new,
//             color: Color(0xff435B71),
//             size: 24,
//           ),
//         ),
//         title: const Text(
//           'Checkout',
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Color(0xff002140),
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AddressSection(addresses: ref.watch(addressListProvider)),
//                   const SizedBox(height: 16),
//                   DeliverySection(options: ref.watch(deliveryOptionsProvider)),
//                   const SizedBox(height: 16),
//                   OrderSummarySection(cartProducts: cartProducts),
//                   const SizedBox(height: 16),
//                   PaymentSection(methods: ref.watch(paymentMethodsProvider)),
//                   const SizedBox(height: 100),
//                 ],
//               ),
//             ),
//           ),
//           PlaceOrderButton(
//             cartProducts: cartProducts,
//             checkoutState: checkoutState,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // SECTION CARD
// // ─────────────────────────────────────────────────────────────────────────────

// class SectionCard extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final VoidCallback? onEdit;
//   final List<Widget> children;

//   const SectionCard({
//     super.key,
//     required this.title,
//     required this.icon,
//     this.onEdit,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.1),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: AppColors.leafGreen.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(icon, color: AppColors.leafGreen, size: 20),
//                 ),
//                 const SizedBox(width: 12),
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const Spacer(),
//                 if (onEdit != null)
//                   GestureDetector(
//                     onTap: onEdit,
//                     child: const Text(
//                       'Change',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.leafGreen,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           const Divider(height: 1, thickness: 1, color: AppColors.gray3),
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: children,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // ADDRESS SECTION
// // ─────────────────────────────────────────────────────────────────────────────

// class AddressSection extends ConsumerWidget {
//   final List<AddressModel> addresses;

//   const AddressSection({super.key, required this.addresses});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selected = ref.watch(
//       checkoutProvider.select((s) => s.selectedAddress),
//     );

//     return SectionCard(
//       title: 'Delivery Address',
//       icon: Ionicons.location_outline,
//       onEdit: () => _showAddressBottomSheet(context, ref, addresses),
//       children: [
//         if (selected != null) ...[
//           Row(
//             children: [
//               Text(
//                 selected.name,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xff002140),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: AppColors.leafGreen.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Text(
//                   'Home',
//                   style: TextStyle(
//                     fontSize: 11,
//                     color: AppColors.leafGreen,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text(
//             selected.phone,
//             style: const TextStyle(fontSize: 13, color: Color(0xff435B71)),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             selected.fullAddress,
//             style: const TextStyle(fontSize: 13, color: Color(0xff435B71)),
//           ),
//         ],
//       ],
//     );
//   }

//   void _showAddressBottomSheet(
//     BuildContext context,
//     WidgetRef ref,
//     List<AddressModel> addresses,
//   ) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (_) => _AddressBottomSheet(addresses: addresses),
//     );
//   }
// }

// class _AddressBottomSheet extends ConsumerWidget {
//   final List<AddressModel> addresses;

//   const _AddressBottomSheet({required this.addresses});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selected = ref.watch(
//       checkoutProvider.select((s) => s.selectedAddress),
//     );

//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.7,
//       ),
//       decoration: const BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 12),
//           Container(
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: AppColors.gray3,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Row(
//               children: [
//                 const Text(
//                   'Select Address',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const Spacer(),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Ionicons.close, color: Color(0xff435B71)),
//                 ),
//               ],
//             ),
//           ),
//           Flexible(
//             child: ListView.builder(
//               shrinkWrap: true,
//               padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//               itemCount: addresses.length,
//               itemBuilder: (context, index) {
//                 final address = addresses[index];
//                 final isSelected = selected?.id == address.id;

//                 return GestureDetector(
//                   onTap: () {
//                     ref.read(checkoutProvider.notifier).selectAddress(address);
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.only(bottom: 12),
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? AppColors.leafGreen.withOpacity(0.08)
//                           : AppColors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(
//                         color: isSelected
//                             ? AppColors.leafGreen
//                             : AppColors.gray3,
//                         width: isSelected ? 2 : 1,
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Text(
//                               address.name,
//                               style: const TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xff002140),
//                               ),
//                             ),
//                             if (address.isDefault) ...[
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: AppColors.leafGreen.withOpacity(0.15),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: const Text(
//                                   'Default',
//                                   style: TextStyle(
//                                     fontSize: 10,
//                                     color: AppColors.leafGreen,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                             const Spacer(),
//                             if (isSelected)
//                               const Icon(
//                                 Ionicons.checkmark_circle,
//                                 color: AppColors.leafGreen,
//                                 size: 22,
//                               ),
//                           ],
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           address.phone,
//                           style: const TextStyle(
//                             fontSize: 13,
//                             color: Color(0xff435B71),
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         Text(
//                           address.fullAddress,
//                           style: const TextStyle(
//                             fontSize: 13,
//                             color: Color(0xff435B71),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // DELIVERY SECTION
// // ─────────────────────────────────────────────────────────────────────────────

// class DeliverySection extends ConsumerWidget {
//   final List<DeliveryOptionModel> options;

//   const DeliverySection({super.key, required this.options});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selected = ref.watch(
//       checkoutProvider.select((s) => s.selectedDelivery),
//     );

//     return SectionCard(
//       title: 'Delivery Method',
//       icon: Ionicons.car_outline,
//       onEdit: () => _showDeliveryBottomSheet(context, ref),
//       children: [
//         if (selected != null) ...[
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: AppColors.leafGreen.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Icon(
//                   Ionicons.rocket_outline,
//                   color: AppColors.leafGreen,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       selected.title,
//                       style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xff002140),
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       selected.subtitle,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xff435B71),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 6,
//                 ),
//                 decoration: BoxDecoration(
//                   color: selected.price == 0
//                       ? AppColors.leafGreen.withOpacity(0.15)
//                       : AppColors.cardBackgroundLight,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Text(
//                   selected.priceLabel,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: selected.price == 0
//                         ? AppColors.leafGreen
//                         : const Color(0xff002140),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ],
//     );
//   }

//   void _showDeliveryBottomSheet(BuildContext context, WidgetRef ref) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _DeliveryBottomSheet(options: options),
//     );
//   }
// }

// class _DeliveryBottomSheet extends ConsumerWidget {
//   final List<DeliveryOptionModel> options;

//   const _DeliveryBottomSheet({required this.options});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selected = ref.watch(
//       checkoutProvider.select((s) => s.selectedDelivery),
//     );

//     return Container(
//       decoration: const BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 12),
//           Container(
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: AppColors.gray3,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Row(
//               children: [
//                 const Text(
//                   'Delivery Method',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const Spacer(),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Ionicons.close, color: Color(0xff435B71)),
//                 ),
//               ],
//             ),
//           ),
//           ListView.builder(
//             shrinkWrap: true,
//             padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//             itemCount: options.length,
//             itemBuilder: (context, index) {
//               final option = options[index];
//               final isSelected = selected?.id == option.id;

//               return GestureDetector(
//                 onTap: () {
//                   ref.read(checkoutProvider.notifier).selectDelivery(option);
//                   Navigator.pop(context);
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.only(bottom: 12),
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: isSelected
//                         ? AppColors.leafGreen.withOpacity(0.08)
//                         : AppColors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(
//                       color: isSelected ? AppColors.leafGreen : AppColors.gray3,
//                       width: isSelected ? 2 : 1,
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(10),
//                         decoration: BoxDecoration(
//                           color: AppColors.leafGreen.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: const Icon(
//                           Ionicons.rocket_outline,
//                           color: AppColors.leafGreen,
//                           size: 22,
//                         ),
//                       ),
//                       const SizedBox(width: 14),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               option.title,
//                               style: const TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color(0xff002140),
//                               ),
//                             ),
//                             const SizedBox(height: 2),
//                             Text(
//                               option.subtitle,
//                               style: const TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0xff435B71),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 6,
//                         ),
//                         decoration: BoxDecoration(
//                           color: option.price == 0
//                               ? AppColors.leafGreen.withOpacity(0.15)
//                               : AppColors.cardBackgroundLight,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Text(
//                           option.priceLabel,
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                             color: option.price == 0
//                                 ? AppColors.leafGreen
//                                 : const Color(0xff002140),
//                           ),
//                         ),
//                       ),
//                       if (isSelected) ...[
//                         const SizedBox(width: 8),
//                         const Icon(
//                           Ionicons.checkmark_circle,
//                           color: AppColors.leafGreen,
//                           size: 22,
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//           SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // ORDER SUMMARY SECTION
// // ─────────────────────────────────────────────────────────────────────────────

// class OrderSummarySection extends StatelessWidget {
//   final List<(ProductModel, int)> cartProducts;

//   const OrderSummarySection({super.key, required this.cartProducts});

//   double get subtotal =>
//       cartProducts.fold(0, (sum, e) => sum + ((e.$1.price ?? 0) * e.$2));

//   @override
//   Widget build(BuildContext context) {
//     return SectionCard(
//       title: 'Order Summary',
//       icon: Ionicons.receipt_outline,
//       children: [
//         ...cartProducts.map(
//           (item) => _ProductSummaryItem(product: item.$1, quantity: item.$2),
//         ),
//         const SizedBox(height: 16),
//         const Divider(color: AppColors.gray3),
//         const SizedBox(height: 12),
//         _SummaryRow(label: 'Subtotal', value: subtotal),
//         const SizedBox(height: 8),
//         _SummaryRow(label: 'Delivery', value: 0, isFree: true),
//         const SizedBox(height: 8),
//         _SummaryRow(
//           label: 'Discount (10%)',
//           value: -(subtotal * 0.1),
//           isDiscount: true,
//         ),
//         const SizedBox(height: 12),
//         const Divider(color: AppColors.gray3),
//         const SizedBox(height: 12),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Total',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xff002140),
//               ),
//             ),
//             Text(
//               '₹${(subtotal - (subtotal * 0.1)).toStringAsFixed(0)}',
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.leafGreen,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _ProductSummaryItem extends StatelessWidget {
//   final ProductModel product;
//   final int quantity;

//   const _ProductSummaryItem({required this.product, required this.quantity});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         children: [
//           Container(
//             width: 50,
//             height: 50,
//             decoration: BoxDecoration(
//               color: AppColors.cardBackgroundLight,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: product.image.isNotEmpty
//                   ? Image.asset(product.image, fit: BoxFit.cover)
//                   : const Icon(
//                       Icons.local_florist,
//                       color: AppColors.leafGreen,
//                       size: 24,
//                     ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   product.name,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xff002140),
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   'Qty: $quantity',
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: Color(0xff435B71),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             '₹${((product.price ?? 0) * quantity).toStringAsFixed(0)}',
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//               color: Color(0xff002140),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SummaryRow extends StatelessWidget {
//   final String label;
//   final double value;
//   final bool isFree;
//   final bool isDiscount;

//   const _SummaryRow({
//     required this.label,
//     required this.value,
//     this.isFree = false,
//     this.isDiscount = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14, color: Color(0xff435B71)),
//         ),
//         Text(
//           isFree
//               ? 'FREE'
//               : '${isDiscount ? '-' : ''}₹${value.abs().toStringAsFixed(0)}',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: isDiscount
//                 ? Colors.red.shade400
//                 : isFree
//                 ? AppColors.leafGreen
//                 : const Color(0xff002140),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // PAYMENT SECTION
// // ─────────────────────────────────────────────────────────────────────────────

// class PaymentSection extends ConsumerWidget {
//   final List<PaymentMethodModel> methods;

//   const PaymentSection({super.key, required this.methods});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selected = ref.watch(
//       checkoutProvider.select((s) => s.selectedPayment),
//     );

//     return SectionCard(
//       title: 'Payment Method',
//       icon: Ionicons.wallet_outline,
//       onEdit: () => _showPaymentBottomSheet(context, ref),
//       children: [
//         if (selected != null)
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: AppColors.leafGreen.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Icon(
//                   _getPaymentIcon(selected.icon),
//                   color: AppColors.leafGreen,
//                   size: 22,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 selected.name,
//                 style: const TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xff002140),
//                 ),
//               ),
//               const Spacer(),
//               const Icon(
//                 Ionicons.checkmark_circle,
//                 color: AppColors.leafGreen,
//                 size: 22,
//               ),
//             ],
//           ),
//       ],
//     );
//   }

//   IconData _getPaymentIcon(String icon) {
//     switch (icon) {
//       case 'upi':
//         return Ionicons.flash_outline;
//       case 'card':
//         return Ionicons.card_outline;
//       case 'bank':
//         return Ionicons.business_outline;
//       case 'cod':
//         return Ionicons.cash_outline;
//       default:
//         return Ionicons.wallet_outline;
//     }
//   }

//   void _showPaymentBottomSheet(BuildContext context, WidgetRef ref) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _PaymentBottomSheet(methods: methods),
//     );
//   }
// }

// class _PaymentBottomSheet extends ConsumerWidget {
//   final List<PaymentMethodModel> methods;

//   const _PaymentBottomSheet({required this.methods});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selected = ref.watch(
//       checkoutProvider.select((s) => s.selectedPayment),
//     );

//     return Container(
//       constraints: BoxConstraints(
//         maxHeight: MediaQuery.of(context).size.height * 0.7,
//       ),
//       decoration: const BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 12),
//           Container(
//             width: 40,
//             height: 4,
//             decoration: BoxDecoration(
//               color: AppColors.gray3,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Row(
//               children: [
//                 const Text(
//                   'Payment Method',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const Spacer(),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Ionicons.close, color: Color(0xff435B71)),
//                 ),
//               ],
//             ),
//           ),
//           Flexible(
//             child: ListView.builder(
//               shrinkWrap: true,
//               padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//               itemCount: methods.length,
//               itemBuilder: (context, index) {
//                 final method = methods[index];
//                 final isSelected = selected?.id == method.id;

//                 return GestureDetector(
//                   onTap: () {
//                     ref.read(checkoutProvider.notifier).selectPayment(method);
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.only(bottom: 12),
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? AppColors.leafGreen.withOpacity(0.08)
//                           : AppColors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(
//                         color: isSelected
//                             ? AppColors.leafGreen
//                             : AppColors.gray3,
//                         width: isSelected ? 2 : 1,
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: AppColors.leafGreen.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Icon(
//                             _getPaymentIcon(method.icon),
//                             color: AppColors.leafGreen,
//                             size: 22,
//                           ),
//                         ),
//                         const SizedBox(width: 14),
//                         Text(
//                           method.name,
//                           style: const TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.bold,
//                             color: Color(0xff002140),
//                           ),
//                         ),
//                         const Spacer(),
//                         if (isSelected)
//                           const Icon(
//                             Ionicons.checkmark_circle,
//                             color: AppColors.leafGreen,
//                             size: 22,
//                           ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   IconData _getPaymentIcon(String icon) {
//     switch (icon) {
//       case 'upi':
//         return Ionicons.flash_outline;
//       case 'card':
//         return Ionicons.card_outline;
//       case 'bank':
//         return Ionicons.business_outline;
//       case 'cod':
//         return Ionicons.cash_outline;
//       default:
//         return Ionicons.wallet_outline;
//     }
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // PLACE ORDER BUTTON
// // ─────────────────────────────────────────────────────────────────────────────

// class PlaceOrderButton extends StatelessWidget {
//   final List<(ProductModel, int)> cartProducts;
//   final CheckoutState checkoutState;

//   const PlaceOrderButton({
//     super.key,
//     required this.cartProducts,
//     required this.checkoutState,
//   });

//   double get subtotal =>
//       cartProducts.fold(0, (sum, e) => sum + ((e.$1.price ?? 0) * e.$2));

//   double get delivery => checkoutState.selectedDelivery?.price ?? 0;
//   double get discount => subtotal * (checkoutState.discountPercent / 100);
//   double get total => subtotal + delivery - discount;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 20,
//             offset: const Offset(0, -4),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Total',
//                     style: TextStyle(fontSize: 12, color: Color(0xff435B71)),
//                   ),
//                   Text(
//                     '₹${total.toStringAsFixed(0)}',
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.leafGreen,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Container(
//                 height: 56,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [AppColors.leafGreen, AppColors.leafGreenLight],
//                     begin: Alignment.centerLeft,
//                     end: Alignment.centerRight,
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.leafGreen.withOpacity(0.3),
//                       blurRadius: 12,
//                       offset: const Offset(0, 6),
//                     ),
//                   ],
//                 ),
//                 child: ElevatedButton(
//                   onPressed: () => _placeOrder(context),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.transparent,
//                     shadowColor: Colors.transparent,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                   child: const Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Ionicons.bag_outline, color: Colors.white, size: 20),
//                       SizedBox(width: 8),
//                       Text(
//                         'Place Order',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _placeOrder(BuildContext context) {
//     if (checkoutState.selectedAddress == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select a delivery address'),
//           backgroundColor: AppColors.error,
//         ),
//       );
//       return;
//     }

//     if (checkoutState.selectedPayment == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select a payment method'),
//           backgroundColor: AppColors.error,
//         ),
//       );
//       return;
//     }

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => _OrderSuccessDialog(total: total),
//     );
//   }
// }

// class _OrderSuccessDialog extends StatefulWidget {
//   final double total;

//   const _OrderSuccessDialog({required this.total});

//   @override
//   State<_OrderSuccessDialog> createState() => _OrderSuccessDialogState();
// }

// class _OrderSuccessDialogState extends State<_OrderSuccessDialog>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _checkAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 600),
//       vsync: this,
//     );

//     _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
//       ),
//     );

//     _checkAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
//       ),
//     );

//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       child: Container(
//         padding: const EdgeInsets.all(24),
//         decoration: BoxDecoration(
//           color: AppColors.white,
//           borderRadius: BorderRadius.circular(24),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AnimatedBuilder(
//               animation: _controller,
//               builder: (context, child) {
//                 return Transform.scale(
//                   scale: _scaleAnimation.value,
//                   child: Container(
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: AppColors.leafGreen.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       Ionicons.checkmark_circle,
//                       color: AppColors.leafGreen,
//                       size: 60 * _checkAnimation.value,
//                     ),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               'Order Placed!',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xff002140),
//               ),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               'Thank you for your purchase',
//               style: TextStyle(fontSize: 14, color: Color(0xff435B71)),
//             ),
//             const SizedBox(height: 16),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 color: AppColors.cardBackgroundLight,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(
//                 'Amount: ₹${widget.total.toStringAsFixed(0)}',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.leafGreen,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                   Navigator.pop(context);
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.leafGreen,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                 ),
//                 child: const Text(
//                   'Back to Home',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/features/cart/ui/provider/cart_provider.dart';
import 'package:bharat_bhumi/features/cart/ui/provider/checkout_provider.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ionicons/ionicons.dart';

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cartProducts = ref.watch(cartProductsProvider);
    final checkoutState = ref.watch(checkoutProvider);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkScaffoldBackground
          : AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface1 : AppColors.white,
        surfaceTintColor: isDark ? AppColors.darkSurface1 : AppColors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: isDark
                ? AppColors.darkSecondaryText
                : const Color(0xff435B71),
            size: 24,
          ),
        ),
        title: Text(
          'Checkout',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkPrimaryText : const Color(0xff002140),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AddressSection(addresses: ref.watch(addressListProvider)),
                  const SizedBox(height: 16),
                  DeliverySection(options: ref.watch(deliveryOptionsProvider)),
                  const SizedBox(height: 16),
                  OrderSummarySection(cartProducts: cartProducts),
                  const SizedBox(height: 16),
                  PaymentSection(methods: ref.watch(paymentMethodsProvider)),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          PlaceOrderButton(
            cartProducts: cartProducts,
            checkoutState: checkoutState,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION CARD
// ─────────────────────────────────────────────────────────────────────────────

class SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onEdit;
  final List<Widget> children;

  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
    this.onEdit,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? AppColors.darkBorder
              : AppColors.leafGreen.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: activeGreen.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: activeGreen, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColors.darkPrimaryText
                        : const Color(0xff002140),
                  ),
                ),
                const Spacer(),
                if (onEdit != null)
                  GestureDetector(
                    onTap: onEdit,
                    child: Text(
                      'Change',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: activeGreen,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: isDark ? AppColors.darkDivider : AppColors.gray3,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ADDRESS SECTION
// ─────────────────────────────────────────────────────────────────────────────

class AddressSection extends ConsumerWidget {
  final List<AddressModel> addresses;
  const AddressSection({super.key, required this.addresses});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = ref.watch(
      checkoutProvider.select((s) => s.selectedAddress),
    );
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);

    return SectionCard(
      title: 'Delivery Address',
      icon: Ionicons.location_outline,
      onEdit: () => _showAddressBottomSheet(context, ref, addresses),
      children: [
        if (selected != null) ...[
          Row(
            children: [
              Text(
                selected.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: activeGreen.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Home',
                  style: TextStyle(
                    fontSize: 11,
                    color: activeGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            selected.phone,
            style: TextStyle(fontSize: 13, color: subtitleColor),
          ),
          const SizedBox(height: 4),
          Text(
            selected.fullAddress,
            style: TextStyle(fontSize: 13, color: subtitleColor),
          ),
        ],
      ],
    );
  }

  void _showAddressBottomSheet(
    BuildContext context,
    WidgetRef ref,
    List<AddressModel> addresses,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _AddressBottomSheet(addresses: addresses),
    );
  }
}

class _AddressBottomSheet extends ConsumerWidget {
  final List<AddressModel> addresses;
  const _AddressBottomSheet({required this.addresses});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = ref.watch(
      checkoutProvider.select((s) => s.selectedAddress),
    );
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final sheetBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final handleColor = isDark ? AppColors.darkDivider : AppColors.gray3;
    final unselectedBorder = isDark ? AppColors.darkBorder : AppColors.gray3;
    final itemUnselectedBg = isDark ? AppColors.darkSurface3 : AppColors.white;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: handleColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  'Select Address',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Ionicons.close, color: subtitleColor),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                final address = addresses[index];
                final isSelected = selected?.id == address.id;

                return GestureDetector(
                  onTap: () {
                    ref.read(checkoutProvider.notifier).selectAddress(address);
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? activeGreen.withOpacity(0.08)
                          : itemUnselectedBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? activeGreen : unselectedBorder,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              address.name,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: titleColor,
                              ),
                            ),
                            if (address.isDefault) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: activeGreen.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Default',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: activeGreen,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                            const Spacer(),
                            if (isSelected)
                              Icon(
                                Ionicons.checkmark_circle,
                                color: activeGreen,
                                size: 22,
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          address.phone,
                          style: TextStyle(fontSize: 13, color: subtitleColor),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          address.fullAddress,
                          style: TextStyle(fontSize: 13, color: subtitleColor),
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
// DELIVERY SECTION
// ─────────────────────────────────────────────────────────────────────────────

class DeliverySection extends ConsumerWidget {
  final List<DeliveryOptionModel> options;
  const DeliverySection({super.key, required this.options});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = ref.watch(
      checkoutProvider.select((s) => s.selectedDelivery),
    );
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final priceBg = isDark
        ? AppColors.darkSurface3
        : AppColors.cardBackgroundLight;

    return SectionCard(
      title: 'Delivery Method',
      icon: Ionicons.car_outline,
      onEdit: () => _showDeliveryBottomSheet(context, ref),
      children: [
        if (selected != null) ...[
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: activeGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Ionicons.rocket_outline,
                  color: activeGreen,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selected.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      selected.subtitle,
                      style: TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selected.price == 0
                      ? activeGreen.withOpacity(0.15)
                      : priceBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  selected.priceLabel,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: selected.price == 0 ? activeGreen : titleColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  void _showDeliveryBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _DeliveryBottomSheet(options: options),
    );
  }
}

class _DeliveryBottomSheet extends ConsumerWidget {
  final List<DeliveryOptionModel> options;
  const _DeliveryBottomSheet({required this.options});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = ref.watch(
      checkoutProvider.select((s) => s.selectedDelivery),
    );
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final sheetBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final handleColor = isDark ? AppColors.darkDivider : AppColors.gray3;
    final unselectedBorder = isDark ? AppColors.darkBorder : AppColors.gray3;
    final itemUnselectedBg = isDark ? AppColors.darkSurface3 : AppColors.white;
    final priceBg = isDark
        ? AppColors.darkSurface1
        : AppColors.cardBackgroundLight;

    return Container(
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: handleColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  'Delivery Method',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Ionicons.close, color: subtitleColor),
                ),
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              final isSelected = selected?.id == option.id;

              return GestureDetector(
                onTap: () {
                  ref.read(checkoutProvider.notifier).selectDelivery(option);
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? activeGreen.withOpacity(0.08)
                        : itemUnselectedBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? activeGreen : unselectedBorder,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: activeGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Ionicons.rocket_outline,
                          color: activeGreen,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              option.title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: titleColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              option.subtitle,
                              style: TextStyle(
                                fontSize: 12,
                                color: subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: option.price == 0
                              ? activeGreen.withOpacity(0.15)
                              : priceBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          option.priceLabel,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: option.price == 0 ? activeGreen : titleColor,
                          ),
                        ),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 8),
                        Icon(
                          Ionicons.checkmark_circle,
                          color: activeGreen,
                          size: 22,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ORDER SUMMARY SECTION
// ─────────────────────────────────────────────────────────────────────────────

class OrderSummarySection extends StatelessWidget {
  final List<(ProductModel, int)> cartProducts;
  const OrderSummarySection({super.key, required this.cartProducts});

  double get subtotal =>
      cartProducts.fold(0, (sum, e) => sum + ((e.$1.price ?? 0) * e.$2));

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark ? AppColors.darkDivider : AppColors.gray3;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return SectionCard(
      title: 'Order Summary',
      icon: Ionicons.receipt_outline,
      children: [
        ...cartProducts.map(
          (item) => _ProductSummaryItem(product: item.$1, quantity: item.$2),
        ),
        const SizedBox(height: 16),
        Divider(color: dividerColor),
        const SizedBox(height: 12),
        _SummaryRow(label: 'Subtotal', value: subtotal),
        const SizedBox(height: 8),
        _SummaryRow(label: 'Delivery', value: 0, isFree: true),
        const SizedBox(height: 8),
        _SummaryRow(
          label: 'Discount (10%)',
          value: -(subtotal * 0.1),
          isDiscount: true,
        ),
        const SizedBox(height: 12),
        Divider(color: dividerColor),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            Text(
              '₹${(subtotal - (subtotal * 0.1)).toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: activeGreen,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProductSummaryItem extends StatelessWidget {
  final ProductModel product;
  final int quantity;
  const _ProductSummaryItem({required this.product, required this.quantity});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final imageBg = isDark
        ? AppColors.darkSurface3
        : AppColors.cardBackgroundLight;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: imageBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: product.image.isNotEmpty
                  ? Image.asset(
                      product.image,
                      fit: BoxFit.cover,
                      color: isDark ? Colors.white.withOpacity(0.88) : null,
                      colorBlendMode: isDark ? BlendMode.modulate : null,
                    )
                  : Icon(Icons.local_florist, color: activeGreen, size: 24),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Qty: $quantity',
                  style: TextStyle(fontSize: 12, color: subtitleColor),
                ),
              ],
            ),
          ),
          Text(
            '₹${((product.price ?? 0) * quantity).toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isFree;
  final bool isDiscount;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isFree = false,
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
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final discountColor = isDark ? AppColors.darkError : Colors.red.shade400;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: subtitleColor)),
        Text(
          isFree
              ? 'FREE'
              : '${isDiscount ? '-' : ''}₹${value.abs().toStringAsFixed(0)}',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDiscount
                ? discountColor
                : isFree
                ? activeGreen
                : valueColor,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PAYMENT SECTION
// ─────────────────────────────────────────────────────────────────────────────

class PaymentSection extends ConsumerWidget {
  final List<PaymentMethodModel> methods;
  const PaymentSection({super.key, required this.methods});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = ref.watch(
      checkoutProvider.select((s) => s.selectedPayment),
    );
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);

    return SectionCard(
      title: 'Payment Method',
      icon: Ionicons.wallet_outline,
      onEdit: () => _showPaymentBottomSheet(context, ref),
      children: [
        if (selected != null)
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: activeGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getPaymentIcon(selected.icon),
                  color: activeGreen,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                selected.name,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              const Spacer(),
              Icon(Ionicons.checkmark_circle, color: activeGreen, size: 22),
            ],
          ),
      ],
    );
  }

  IconData _getPaymentIcon(String icon) {
    switch (icon) {
      case 'upi':
        return Ionicons.flash_outline;
      case 'card':
        return Ionicons.card_outline;
      case 'bank':
        return Ionicons.business_outline;
      case 'cod':
        return Ionicons.cash_outline;
      default:
        return Ionicons.wallet_outline;
    }
  }

  void _showPaymentBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _PaymentBottomSheet(methods: methods),
    );
  }
}

class _PaymentBottomSheet extends ConsumerWidget {
  final List<PaymentMethodModel> methods;
  const _PaymentBottomSheet({required this.methods});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = ref.watch(
      checkoutProvider.select((s) => s.selectedPayment),
    );
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final sheetBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final handleColor = isDark ? AppColors.darkDivider : AppColors.gray3;
    final unselectedBorder = isDark ? AppColors.darkBorder : AppColors.gray3;
    final itemUnselectedBg = isDark ? AppColors.darkSurface3 : AppColors.white;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: handleColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  'Payment Method',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Ionicons.close, color: subtitleColor),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              itemCount: methods.length,
              itemBuilder: (context, index) {
                final method = methods[index];
                final isSelected = selected?.id == method.id;

                return GestureDetector(
                  onTap: () {
                    ref.read(checkoutProvider.notifier).selectPayment(method);
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? activeGreen.withOpacity(0.08)
                          : itemUnselectedBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? activeGreen : unselectedBorder,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: activeGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            _getPaymentIcon(method.icon),
                            color: activeGreen,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          method.name,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: titleColor,
                          ),
                        ),
                        const Spacer(),
                        if (isSelected)
                          Icon(
                            Ionicons.checkmark_circle,
                            color: activeGreen,
                            size: 22,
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

  IconData _getPaymentIcon(String icon) {
    switch (icon) {
      case 'upi':
        return Ionicons.flash_outline;
      case 'card':
        return Ionicons.card_outline;
      case 'bank':
        return Ionicons.business_outline;
      case 'cod':
        return Ionicons.cash_outline;
      default:
        return Ionicons.wallet_outline;
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PLACE ORDER BUTTON
// ─────────────────────────────────────────────────────────────────────────────

class PlaceOrderButton extends StatelessWidget {
  final List<(ProductModel, int)> cartProducts;
  final CheckoutState checkoutState;

  const PlaceOrderButton({
    super.key,
    required this.cartProducts,
    required this.checkoutState,
  });

  double get subtotal =>
      cartProducts.fold(0, (sum, e) => sum + ((e.$1.price ?? 0) * e.$2));
  double get delivery => checkoutState.selectedDelivery?.price ?? 0;
  double get discount => subtotal * (checkoutState.discountPercent / 100);
  double get total => subtotal + delivery - discount;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final barBg = isDark ? AppColors.darkSurface1 : AppColors.white;
    final barShadow = isDark
        ? Colors.black.withOpacity(0.4)
        : Colors.black.withOpacity(0.08);
    final labelColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: barBg,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkDivider : Colors.transparent,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: barShadow,
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: TextStyle(fontSize: 12, color: labelColor),
                  ),
                  Text(
                    '₹${total.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: activeGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [
                            AppColors.leafGreenDark,
                            AppColors.leafGreenDarkMuted,
                          ]
                        : [AppColors.leafGreen, AppColors.leafGreenLight],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: activeGreen.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () => _placeOrder(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Ionicons.bag_outline, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Place Order',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _placeOrder(BuildContext context) {
    if (checkoutState.selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a delivery address'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    if (checkoutState.selectedPayment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a payment method'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => _OrderSuccessDialog(total: total),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ORDER SUCCESS DIALOG
// ─────────────────────────────────────────────────────────────────────────────

class _OrderSuccessDialog extends StatefulWidget {
  final double total;
  const _OrderSuccessDialog({required this.total});

  @override
  State<_OrderSuccessDialog> createState() => _OrderSuccessDialogState();
}

class _OrderSuccessDialogState extends State<_OrderSuccessDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );
    _checkAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dialogBg = isDark ? AppColors.darkSurface2 : AppColors.white;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final subtitleColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final amountBg = isDark
        ? AppColors.darkSurface3
        : AppColors.cardBackgroundLight;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: dialogBg,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (_, __) => Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: activeGreen.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Ionicons.checkmark_circle,
                    color: activeGreen,
                    size: 60 * _checkAnimation.value,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Order Placed!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Thank you for your purchase',
              style: TextStyle(fontSize: 14, color: subtitleColor),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: amountBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Amount: ₹${widget.total.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: activeGreen,
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: activeGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Back to Home',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
