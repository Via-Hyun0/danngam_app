import 'package:flutter/material.dart';
import 'package:danngam_app/features/home/views/home_screen.dart';
import 'package:danngam_app/features/job_create/views/job_create_screen.dart';
import 'package:danngam_app/features/partners/views/partners_screen.dart';
import 'package:danngam_app/features/chats/views/chats_screen.dart';
import 'package:danngam_app/features/my/views/my_screen.dart';

/// RootTab (하단 네비게이션)
/// DEV_REQUIREMENTS.md 기준: 5개 탭 (홈, 등록, 채팅, 작업, MY)
class RootTab extends StatefulWidget {
  const RootTab({super.key});

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> {
  int _currentIndex = 0;

  // 5개 탭 페이지
  static const List<Widget> _pages = [
    HomeScreen(), // 작업 찾기
    JobCreateScreen(), // 작업 등록
    ChatsScreen(), // 채팅
    PartnersScreen(), // 작업
    MyScreen(), // MY
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle),
            label: '등록',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            activeIcon: Icon(Icons.chat),
            label: '채팅',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: '작업',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'MY',
          ),
        ],
      ),
    );
  }
}
