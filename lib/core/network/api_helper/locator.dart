import 'package:bharat_bhumi/core/network/api_client/api_client.dart';
import 'package:bharat_bhumi/core/network/api_client/api_client_impl.dart';
import 'package:bharat_bhumi/core/network/network_repo/network_client.dart';
import 'package:bharat_bhumi/core/network/network_repo/network_client_impl.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref_impl.dart';
import 'package:bharat_bhumi/features/auth_module/data/auth_usecase.dart';
import 'package:bharat_bhumi/features/auth_module/data/auth_usecase_impl.dart';
import 'package:bharat_bhumi/features/feed_module/data/feed_usecase.dart';
import 'package:bharat_bhumi/features/feed_module/data/feed_usecase_impl.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void init() {
  // register your usecases here
  getIt.registerLazySingleton<SharedPref>(() => SharedPrefImpl());
  getIt.registerLazySingleton<ApiClient>(() => ApiClientImpl());
  getIt.registerLazySingleton<NetworkClient>(() => NetworkClientImpl());

  getIt.registerLazySingleton<AuthUsecase>(() => AuthUsecaseImpl());
  getIt.registerLazySingleton<FeedUsecase>(() => FeedUsecaseImpl());
}
