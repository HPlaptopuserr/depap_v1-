import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Нэвтрээгүй дэлгэцүүд (Auth)-ийн файлыг ижил фолдер дотроос импорт хийж байна.
import 'splash_screen.dart';
import 'login_screen.dart';
// Нэвтрсэн дэлгэцүүдийн файлыг "main" фолдер дотроос импорт хийж байна.
import '../main/home_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Холболт ачаалсан үед:
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }
        // Хэрэглэгч олдсон бол нэвтрсэн дэлгэц, бусаддаа:
        if (snapshot.hasData) {
          return const HomeScreen();
        }
        // Хэрэглэгч нэвтрээгүй бол нэвтрэлттэй дэлгэц
        return const LoginScreen();
      },
    );
  }
}
