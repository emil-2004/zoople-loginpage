import 'package:flutter/material.dart';
import 'screens/login_portal_screen.dart';

void main() {
  runApp(const KarunyaPortalApp());
}

/// Root application widget for the Karunya University Login Portal.
class KarunyaPortalApp extends StatelessWidget {
  const KarunyaPortalApp({super.key});

  static const Color primaryNavy = Color(0xFF0E2A47);
  static const Color secondaryBlue = Color(0xFF1B4B7A);
  static const Color accentGold = Color(0xFFD49B27);
  static const Color surfaceBg = Color(0xFFF3F6FA);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryNavy,
      primary: primaryNavy,
      secondary: accentGold,
      surface: Colors.white,
    );

    return MaterialApp(
      title: 'Karunya University Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: surfaceBg,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8FAFC),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD9E2EC)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD9E2EC)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: primaryNavy, width: 1.8),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFC62828)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.8),
          ),
        ),
      ),
      home: const LoginPortalScreen(),
    );
  }
}
