import 'dart:async';

import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:bharat_bhumi/features/auth_module/data/auth_usecase.dart';
import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

LoginResponse getDummyUser() {
  return LoginResponse(
    token: "dummy_token_123456",
    loggedInUser: LoggedInUser(
      id: "user001",
      userId: "U001",
      name: "Kuntal Dev 🚀",
      email: "kuntal.dev@example.com",
      mobile: "9876543210",
      joiningDate: DateTime.now().toIso8601String(),
      userType: "USER",
      status: "ACTIVE",
      deleted: false,
      createdAt: DateTime.now().toIso8601String(),
      updatedAt: DateTime.now().toIso8601String(),
      v: 0,
    ),
  );
}

// class UserProvider extends AsyncNotifier<LoginResponse> {
//   @override
//   FutureOr<LoginResponse> build() async {
//     final usecases = getIt<AuthUsecase>();
//     final res = await usecases.getLoginUser();

//     if (res.status == STATUS.SUCCESS && res.data is LoginResponse) {
//       return (res.data as LoginResponse);
//     }

//     final msg = res.message ?? 'Failed to fetch categories';
//     throw Exception('$msg (code: ${res.statusCode})');
//   }
// }

class UserProvider extends AsyncNotifier<LoginResponse> {
  @override
  Future<LoginResponse> build() async {
    // 🕒 Fake network delay
    await Future.delayed(const Duration(seconds: 2));

    // 🎭 Return dummy user
    return getDummyUser();

    // 🔥 Switch back to real API later:
    /*
    final usecases = getIt<AuthUsecase>();
    final res = await usecases.getLoginUser();

    if (res.status == STATUS.SUCCESS && res.data is LoginResponse) {
      return res.data as LoginResponse;
    }

    throw Exception(res.message ?? 'Failed to fetch user');
    */
  }
}

final userProvider = AsyncNotifierProvider<UserProvider, LoginResponse>(
  UserProvider.new,
);
