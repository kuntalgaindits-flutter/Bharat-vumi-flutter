import 'package:bharat_bhumi/core/network/api_client/api_client.dart';
import 'package:bharat_bhumi/core/network/api_helper/endpoint.dart';
import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/resource.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:bharat_bhumi/features/auth_module/data/auth_usecase.dart';
import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';

class AuthUsecaseImpl implements AuthUsecase {
  // @override
  // Future<Resource<LoginResponse>> getLoginUser() async {
  //   final apiClientImpl = getIt<ApiClient>();

  //   final SharedPref _pref = getIt<SharedPref>();
  //   String token = await _pref.getUserAuthToken();

  //   Map<String, String> header = {"Authorization": "Bearer $token"};

  //   final response = await apiClientImpl.getRequest(
  //     url: ApiEndPoint.getLoggedInUser,
  //     header: header,
  //   );
  //   print("getLoginUser success: ${response.statusCode}");
  //   if (response.status == STATUS.SUCCESS) {
  //     final data = response.data;
  //     print("getLoginUser success: ${response.statusCode}");
  //     return Resource(
  //       data: LoginResponse.fromJson(data),
  //       status: STATUS.SUCCESS,
  //       statusCode: response.statusCode,
  //     );
  //   } else {
  //     return Resource(
  //       status: STATUS.ERROR,
  //       message: response.message,
  //       statusCode: response.statusCode,
  //     );
  //   }
  // }

  @override
  Future<Resource<LoginResponse>> getLoginUser() async {
    final ApiClient apiClient = getIt<ApiClient>();
    final SharedPref pref = getIt<SharedPref>();

    final String token = (await pref.getUserAuthToken()).trim();

    print("token: $token");

    if (token.isEmpty) {
      return Resource(status: STATUS.ERROR, message: 'Unauthorized');
    }

    final response = await apiClient.getRequest(
      url: ApiEndPoint.getLoggedInUser,
      header: {'Authorization': 'Bearer $token', "Cookie": "jwtToken=$token"},
    );

    print(response.statusCode);

    if (response.status == STATUS.SUCCESS) {
      return Resource(
        data: LoginResponse.fromJson(response.data),
        status: STATUS.SUCCESS,
        statusCode: response.statusCode,
      );
    }

    return Resource(
      status: STATUS.ERROR,
      message: response.message,
      statusCode: response.statusCode,
    );
  }

  @override
  Future<Resource<LoginResponse>> login({
    required String phone,
    required String password,
  }) async {
    final cred = {"mobile": phone, "password": password};
    final apiClientImpl = getIt<ApiClient>();
    final response = await apiClientImpl.postRequest(
      url: ApiEndPoint.login,
      requestData: cred,
    );
    print("login: ${response.statusCode}");
    if (response.status == STATUS.SUCCESS) {
      final data = response.data;
      print("login success: ${response.statusCode}");
      return Resource(
        data: LoginResponse.fromJson(data),
        status: STATUS.SUCCESS,
        statusCode: response.statusCode,
      );
    } else {
      return Resource(
        status: STATUS.ERROR,
        message: response.message,
        statusCode: response.statusCode,
      );
    }
  }

  @override
  Future<Resource<void>> logout() async {
    final apiClientImpl = getIt<ApiClient>();
    final SharedPref _pref = getIt<SharedPref>();
    String token = await _pref.getUserAuthToken();

    Map<String, String> header = {"Authorization": "Bearer $token"};

    final response = await apiClientImpl.getRequest(
      url: ApiEndPoint.logout,
      header: header,
    );

    print("logout: ${response.statusCode}");

    if (response.status == STATUS.SUCCESS) {
      print("logout success: ${response.statusCode}");
      return Resource(status: STATUS.SUCCESS, statusCode: response.statusCode);
    } else {
      return Resource(
        status: STATUS.ERROR,
        message: response.message,
        statusCode: response.statusCode,
      );
    }
  }

  @override
  Future<Resource<LoginResponse>> register({
    required RegisterUserParam user,
  }) async {
    final apiClientImpl = getIt<ApiClient>();
    final response = await apiClientImpl.postRequest(
      url: ApiEndPoint.register,
      requestData: user.toJson(),
    );
    print("register: ${response.statusCode}");
    if (response.status == STATUS.SUCCESS) {
      final data = response.data;
      print("register success: ${response.statusCode}");
      return Resource(
        data: LoginResponse.fromJson(data),
        status: STATUS.SUCCESS,
        statusCode: response.statusCode,
      );
    } else {
      return Resource(
        status: STATUS.ERROR,
        message: response.message,
        statusCode: response.statusCode,
      );
    }
  }
}
