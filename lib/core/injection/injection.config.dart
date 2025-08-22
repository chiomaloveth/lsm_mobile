// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/presentation/provider/auth_provider.dart' as _i840;
import '../../features/auth/repository/auth_repository.dart' as _i871;
import '../../features/auth/repository/i_auth_repository.dart' as _i928;
import '../../features/explore/presentation/provider/explore_provider.dart'
    as _i769;
import '../../features/explore/repository/explore_repository.dart' as _i566;
import '../../features/explore/repository/i_explore_repository.dart' as _i853;
import '../../features/post/provider/post_provider.dart' as _i875;
import '../../features/post/repository/i_post_repository.dart' as _i856;
import '../../features/post/repository/post_repository.dart' as _i1023;
import '../../features/profile/presentation/provider/profile_provider.dart'
    as _i990;
import '../../features/profile/repository/i_profile_repository.dart' as _i49;
import '../../features/profile/repository/profile_repository.dart' as _i492;
import '../local_repository/local_storage.dart' as _i534;
import '../service/provider/upload_provider.dart' as _i238;
import '../service/repository/i_upload_repository.dart' as _i333;
import '../service/repository/upload_repository.dart' as _i917;
import 'modules.dart' as _i738;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i566.ExploreRepository>(
      () => _i853.IExploreRepository(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i534.LocalStorage>(
      () => _i534.LocalStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i917.UploadRepository>(
      () => _i333.IUploadRepository(gh<_i361.Dio>(), gh<_i534.LocalStorage>()),
    );
    gh.factory<_i769.ExploreProvider>(
      () => _i769.ExploreProvider(gh<_i566.ExploreRepository>()),
    );
    gh.lazySingleton<_i238.UploadProvider>(
      () => _i238.UploadProvider(
        gh<_i917.UploadRepository>(),
        gh<_i534.LocalStorage>(),
      ),
    );
    gh.lazySingleton<_i1023.PostRepository>(
      () => _i856.IPostRepository(gh<_i534.LocalStorage>(), gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i492.ProfileRepository>(
      () => _i49.IProfileRepository(
        localStorage: gh<_i534.LocalStorage>(),
        dio: gh<_i361.Dio>(),
      ),
    );
    gh.lazySingleton<_i871.AuthRepository>(
      () => _i928.IAuthRepository(gh<_i361.Dio>(), gh<_i534.LocalStorage>()),
    );
    gh.factory<_i875.PostProvider>(
      () => _i875.PostProvider(gh<_i1023.PostRepository>()),
    );
    gh.factory<_i990.ProfileProvider>(
      () => _i990.ProfileProvider(
        profileRepository: gh<_i492.ProfileRepository>(),
      ),
    );
    gh.factory<_i840.AuthProvider>(
      () => _i840.AuthProvider(
        gh<_i871.AuthRepository>(),
        gh<_i534.LocalStorage>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i738.RegisterModule {}
