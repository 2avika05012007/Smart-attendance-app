import 'package:flutter/material.dart';

// 🔹 Screens
import 'screens/login_screen.dart';
import 'screens/admin_dashboard.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';

// 🔹 Global App State
class AppState {
  static String sessionId = "";
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Authentimark',

      // 💗 BEAUTIFUL PINK THEME
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF0F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 230, 157, 182),
          primary: const Color.fromARGB(255, 220, 146, 170),
          secondary: const Color.fromARGB(255, 239, 169, 192),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 240, 172, 195),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 229, 171, 190),
            foregroundColor: Colors.white,
            elevation: 5,
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // 🔹 START SCREEN
      initialRoute: '/login',

      // 🔹 ROUTES
      routes: {
        '/login': (context) => const LoginScreen(),
        '/admin': (context) => const AdminDashboard(),
        '/history': (context) => const HistoryScreen(),

        // ✅ IMPORTANT: Student Home
        '/home': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;

          return HomeScreen(name: args['name']);
        },
      },
    );
  }
}
