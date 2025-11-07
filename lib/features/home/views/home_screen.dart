import 'package:flutter/material.dart';

/// 홈 화면 (작업 찾기)
/// DEV_REQUIREMENTS.md 섹션 1 기준
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('홈 (작업 찾기)'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home, size: 80),
            SizedBox(height: 16),
            Text(
              '홈 화면 (작업 찾기)',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('리스트 뷰 / 지도 뷰'),
            Text('카테고리 탭, 정렬 드롭다운'),
          ],
        ),
      ),
    );
  }
}
