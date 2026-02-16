import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    // Registering the handlers for each event
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<SignInRequested>(_onSignInRequested);
    on<SignOutRequested>(_onSignOutRequested);
    on<GoogleSignInRequested>(_onGoogleSignInRequested);
  }

  /// Check if the user is already logged in (runs on app startup)
  Future<void> _onAuthCheckRequested(
      AuthCheckRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());
    final token = await authRepository.getSessionToken();
    if (token != null) {
      emit(Authenticated());
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _onSignInRequested(
      SignInRequested event,
      Emitter<AuthState> emit,
      ) async {
    debugPrint('--- Bloc: Starting Sign In for ${event.email} ---');
    emit(AuthLoading());

    try {
      // 1. Check if the repository call completes
      await authRepository.signIn(
        email: event.email,
        pin: event.pin,
      );

      debugPrint('--- Bloc: Repository Sign In Success! ---');

      // 2. This must match the 'state is Authenticated' in your Wrapper
      emit(Authenticated());
      debugPrint('--- Bloc: Emitted Authenticated State ---');

    } catch (e) {
      debugPrint('--- Bloc: Sign In Failed: ${e.toString()} ---');
      emit(AuthFailure(e.toString()));
    }
  }

  /// Logic for Logging out
  Future<void> _onSignOutRequested(
      SignOutRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());
    await authRepository.signOut();
    emit(Unauthenticated());
  }

  Future<void> _onGoogleSignInRequested(
      GoogleSignInRequested event,
      Emitter<AuthState> emit,
      ) async {
    debugPrint('--- Bloc: Starting Google SSO ---');
    emit(AuthLoading());
    try {
      await authRepository.signInWithGoogle();
      debugPrint('--- Bloc: Google SSO Success! ---');
      emit(Authenticated());
    } catch (e) {
      debugPrint('--- Bloc: Google SSO Failed: ${e.toString()} ---');
      emit(AuthFailure(e.toString()));
    }
  }
}