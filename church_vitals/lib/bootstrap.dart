import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:church_vitals/core/di/injection.dart';
import 'package:church_vitals/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(
  FutureOr<Widget> Function() builder, {
  required String env,
}) async {
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
  };

  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase using auto-generated options from flutterfire configure.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Google Sign-In with Web Client ID (Required in v7.2.0+)
  await GoogleSignIn.instance.initialize(
    clientId:
        '463210577290-2ds6hvbrt5i71cg6jctqe1ocb7qhbsv7.apps.googleusercontent.com',
    serverClientId: kIsWeb
        ? null
        : '463210577290-2ds6hvbrt5i71cg6jctqe1ocb7qhbsv7.apps.googleusercontent.com',
  );

  // Configure DI
  await configureDependencies(env: env);

  Bloc.observer = const AppBlocObserver();

  runApp(await builder());
}
