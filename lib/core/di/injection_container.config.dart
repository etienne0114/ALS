// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:angular_leaf_app/features/auth/data/datasources/auth_local_data_source.dart'
    as _i23;
import 'package:angular_leaf_app/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i61;
import 'package:angular_leaf_app/features/auth/data/repositories/auth_repository_impl.dart'
    as _i34;
import 'package:angular_leaf_app/features/auth/domain/repositories/auth_repository.dart'
    as _i645;
import 'package:angular_leaf_app/features/auth/domain/usecases/login_usecase.dart'
    as _i485;
import 'package:angular_leaf_app/features/auth/domain/usecases/register_usecase.dart'
    as _i509;
import 'package:angular_leaf_app/features/auth/presentation/bloc/auth_bloc.dart'
    as _i1010;
import 'package:angular_leaf_app/features/image_classification/data/datasources/image_classification_local_data_source.dart'
    as _i544;
import 'package:angular_leaf_app/features/image_classification/data/datasources/image_classification_remote_data_source.dart'
    as _i901;
import 'package:angular_leaf_app/features/image_classification/data/repositories/image_classification_repository_impl.dart'
    as _i643;
import 'package:angular_leaf_app/features/image_classification/domain/repositories/image_classification_repository.dart'
    as _i661;
import 'package:angular_leaf_app/features/image_classification/domain/usecases/classify_image_usecase.dart'
    as _i973;
import 'package:angular_leaf_app/features/image_classification/presentation/bloc/image_classification_bloc.dart'
    as _i1015;
import 'package:angular_leaf_app/core/di/app_module.dart' as _i898;
import 'package:angular_leaf_app/core/network/dio_client.dart' as _i1049;
import 'package:angular_leaf_app/shared/services/sqlite_service.dart' as _i78;
import 'package:angular_leaf_app/shared/services/sync_service.dart' as _i234;
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i895.Connectivity>(() => appModule.connectivity);
    gh.lazySingleton<_i78.SQLiteService>(() => _i78.SQLiteService());
    gh.lazySingleton<_i1049.DioClient>(
      () => _i1049.DioClient(
        dio: gh<_i361.Dio>(),
        sharedPreferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i23.AuthLocalDataSource>(
      () => _i23.AuthLocalDataSourceImpl(
        sharedPreferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i544.ImageClassificationLocalDataSource>(
      () => _i544.ImageClassificationLocalDataSourceImpl(
        sqliteService: gh<_i78.SQLiteService>(),
      ),
    );
    gh.lazySingleton<_i901.ImageClassificationRemoteDataSource>(
      () => _i901.ImageClassificationRemoteDataSourceImpl(
        dioClient: gh<_i1049.DioClient>(),
      ),
    );
    gh.lazySingleton<_i661.ImageClassificationRepository>(
      () => _i643.ImageClassificationRepositoryImpl(
        remoteDataSource: gh<_i901.ImageClassificationRemoteDataSource>(),
        localDataSource: gh<_i544.ImageClassificationLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i61.AuthRemoteDataSource>(
      () => _i61.AuthRemoteDataSourceImpl(dioClient: gh<_i1049.DioClient>()),
    );
    gh.lazySingleton<_i973.ClassifyImageUseCase>(
      () =>
          _i973.ClassifyImageUseCase(gh<_i661.ImageClassificationRepository>()),
    );
    gh.lazySingleton<_i234.SyncService>(
      () => _i234.SyncService(
        localDataSource: gh<_i544.ImageClassificationLocalDataSource>(),
        remoteDataSource: gh<_i901.ImageClassificationRemoteDataSource>(),
        connectivity: gh<_i895.Connectivity>(),
      ),
    );
    gh.lazySingleton<_i645.AuthRepository>(
      () => _i34.AuthRepositoryImpl(
        remoteDataSource: gh<_i61.AuthRemoteDataSource>(),
        localDataSource: gh<_i23.AuthLocalDataSource>(),
      ),
    );
    gh.factory<_i1015.ImageClassificationBloc>(
      () => _i1015.ImageClassificationBloc(
        classifyImageUseCase: gh<_i973.ClassifyImageUseCase>(),
      ),
    );
    gh.lazySingleton<_i485.LoginUseCase>(
      () => _i485.LoginUseCase(gh<_i645.AuthRepository>()),
    );
    gh.lazySingleton<_i509.RegisterUseCase>(
      () => _i509.RegisterUseCase(gh<_i645.AuthRepository>()),
    );
    gh.factory<_i1010.AuthBloc>(
      () => _i1010.AuthBloc(
        loginUseCase: gh<_i485.LoginUseCase>(),
        registerUseCase: gh<_i509.RegisterUseCase>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i898.AppModule {}
