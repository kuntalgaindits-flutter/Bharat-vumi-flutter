import 'dart:convert';

import 'package:bharat_bhumi/core/constants/app_strings.dart';
import 'package:bharat_bhumi/core/helpers/common_utils.dart';
import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/resource.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:bharat_bhumi/core/network/network_repo/network_client.dart';
import 'package:dio/dio.dart';

import 'api_client.dart';

class ApiClientImpl extends ApiClient {
  final NetworkClient _networkClient = getIt<NetworkClient>();
  @override
  String handleDioError(DioException e) {
    var msg = "";
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        break;
      case DioExceptionType.receiveTimeout:
        break;
      case DioExceptionType.unknown:
        if (e.message!.contains('SocketException')) {
          msg = AppStrings.checkInternet;
        } else {
          msg = AppStrings.somethingWentWrong;
        }
        break;
      default:
        msg = AppStrings.somethingWentWrong;
        break;
    }
    return msg;
  }

  @override
  Future<Resource> getRequest({
    required String url,
    bool showLoadingState = false,
    Map<String, dynamic>? requestData,
    Map<String, String>? header,
  }) async {
    int statusCode = 200;
    try {
      CommonUtils().loadingState(isLoading: showLoadingState);

      var response = await Dio().get(
        url,
        queryParameters: requestData,
        options: Options(headers: header),
      );
      CommonUtils().loadingState(isLoading: false);

      statusCode = response.statusCode ?? 200;

      return Resource(
        status: response.data['success'] == true
            ? STATUS.SUCCESS
            : STATUS.ERROR,
        data: response.data['data'],
        message: response.data['msg'],
      );
    } on DioException catch (e) {
      CommonUtils().loadingState(isLoading: false);

      if (e.response != null && e.response!.data != null) {
        Map<String, dynamic> responses = e.response?.data ?? {};
        print("status code: ${e.response?.statusCode}");

        return Resource(
          status: STATUS.ERROR,
          message:
              responses['msg'] ??
              _networkClient.getHttpErrorMessage(
                statusCode: e.response!.statusCode ?? statusCode,
              ),
          statusCode: e.response!.statusCode ?? statusCode,
        );
      } else {
        return Resource(
          status: STATUS.ERROR,
          message: AppStrings.somethingWentWrong,
          statusCode: e.response?.statusCode ?? statusCode,
        );
      }
    }
  }

  @override
  Future<Resource> postRequest({
    required String url,
    required Map<String, dynamic> requestData,
    Map<String, String>? header,
  }) async {
    print("post request");
    try {
      CommonUtils().loadingState(isLoading: false);

      var response = await Dio().post(
        url,
        data: jsonEncode(requestData),
        options: Options(headers: header),
      );
      CommonUtils().loadingState(isLoading: false);

      return Resource(
        status: response.data['success'] == true
            ? STATUS.SUCCESS
            : STATUS.ERROR,
        data: response.data['data'],
        message: response.data['msg'],
        statusCode: response.statusCode!,
      );
    } on DioException catch (e) {
      CommonUtils().loadingState(isLoading: false);

      final response = e.response;

      if (response != null) {
        // Safely extract message
        String message;

        // Try to decode Map if possible
        if (response.data is Map<String, dynamic>) {
          final Map<String, dynamic> responses =
              response.data as Map<String, dynamic>;
          message =
              responses['message'] ??
              _networkClient.getHttpErrorMessage(
                statusCode: response.statusCode ?? 0,
              );
        } else {
          // If not a map (like a string or HTML)
          message = _networkClient.getHttpErrorMessage(
            statusCode: response.statusCode ?? 0,
          );
        }

        return Resource(
          status: STATUS.ERROR,
          message: message,
          statusCode: response.statusCode ?? 0,
        );
      } else {
        // Response is null (no internet / timeout / etc.)
        return Resource(
          status: STATUS.ERROR,
          message: AppStrings.somethingWentWrong,
          statusCode: 0,
        );
      }
    }
  }

  @override
  Future<Resource> postRequestMultiData({
    required String url,
    required FormData requestData,
    Map<String, String>? header,
  }) async {
    int statusCode = 200;

    try {
      CommonUtils().loadingState(isLoading: false);

      var response = await Dio().post(
        url,
        data: requestData,
        options: Options(headers: header),
      );
      CommonUtils().loadingState(isLoading: false);
      statusCode = response.statusCode ?? 200;
      ///////////////////////////////////////
      print("*********** Request ********");
      print(requestData.toString());
      print("*********** Response ********");
      print(
        Resource(
          status: response.data['success'] ? STATUS.SUCCESS : STATUS.ERROR,
          data: response.data['data'],
          message: response.data['message'],
        ).toString(),
      );
      print("*********** End ********");
      ///////////////////////////////////
      return Resource(
        status: response.data['success'] ? STATUS.SUCCESS : STATUS.ERROR,
        data: response.data['data'],
        message: response.data['message'],
      );
    } on DioException catch (e) {
      CommonUtils().loadingState(isLoading: false);
      if (e.response != null) {
        print("*********** Request ********");
        print(requestData.toString());
        print("*********** Response ********");

        print("*********** End ********");
        Map<String, dynamic> responses = e.response?.data ?? {};
        return Resource(
          status: STATUS.ERROR,
          message:
              responses['message'] ??
              _networkClient.getHttpErrorMessage(
                statusCode: e.response!.statusCode!,
              ),
          statusCode: e.response!.statusCode!,
        );
      } else {
        return Resource(
          status: STATUS.ERROR,
          message: AppStrings.somethingWentWrong,
          statusCode: statusCode,
        );
      }
    }
  }

  @override
  Future<Resource> deleteRequest({
    required String url,
    Map<String, dynamic>? requestData,
    Map<String, String>? header,
  }) async {
    int statusCode = 200;
    try {
      CommonUtils().loadingState(isLoading: false);
      var response = await Dio().delete(
        url,
        data: requestData,
        options: Options(headers: header),
      );
      statusCode = response.statusCode ?? 200;
      CommonUtils().loadingState(isLoading: false);

      return Resource(
        status: response.data['success'] ? STATUS.SUCCESS : STATUS.ERROR,
        data: response.data['data'],
        message: response.data['message'],
      );
    } on DioException catch (e) {
      CommonUtils().loadingState(isLoading: false);

      if (e.response != null) {
        Map<String, dynamic> responseData = e.response?.data ?? {};
        return Resource(
          status: STATUS.ERROR,
          message:
              responseData['message'] ??
              _networkClient.getHttpErrorMessage(
                statusCode: e.response!.statusCode!,
              ),
        );
      } else {
        return Resource(
          status: STATUS.ERROR,
          message: AppStrings.somethingWentWrong,
          statusCode: statusCode,
        );
      }
    }
  }

  @override
  Future<Resource> putRequest({
    required String url,
    required Map<String, dynamic> requestData,
    Map<String, String>? header,
  }) async {
    print("put request");
    try {
      CommonUtils().loadingState(isLoading: false);

      var response = await Dio().put(
        url,
        data: jsonEncode(requestData),
        options: Options(headers: header),
      );
      CommonUtils().loadingState(isLoading: false);

      return Resource(
        status: response.data['success'] == true
            ? STATUS.SUCCESS
            : STATUS.ERROR,
        data: response.data['data'],
        message: response.data['msg'],
        statusCode: response.statusCode!,
      );
    } on DioException catch (e) {
      CommonUtils().loadingState(isLoading: false);

      final response = e.response;

      if (response != null) {
        // Safely extract message
        String message;

        // Try to decode Map if possible
        if (response.data is Map<String, dynamic>) {
          final Map<String, dynamic> responses =
              response.data as Map<String, dynamic>;
          message =
              responses['msg'] ??
              _networkClient.getHttpErrorMessage(
                statusCode: response.statusCode ?? 0,
              );
        } else {
          // If not a map (like a string or HTML)
          message = _networkClient.getHttpErrorMessage(
            statusCode: response.statusCode ?? 0,
          );
        }

        return Resource(
          status: STATUS.ERROR,
          message: message,
          statusCode: response.statusCode ?? 0,
        );
      } else {
        // Response is null (no internet / timeout / etc.)
        return Resource(
          status: STATUS.ERROR,
          message: AppStrings.somethingWentWrong,
          statusCode: 0,
        );
      }
    }
  }
}
