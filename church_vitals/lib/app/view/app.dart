import 'package:church_vitals/app/router/app_router.dart';
import 'package:church_vitals/core/di/injection.dart';
import 'package:church_vitals/core/theme/app_theme.dart';
import 'package:church_vitals/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:church_vitals/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>()..add(const AuthEvent.started()),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.mapOrNull(
            authenticated: (_) => _appRouter.replace(const VitalsHomeRoute()),
            unauthenticated: (_) => _appRouter.replace(const LoginRoute()),
          );
        },
        child: MaterialApp.router(
          title: 'ChurchVitals',
          theme: AppTheme.light,
          routerConfig: _appRouter.config(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
