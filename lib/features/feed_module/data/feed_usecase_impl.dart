import 'package:bharat_bhumi/core/network/api_client/api_client.dart';
import 'package:bharat_bhumi/core/network/api_helper/endpoint.dart';
import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/resource.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:bharat_bhumi/core/network/utils/get_header.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:bharat_bhumi/features/feed_module/data/feed_usecase.dart';
import 'package:bharat_bhumi/features/feed_module/model/category_model.dart';

class FeedUsecaseImpl implements FeedUsecase {
  // @override
  // Future<Resource<CategoryListModel>> getCategoryList() async {
  //   final apiClient = getIt<ApiClient>();
  //   final pref = getIt<SharedPref>();
  //   final token = await pref.getUserAuthToken();

  //   final header = getHeader(token);

  //   final response = await apiClient.getRequest(
  //     url: ApiEndPoint.getCategoryList,
  //     header: header,
  //   );

  //   print(response.statusCode);

  //   if (response.status == STATUS.SUCCESS) {
  //     try {
  //       final data = response.data; // expecting { data: [ ... ] }
  //       final model = CategoryListModel.fromJson(
  //         data is Map<String, dynamic> ? data : Map<String, dynamic>.from(data),
  //       );

  //       return Resource(
  //         data: model,
  //         status: STATUS.SUCCESS,
  //         statusCode: response.statusCode,
  //       );
  //     } catch (e) {
  //       return Resource(
  //         status: STATUS.ERROR,
  //         message: 'Failed to parse class list: $e',
  //         statusCode: response.statusCode,
  //       );
  //     }
  //   } else {
  //     return Resource(
  //       status: STATUS.ERROR,
  //       message: response.message,
  //       statusCode: response.statusCode,
  //     );
  //   }
  // }

  @override
  Future<Resource<CategoryListModel>> getCategoryList() async {
    final apiClient = getIt<ApiClient>();
    final pref = getIt<SharedPref>();
    final token = await pref.getUserAuthToken();

    final header = getHeader(token);

    final response = await apiClient.getRequest(
      url: ApiEndPoint.getCategoryList,
      header: header,
    );

    if (response.status == STATUS.SUCCESS) {
      try {
        final rawData = response.data;

        // ✅ API RETURNS A LIST
        if (rawData is List) {
          final categories = rawData
              .map((e) => CategoryModel.fromJson(e))
              .toList();

          final model = CategoryListModel(data: categories);

          return Resource(
            data: model,
            status: STATUS.SUCCESS,
            statusCode: response.statusCode,
          );
        }

        // ❌ Unexpected structure
        throw Exception('Invalid response format: expected List');
      } catch (e) {
        return Resource(
          status: STATUS.ERROR,
          message: 'Failed to parse category list: $e',
          statusCode: response.statusCode,
        );
      }
    }

    return Resource(
      status: STATUS.ERROR,
      message: response.message ?? 'Something went wrong',
      statusCode: response.statusCode,
    );
  }
}
