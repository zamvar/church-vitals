// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/admin/data/repositories/report_view_repository.dart'
    as _i525;
import '../../features/auth/data/services/auth_service.dart' as _i449;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/vitals/data/repositories/vitals_repository.dart'
    as _i104;
import '../../features/vitals/presentation/bloc/vitals_dashboard_bloc.dart'
    as _i83;
import '../../features/vitals/presentation/bloc/vitals_wizard/vitals_wizard_bloc.dart'
    as _i324;
import '../database/app_database.dart' as _i982;
import 'firebase_module.dart' as _i616;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.singleton<_i982.AppDatabase>(() => _i982.AppDatabase());
    gh.singleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.singleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i116.GoogleSignIn>(() => firebaseModule.googleSignIn);
    gh.lazySingleton<_i104.VitalsRepository>(
      () => _i104.VitalsRepository(
        gh<_i982.AppDatabase>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i324.VitalsWizardBloc>(
      () => _i324.VitalsWizardBloc(
        gh<_i974.FirebaseFirestore>(),
        gh<_i104.VitalsRepository>(),
      ),
    );
    gh.singleton<_i449.AuthService>(
      () => _i449.AuthService(
        gh<_i59.FirebaseAuth>(),
        gh<_i116.GoogleSignIn>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.factory<_i83.VitalsDashboardBloc>(
      () => _i83.VitalsDashboardBloc(gh<_i104.VitalsRepository>()),
    );
    gh.lazySingleton<_i525.ReportViewRepository>(
      () => _i525.ReportViewRepository(gh<_i974.FirebaseFirestore>()),
    );
    gh.factory<_i797.AuthBloc>(() => _i797.AuthBloc(gh<_i449.AuthService>()));
    return this;
  }
}

class _$FirebaseModule extends _i616.FirebaseModule {}
