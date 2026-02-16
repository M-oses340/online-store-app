import 'dart:io';

class ApiConstants {
  static String get baseUrl {
    // Force Vercel for testing, even in Debug mode
    const forceProd = true;

    if (forceProd) {
      return "https://sokoni-mobile-app.vercel.app/api";
    } else {
      return Platform.isAndroid ? "http://10.0.2.2:3000/api" : "http://localhost:3000/api";
    }
  }

  static const String login = "/auth/login";
  static const String register = "/auth/register";
  static const String userProfile = "/user/profile";
}