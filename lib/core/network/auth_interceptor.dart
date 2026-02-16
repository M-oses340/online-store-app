import 'package:dio/dio.dart';
import 'package:clerk_auth/clerk_auth.dart';
import 'package:flutter/foundation.dart';
import '../di/injection.dart';

class AuthInterceptor extends Interceptor {
  // lib/core/network/auth_interceptor.dart

  // lib/core/network/auth_interceptor.dart

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final auth = sl<Auth>();

      // 1. Try top-level session
      // 2. Try the client's explicit active session
      // 3. Try the first session in the client's session list
      final session = auth.session ??
          auth.client.activeSession ??
          (auth.client.sessions.isNotEmpty ? auth.client.sessions.first : null);

      if (session != null) {
        // In this beta, session.id is the actual session token (sess_...)
        final String token = session.id;
        options.headers['Authorization'] = 'Bearer $token';

        if (kDebugMode) {
          print("AUTH_INTERCEPTOR: Successfully found session and attached token.");
        }
      } else {
        if (kDebugMode) {
          print("AUTH_INTERCEPTOR: Critical - No session found in Clerk Client.");
        }
      }
    } catch (e) {
      debugPrint("AuthInterceptor Error: $e");
    }
    return handler.next(options);
  }
}