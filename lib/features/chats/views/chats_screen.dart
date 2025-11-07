import 'package:flutter/material.dart';

/// 채팅 목록 화면
/// DEV_REQUIREMENTS.md 섹션 4 기준
class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅'),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 16),
          Icon(Icons.filter_list),
          SizedBox(width: 16),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat, size: 80),
            SizedBox(height: 16),
            Text(
              '채팅 목록',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('탭: 전체 / 농가 / 파트너'),
            Text('안 읽음 토글'),
            Text('신청 검토 카드'),
          ],
        ),
      ),
    );
  }
}