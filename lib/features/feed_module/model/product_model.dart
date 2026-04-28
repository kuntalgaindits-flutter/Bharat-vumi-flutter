class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final String size;
  final double rating;
  final String image;

  final ProductOverview overview;
  final String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.size,
    required this.rating,
    required this.image,
    required this.overview,
    required this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      size: json['size'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      image: json['image'] ?? '',
      overview: ProductOverview.fromJson(json['overview'] ?? {}),
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'category': category,
      'price': price,
      'size': size,
      'rating': rating,
      'image': image,
      'overview': overview.toJson(),
      'description': description,
    };
  }

  factory ProductModel.empty() {
    return ProductModel(
      id: '',
      name: '',
      category: '',
      price: 0.0,
      size: '',
      rating: 0.0,
      image: '',
      overview: ProductOverview.empty(),
      description: '',
    );
  }
}

class ProductOverview {
  final String light;
  final String temperature;
  final String water;

  ProductOverview({
    required this.light,
    required this.temperature,
    required this.water,
  });

  factory ProductOverview.fromJson(Map<String, dynamic> json) {
    return ProductOverview(
      light: json['light'] ?? '',
      temperature: json['temperature'] ?? '',
      water: json['water'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'light': light, 'temperature': temperature, 'water': water};
  }

  factory ProductOverview.empty() {
    return ProductOverview(light: '', temperature: '', water: '');
  }
}
