import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const CarbonApp());
}

class CarbonApp extends StatefulWidget {
  const CarbonApp({super.key});

  @override
  State<CarbonApp> createState() => _CarbonAppState();
}

class _CarbonAppState extends State<CarbonApp> {
  // Always start in Dark Mode
  bool isDarkMode = true;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: ThemeMode.dark,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      home: SplashScreen(
        isDarkMode: true,
        toggleTheme: toggleTheme,
      ),
    );
  }
}