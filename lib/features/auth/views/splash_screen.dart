import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 스플래시 화면
/// 앱 진입 시 2초 대기 후 로그인 화면으로 이동
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 2초 대기 후 로그인 화면으로 이동
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go('/login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '단감',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
