class CategoryListModel {
  final List<CategoryModel> data;

  CategoryListModel({required this.data});

  factory CategoryListModel.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] as List?) ?? const [];
    return CategoryListModel(
      data: list
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CategoryModel {
  final String id;
  final String name;
  final String slug;
  final String icon;
  final String status;
  final bool deleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.icon,
    required this.status,
    required this.deleted,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      icon: json['icon'] as String? ?? '',
      status: json['status'] as String,
      deleted: json['deleted'] as bool,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'slug': slug,
      'icon': icon,
      'status': status,
      'deleted': deleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
    };
  }
}
