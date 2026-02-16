import 'package:clerk_auth/clerk_auth.dart';
import 'package:flutter/material.dart';
import '../../../../core/network/dio_client.dart';

class AuthRepository {
  final DioClient _client;
  final Auth _auth;

  AuthRepository(this._client, this._auth);

  Future<void> signIn({required String email, required String pin}) async {
    try {
      await _auth.attemptSignIn(
        identifier: email.trim(),
        password: pin.trim(),
        strategy: Strategy.password,
      );
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }

  // lib/features/auth/data/repositories/auth_repository.dart

  Future<void> signInWithGoogle() async {
    try {
      debugPrint('--- Repository: Hard Resetting Session ---');

      // Sign out to clear the active local session
      await _auth.signOut();

      debugPrint('--- Repository: Triggering Fresh Google Flow ---');
      await _auth.attemptSignIn(
        strategy: Strategy.oauthGoogle,
      );
    } catch (e) {
      debugPrint('--- Repository: Google SSO Error: $e ---');
      throw Exception("Google SSO failed: $e");
    }
  }

  Future<void> signOut() async => await _auth.signOut();

  Future<String?> getSessionToken() async => _auth.session?.id;
}