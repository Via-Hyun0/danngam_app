import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/router/app_router.dart';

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
    return MaterialApp.router(
      title: '단감',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      locale: const Locale('ko', 'KR'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ko', 'KR'),
      ],
    );
  }
}
