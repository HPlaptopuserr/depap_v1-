import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Нэвтрээгүй дэлгэцүүдийн замууд
import 'presentation/screens/auth/splash_screen.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/auth/main_screen.dart';

import 'presentation/screens/main/home_screen.dart';
import 'presentation/screens/main/profile_screen.dart';
import 'presentation/screens/main/watchlist_screen.dart';
import 'presentation/screens/main/favorites_screen.dart';
// import 'screens/my_folder/s.dart';
import 'presentation/screens/main/shorts_screen.dart';
import 'presentation/screens/teachers/teachers_list.dart';
import 'presentation/screens/main/lessons_list.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Depap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/main': (context) => const MainScreen(),

        '/home': (context) => const HomeScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/watchlist': (context) => const WatchlistScreen(),
        //        '/LocalVideoScreen': (context) => const LocalVideoScreen(),
        '/shorts': (context) => const ShortsScreen(),
        '/teacherslist': (context) => TeachersList(courses: courses),
        '/lessonslist': (context) => const LessonsList(),
      },
    );
  }
}

final courses = [
  {
    'title': 'Computer Course',
    'lessons': '15 Lessons',
    'color': Colors.grey,
    'icon': Icons.computer,
    'image': 'assets/img/image.png',
  },
  {
    'title': 'Mathematics Course',
    'lessons': '20 Lessons',
    'color': Colors.orange,
    'icon': Icons.calculate,
    'image': 'assets/img/image.png',
  },
  {
    'title': 'Physics Course',
    'lessons': '18 Lessons',
    'color': Colors.blue,
    'icon': Icons.science,
    'image': 'assets/img/image.png',
  },
];
