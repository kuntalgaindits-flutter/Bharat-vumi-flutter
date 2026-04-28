import 'package:bharat_bhumi/core/network/api_helper/resource.dart';
import 'package:bharat_bhumi/features/feed_module/model/category_model.dart';

abstract class FeedUsecase {
  Future<Resource<CategoryListModel>> getCategoryList();
}
