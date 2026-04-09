import 'package:church_vitals/features/auth/data/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'auth_bloc.freezed.dart';

// --- Events ---
@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = _Started;
  const factory AuthEvent.signInWithGoogleRequested() =
      _SignInWithGoogleRequested;
  const factory AuthEvent.signOutRequested() = _SignOutRequested;
}

// --- States ---
@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(User user) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.error(String message) = _Error;
}

// --- Bloc ---
@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._authService) : super(const AuthState.initial()) {
    on<_Started>(_onStarted);
    on<_SignInWithGoogleRequested>(_onSignInWithGoogleRequested);
    on<_SignOutRequested>(_onSignOutRequested);
  }

  final AuthService _authService;

  Future<void> _onStarted(
    _Started event,
    Emitter<AuthState> emit,
  ) async {
    final user = _authService.currentUser;
    if (user != null) {
      emit(AuthState.authenticated(user));
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> _onSignInWithGoogleRequested(
    _SignInWithGoogleRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final credential = await _authService.signInWithGoogle();
      if (credential?.user != null) {
        emit(AuthState.authenticated(credential!.user!));
      } else {
        emit(const AuthState.unauthenticated());
      }
    } on Exception catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> _onSignOutRequested(
    _SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _authService.signOut();
    emit(const AuthState.unauthenticated());
  }
}
