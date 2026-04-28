import 'package:bharat_bhumi/features/cart/model/cart_model.dart';
import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/product_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends AsyncNotifier<List<CartItemModel>> {
  @override
  Future<List<CartItemModel>> build() async {
    // 🕒 Fake delay
    await Future.delayed(const Duration(seconds: 1));

    // 🎭 Dummy cart
    return [
      CartItemModel(productId: 'prod001', quantity: 1),
      CartItemModel(productId: 'prod002', quantity: 2),
    ];
  }

  // ➕ Add to cart
  void addToCart(String productId) {
    final current = state.value ?? [];

    final index = current.indexWhere((e) => e.productId == productId);

    if (index != -1) {
      // already exists → increase quantity
      final updated = [...current];
      final item = updated[index];
      updated[index] = item.copyWith(quantity: item.quantity + 1);
      state = AsyncData(updated);
    } else {
      state = AsyncData([
        ...current,
        CartItemModel(productId: productId, quantity: 1),
      ]);
    }
  }

  // ➖ Remove item completely
  void removeFromCart(String productId) {
    final current = state.value ?? [];

    state = AsyncData(current.where((e) => e.productId != productId).toList());
  }

  // 🔄 Update quantity
  void updateQuantity(String productId, int delta) {
    final current = state.value ?? [];

    final updated = current
        .map((item) {
          if (item.productId == productId) {
            final newQty = item.quantity + delta;

            if (newQty <= 0) return null; // remove
            return item.copyWith(quantity: newQty);
          }
          return item;
        })
        .whereType<CartItemModel>()
        .toList();

    state = AsyncData(updated);
  }

  // 🧹 Clear cart
  void clearCart() {
    state = const AsyncData([]);
  }

  bool isInCart(String productId) {
    final current = state.value ?? [];
    return current.any((item) => item.productId == productId);
  }
}

final cartProvider = AsyncNotifierProvider<CartNotifier, List<CartItemModel>>(
  CartNotifier.new,
);

final cartProductsProvider = Provider<List<(ProductModel, int)>>((ref) {
  final cart = ref.watch(cartProvider).value ?? [];
  final productsAsync = ref.watch(productListProvider);

  return productsAsync.maybeWhen(
    data: (products) {
      return cart.map((cartItem) {
        final product = products.firstWhere(
          (p) => p.id == cartItem.productId,
          orElse: () => ProductModel.empty(),
        );
        return (product, cartItem.quantity);
      }).toList();
    },
    orElse: () => [],
  );
});
