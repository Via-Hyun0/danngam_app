import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/splash/views/splash_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: DanngamApp(),
    ),
  );
}

class DanngamApp extends StatelessWidget {
  const DanngamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '단감',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
