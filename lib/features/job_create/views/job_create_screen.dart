import 'package:flutter/material.dart';

/// 작업 등록 화면 (7단계)
/// DEV_REQUIREMENTS.md 섹션 3 기준
class JobCreateScreen extends StatelessWidget {
  const JobCreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업 등록'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle, size: 80),
            SizedBox(height: 16),
            Text(
              '작업 등록 (7단계)',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Step 1: 작업 종류'),
            Text('Step 2: 위치'),
            Text('Step 3: 장비'),
            Text('Step 4: 일정'),
            Text('Step 5: 규모 및 단가'),
            Text('Step 6: 추가 정보'),
            Text('Step 7: 요약'),
          ],
        ),
      ),
    );
  }
}