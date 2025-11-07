import 'package:flutter/material.dart';

/// 작업 탭 화면 (진행중 / 완료)
/// DEV_REQUIREMENTS.md 섹션 2 기준
class PartnersScreen extends StatelessWidget {
  const PartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment, size: 80),
            SizedBox(height: 16),
            Text(
              '작업 탭',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('탭: 진행중 / 완료'),
            Text('필터: 전체 / 농가 / 파트너'),
            Text('알림 배너 (오늘 작업)'),
          ],
        ),
      ),
    );
  }
}