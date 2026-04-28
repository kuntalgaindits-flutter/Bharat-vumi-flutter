import 'package:bharat_bhumi/features/feed_module/model/product_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

List<ProductModel> getDummyProducts() {
  return [
    ProductModel(
      id: 'prod001',
      name: 'Monstera Adansonii',
      category: 'cat001',
      price: 1200,
      size: '5"',
      rating: 4.5,
      image: 'assets/temp/temp-1.png',
      overview: ProductOverview(
        light: '35-40%',
        temperature: '70-75 °F',
        water: '250 ml',
      ),
      description:
          'Beautiful indoor plant with unique holey leaves. Perfect for adding a tropical vibe to any room.',
    ),
    ProductModel(
      id: 'prod002',
      name: 'Fiddle Leaf Fig',
      category: 'cat001',
      price: 1800,
      size: '6"',
      rating: 4.3,
      image: 'assets/temp/temp-2.png',
      overview: ProductOverview(
        light: 'Bright',
        temperature: '60-80 °F',
        water: '300 ml',
      ),
      description:
          'Stunning broad leaves that make a bold statement. Great for living rooms and offices.',
    ),
    ProductModel(
      id: 'prod003',
      name: 'Aloe Vera',
      category: 'cat003',
      price: 500,
      size: '4"',
      rating: 4.7,
      image: 'assets/temp/temp-3.png',
      overview: ProductOverview(
        light: 'Bright',
        temperature: '65-85 °F',
        water: '200 ml',
      ),
      description:
          'Medicinal succulent with healing properties. Low maintenance and perfect for beginners.',
    ),
    ProductModel(
      id: 'prod004',
      name: 'Snake Plant',
      category: 'cat001',
      price: 750,
      size: '5"',
      rating: 4.6,
      image: 'assets/temp/temp-1.png',
      overview: ProductOverview(
        light: 'Low-Medium',
        temperature: '60-85 °F',
        water: '150 ml',
      ),
      description:
          'Air purifying plant with sword-like leaves. Thrives on neglect and improves indoor air quality.',
    ),
    ProductModel(
      id: 'prod005',
      name: 'Peace Lily',
      category: 'cat002',
      price: 950,
      size: '5"',
      rating: 4.4,
      image: 'assets/temp/temp-2.png',
      overview: ProductOverview(
        light: 'Low-Medium',
        temperature: '65-80 °F',
        water: '250 ml',
      ),
      description:
          'Elegant flowering plant that purifies air. Produces beautiful white blooms throughout the year.',
    ),
    ProductModel(
      id: 'prod006',
      name: 'Jade Plant',
      category: 'cat003',
      price: 600,
      size: '4"',
      rating: 4.2,
      image: 'assets/temp/temp-3.png',
      overview: ProductOverview(
        light: 'Bright',
        temperature: '65-75 °F',
        water: '180 ml',
      ),
      description:
          'Symbol of good luck and prosperity. Succulent with thick, glossy leaves that store water.',
    ),
    ProductModel(
      id: 'prod007',
      name: 'Boston Fern',
      category: 'cat002',
      price: 850,
      size: '6"',
      rating: 4.1,
      image: 'assets/temp/temp-1.png',
      overview: ProductOverview(
        light: 'Medium',
        temperature: '60-75 °F',
        water: '300 ml',
      ),
      description:
          'Lush, feathery fronds perfect for hanging baskets. Loves humidity and indirect light.',
    ),
    ProductModel(
      id: 'prod008',
      name: 'Rubber Plant',
      category: 'cat001',
      price: 1100,
      size: '5"',
      rating: 4.5,
      image: 'assets/temp/temp-2.png',
      overview: ProductOverview(
        light: 'Bright',
        temperature: '60-80 °F',
        water: '250 ml',
      ),
      description:
          'Bold, dark green leaves with a glossy finish. Excellent for corners and minimalist decor.',
    ),
    ProductModel(
      id: 'prod009',
      name: 'Spider Plant',
      category: 'cat003',
      price: 450,
      size: '4"',
      rating: 4.8,
      image: 'assets/temp/temp-3.png',
      overview: ProductOverview(
        light: 'Medium',
        temperature: '55-80 °F',
        water: '200 ml',
      ),
      description:
          'Fast-growing plant that produces baby plantlets. Great air purifier and very easy to propagate.',
    ),
    ProductModel(
      id: 'prod010',
      name: 'ZZ Plant',
      category: 'cat001',
      price: 1350,
      size: '5"',
      rating: 4.6,
      image: 'assets/temp/temp-1.png',
      overview: ProductOverview(
        light: 'Low',
        temperature: '65-75 °F',
        water: '150 ml',
      ),
      description:
          'Nearly indestructible with waxy, dark green leaves. Perfect for offices and low-light spaces.',
    ),
    ProductModel(
      id: 'prod011',
      name: 'Croton',
      category: 'cat002',
      price: 1400,
      size: '6"',
      rating: 4.0,
      image: 'assets/temp/temp-2.png',
      overview: ProductOverview(
        light: 'Bright',
        temperature: '60-80 °F',
        water: '280 ml',
      ),
      description:
          'Vibrant multicolored foliage in red, orange and yellow. Needs bright light to maintain colors.',
    ),
    ProductModel(
      id: 'prod012',
      name: 'Pothos',
      category: 'cat003',
      price: 350,
      size: '4"',
      rating: 4.7,
      image: 'assets/temp/temp-3.png',
      overview: ProductOverview(
        light: 'Low-Medium',
        temperature: '60-80 °F',
        water: '180 ml',
      ),
      description:
          'Trailing vine with heart-shaped leaves. One of the easiest plants to grow and propagate.',
    ),
  ];
}

class ProductListNotifier extends AsyncNotifier<List<ProductModel>> {
  @override
  Future<List<ProductModel>> build() async {
    // 🕒 Fake delay (simulate API)
    await Future.delayed(const Duration(seconds: 2));

    // 🎭 Return dummy data
    return getDummyProducts();
  }
}

final productListProvider =
    AsyncNotifierProvider<ProductListNotifier, List<ProductModel>>(
      ProductListNotifier.new,
    );

class SelectedProductNotifier extends Notifier<ProductModel?> {
  @override
  ProductModel? build() => null;

  void select(ProductModel id) {
    state = id;
  }

  void clear() {
    state = null;
  }
}

final selectedProductProvider =
    NotifierProvider<SelectedProductNotifier, ProductModel?>(
      SelectedProductNotifier.new,
    );
