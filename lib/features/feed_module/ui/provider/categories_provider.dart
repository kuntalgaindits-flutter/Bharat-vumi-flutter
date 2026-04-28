import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bharat_bhumi/features/feed_module/data/feed_usecase.dart';
import 'package:bharat_bhumi/features/feed_module/model/category_model.dart';

List<CategoryModel> getDummyCategories() {
  return [
    CategoryModel(
      id: 'cat001',
      name: 'indoor',
      slug: 'plants',
      icon: 'assets/images/houseplants.png',
      status: 'ACTIVE',
      deleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      v: 0,
    ),
    CategoryModel(
      id: 'cat002',
      name: 'Outdoor',
      slug: 'outdoor',
      icon: 'assets/images/flower.png',
      status: 'ACTIVE',
      deleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      v: 0,
    ),
    CategoryModel(
      id: 'cat003',
      name: 'Potted Plants',
      slug: 'potted-plants',
      icon: 'assets/images/potted-plant.png',
      status: 'ACTIVE',
      deleted: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      v: 0,
    ),
  ];
}

class CategoryListItemsNotifier extends AsyncNotifier<List<CategoryModel>> {
  @override
  Future<List<CategoryModel>> build() async {
    // 🕒 Fake API delay
    await Future.delayed(const Duration(seconds: 2));

    // 🎭 Return dummy data
    return getDummyCategories();

    // 🔥 When backend is ready, just switch back:
    /*
    final usecases = getIt<FeedUsecase>();
    final res = await usecases.getCategoryList();

    if (res.status == STATUS.SUCCESS && res.data is CategoryListModel) {
      return (res.data as CategoryListModel).data;
    }

    final msg = res.message ?? 'Failed to fetch categories';
    throw Exception('$msg (code: ${res.statusCode})');
    */
  }
}

final categoryListItemProvider =
    AsyncNotifierProvider<CategoryListItemsNotifier, List<CategoryModel>>(
      CategoryListItemsNotifier.new,
    );

final categoryByIdProvider = Provider.family<CategoryModel?, String>((ref, id) {
  final categoriesAsync = ref.watch(categoryListItemProvider);

  return categoriesAsync.maybeWhen(
    data: (list) {
      try {
        return list.firstWhere((c) => c.id == id);
      } catch (_) {
        return null;
      }
    },
    orElse: () => null,
  );
});
