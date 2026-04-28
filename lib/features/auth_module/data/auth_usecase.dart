import 'package:bharat_bhumi/core/network/api_helper/resource.dart';
import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';

abstract class AuthUsecase {
  Future<Resource<LoginResponse>> login({
    required String phone,
    required String password,
  });

  Future<Resource<LoginResponse>> register({required RegisterUserParam user});

  Future<Resource<LoginResponse>> getLoginUser();

  Future<Resource<void>> logout();
}
