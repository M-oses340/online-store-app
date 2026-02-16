import 'dart:async';
import 'package:get_it/get_it.dart';
import 'package:clerk_auth/clerk_auth.dart';
import 'package:dio/dio.dart';
import '../network/dio_client.dart';
import '../../features/auth/data/repositories/auth_repository.dart';
import '../../features/auth/bloc/auth_bloc.dart';

// --- NEW SHOP IMPORTS ---
import '../../features/shop/data/datasources/shop_remote_datasource.dart';
import '../../features/shop/data/repositories/shop_repository_impl.dart';
import '../../features/shop/domain/repositories/i_shop_repository.dart';
import '../../features/shop/bloc/shop_bloc.dart';

final sl = GetIt.instance;

class MyPersistor extends Persistor {
  @override
  Future<void> initialize() async {}
  @override
  void terminate() {}
  @override
  FutureOr<void> delete(String key) async {}
  @override
  FutureOr<T?> read<T>(String key) async => null;
  @override
  FutureOr<void> write<T>(String key, T value) async {}
}
Future<void> init() async {
  // 1. Clerk Auth Configuration
  final config = AuthConfig(
    publishableKey: 'pk_test_Y2xhc3NpYy1ib25lZmlzaC03MC5jbGVyay5hY2NvdW50cy5kZXYk',
    persistor: MyPersistor(),
  );

  final auth = Auth(config: config);
  await auth.initialize();

  sl.registerSingleton<Auth>(auth);

  // 2. Core / External
  // Register DioClient which internalizes the AuthInterceptor & API constants
  sl.registerLazySingleton(() => DioClient());

  // 3. Auth Feature
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository(
    sl<DioClient>(), // First parameter: _client
    sl<Auth>(),      // Second parameter: _auth
  ));

  sl.registerFactory(() => AuthBloc(sl<AuthRepository>()));
  // --- 4. SHOP FEATURE REGISTRATION ---

  // FIX: Inject DioClient instead of the raw Dio instance
  sl.registerLazySingleton<IShopRemoteDataSource>(
        () => ShopRemoteDataSourceImpl(sl<DioClient>()),
  );

  sl.registerLazySingleton<IShopRepository>(
        () => ShopRepositoryImpl(sl<IShopRemoteDataSource>()),
  );

  sl.registerFactory(() => ShopBloc(sl<IShopRepository>()));
}