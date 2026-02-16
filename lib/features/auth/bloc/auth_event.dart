part of 'auth_bloc.dart';

abstract class AuthEvent {}

/// Checks if there is an existing session when the app starts
class AuthCheckRequested extends AuthEvent {}

/// Triggered when the user clicks the "Login" button
class SignInRequested extends AuthEvent {
  final String email;
  final String pin;

  SignInRequested({required this.email, required this.pin});
}
class GoogleSignInRequested extends AuthEvent {}
/// Triggered when the user logs out
class SignOutRequested extends AuthEvent {}