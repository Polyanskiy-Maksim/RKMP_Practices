// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:practice9/data/term_database.dart' as _i1024;
import 'package:practice9/data/terms_repository.dart' as _i64;
import 'package:practice9/pages/terms_list/bloc/terms_bloc.dart' as _i22;
import 'package:practice9/theme/theme_cubit.dart' as _i281;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i281.ThemeCubit>(() => _i281.ThemeCubit());
    gh.lazySingleton<_i1024.AppDatabase>(() => _i1024.AppDatabase());
    gh.lazySingleton<_i64.TermsRepository>(
      () => _i64.DriftTermsRepository(gh<_i1024.AppDatabase>()),
    );
    gh.factory<_i22.TermsBloc>(
      () => _i22.TermsBloc(gh<_i64.TermsRepository>()),
    );
    return this;
  }
}
