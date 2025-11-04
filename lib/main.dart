import 'package:flutter/material.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/widgets/main_scaffold.dart';

void main() {
  runApp(const DanngamApp());
}

class DanngamApp extends StatelessWidget {
  const DanngamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '단감',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainScaffold(),
    );
  }
}
