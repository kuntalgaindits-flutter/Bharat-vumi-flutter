import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:bharat_bhumi/features/feed_module/ui/provider/product_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WishlistNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    // 🎭 Dummy initial wishlist
    return {'prod001'}; // Monstera already liked 💚
  }

  void add(String productId) {
    state = {...state, productId};
  }

  void remove(String productId) {
    state = state.where((id) => id != productId).toSet();
  }

  void toggle(String productId) {
    if (state.contains(productId)) {
      remove(productId);
    } else {
      add(productId);
    }
  }

  bool isWishlisted(String productId) {
    return state.contains(productId);
  }

  void clear() {
    state = {};
  }
}

final wishlistProvider = NotifierProvider<WishlistNotifier, Set<String>>(
  WishlistNotifier.new,
);

final wishlistProductsProvider = Provider<List<ProductModel>>((ref) {
  final wishlistIds = ref.watch(wishlistProvider);
  final productsAsync = ref.watch(productListProvider);

  return productsAsync.maybeWhen(
    data: (products) =>
        products.where((p) => wishlistIds.contains(p.id)).toList(),
    orElse: () => [],
  );
});
