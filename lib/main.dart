import 'package:flutter/material.dart';

import 'features/splash/intro_screen.dart';
import 'features/splash/launch_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/signup_screen.dart';
import 'features/auth/complete_profile_screen.dart';
import 'features/home/home_screen.dart';

void main() {
  runApp(const ChemARApp());
}

class ChemARApp extends StatelessWidget {
  const ChemARApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChemAR',

      // 🌟 Global Theme Upgrade
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF6F2FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black,
        ),
      ),

      // 🚀 Start Screen
      home: const IntroScreen(),

      // 📦 Routes (Clean Navigation Map)
      routes: {
        '/launch': (_) => const LaunchScreen(),
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignupScreen(),
        '/completeProfile': (_) => const CompleteProfileScreen(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}