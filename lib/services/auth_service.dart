import 'dart:async';
import 'package:logger/logger.dart';

var logger = Logger();

class AuthService {
  Future<String?> getCurrentUserEmail() async {
    await Future.delayed(const Duration(seconds: 1));
    return "user@example.com";
  }

  Future<void> signInWithEmail(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return;
  }

  Future<void> register(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return;
  }

  Future<void> signOut() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      logger.i("User signed out successfully.");
    } catch (e) {
      logger.e("Error signing out: $e");
    }
  }
}
