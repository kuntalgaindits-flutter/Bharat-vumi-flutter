import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/status.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:bharat_bhumi/features/auth_module/data/auth_usecase.dart';
import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';

enum LoginType { phone, email }

// State for form (Notifier)
class LoginFormState {
  final String userId;
  final String password;
  final bool passwordVisible;

  LoginFormState({
    this.userId = '',
    this.password = '',
    this.passwordVisible = false,
  });

  LoginFormState copyWith({
    String? userId,
    String? password,
    bool? passwordVisible,
  }) {
    return LoginFormState(
      userId: userId ?? this.userId,
      password: password ?? this.password,
      passwordVisible: passwordVisible ?? this.passwordVisible,
    );
  }
}

class LoginFormNotifier extends AsyncNotifier<LoginFormState> {
  @override
  Future<LoginFormState> build() async => LoginFormState();
  bool isLoading = false;

  void setIdentifier(String value) {
    final current = state.value ?? LoginFormState();
    state = AsyncData(current.copyWith(userId: value));
  }

  void setPassword(String value) {
    final current = state.value ?? LoginFormState();
    state = AsyncData(current.copyWith(password: value));
  }

  void togglePasswordVisibility() {
    final current = state.value ?? LoginFormState();
    state = AsyncData(
      current.copyWith(passwordVisible: !current.passwordVisible),
    );
  }

  Future<bool> login({required String phone, required String password}) async {
    if (phone.isEmpty || password.isEmpty) {
      debugPrint("Please fill all fields");
      return false;
    }

    isLoading = true;

    try {
      final AuthUsecase repository = getIt<AuthUsecase>();
      final SharedPref pref = getIt<SharedPref>();

      /// 🔹 1. Main login
      final res = await repository.login(phone: phone, password: password);

      if (res.status != STATUS.SUCCESS || res.data == null) {
        debugPrint("Login failed");
        return false;
      }

      final loginData = res.data!;

      /// ✅ Main login success — always store main token
      pref.setUserAuthToken(loginData.token ?? "");
      pref.setId(loginData.loggedInUser.id ?? "");

      /// 🎉 Final success state
      state = AsyncData(state.value!);
      return true;
    } catch (e, s) {
      debugPrint("Login error: $e");
      debugPrintStack(stackTrace: s);
      debugPrint("Something went wrong");
      return false;
    } finally {
      isLoading = false;
    }
  }

  Future<String> register({required RegisterUserParam param}) async {
    if (param.mobile.isEmpty || param.password.isEmpty) {
      debugPrint("Please fill all fields");
      return "";
    }

    isLoading = true;

    try {
      final AuthUsecase repository = getIt<AuthUsecase>();
      final SharedPref pref = getIt<SharedPref>();

      /// 🔹 1. Main login
      final res = await repository.register(user: param);

      if (res.status != STATUS.SUCCESS || res.data == null) {
        debugPrint("register failed");
        return res.message ?? "Something went wrong";
      }

      final loginData = res.data!;

      print("TOKEN: ${loginData.token}");

      /// ✅ Main login success — always store main token
      pref.setUserAuthToken(loginData.token ?? "");
      pref.setId(loginData.loggedInUser.id ?? "");

      /// 🎉 Final success state
      state = AsyncData(state.value!);
      return res.message ?? "Success";
    } catch (e, s) {
      debugPrint("register error: $e");
      debugPrintStack(stackTrace: s);
      debugPrint("Something went wrong");
      return "Something went wrong ";
    } finally {
      isLoading = false;
    }
  }

  Future<void> getLoggedInuser() async {
    isLoading = true;
    final repository = getIt<AuthUsecase>();
    final res = await repository.getLoginUser();
    final SharedPref pref = getIt<SharedPref>();

    if (res.status == STATUS.ERROR || res.data == null) {
      throw res;
    }

    final login = res.data!;
    pref.setLoginStatus(true);
    pref.setUserId(login.loggedInUser.userId ?? "");
    pref.setUserType(login.loggedInUser.userType ?? "");
    pref.setId(login.loggedInUser.id ?? "");

    // print(permissionList);
    isLoading = false;
  }

  Future<void> logout() async {
    final repository = getIt<AuthUsecase>();
    final SharedPref pref = getIt<SharedPref>();

    try {
      /// 🔹 1. Call API logout (optional, server-side session invalidation)
      final res = await repository.logout();

      if (res.status != STATUS.SUCCESS) {
        debugPrint("Server logout failed: ${res.message}");
        // You may still clear local data even if server logout fails
      }

      /// 🔹 2. Clear local preferences / tokens
      pref.clearOnLogout();

      /// 🔹 3. Reset local state
      state = AsyncData(LoginFormState());

      debugPrint("Logout successful");
    } catch (e, s) {
      debugPrint("Logout error: $e");
      debugPrintStack(stackTrace: s);
    }
  }
}

final loginFormProvider =
    AsyncNotifierProvider<LoginFormNotifier, LoginFormState>(
      LoginFormNotifier.new,
    );
