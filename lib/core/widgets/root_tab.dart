import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/home/views/home_screen.dart';
import 'package:danngam_app/features/partners/views/partners_screen.dart';
import 'package:danngam_app/features/chats/views/chats_screen.dart';
import 'package:danngam_app/features/my/views/my_screen.dart';

/// RootTab (하단 네비게이션)
/// DEV_REQUIREMENTS.md 기준: 5개 탭 (홈, 등록, 채팅, 작업, MY)
/// 등록 탭은 새 화면으로 push되도록 변경
class RootTab extends StatefulWidget {
  const RootTab({super.key});

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> {
  int _currentIndex = 0;

  // 4개 탭 페이지 (등록 제외)
  static const List<Widget> _pages = [
    HomeScreen(), // 작업 찾기
    ChatsScreen(), // 채팅
    PartnersScreen(), // 작업
    MyScreen(), // MY
  ];

  void _onTabTapped(int index) {
    // "등록" 버튼 (index 1)을 누르면 새 화면으로 이동
    if (index == 1) {
      final user = DummyData.dummyCurrentUser;
      if (user.role == 'farm') {
        // 농가: 작업 등록
        context.pushNamed('job-create');
      } else {
        // 파트너: 장비 등록
        context.pushNamed('equipment-registration');
      }
      return;
    }

    // 등록 이후 탭들은 index 조정 필요
    // index 0: 홈 → _pages[0]
    // index 1: 등록 → route push (위에서 처리)
    // index 2: 채팅 → _pages[1]
    // index 3: 작업 → _pages[2]
    // index 4: MY → _pages[3]
    final pageIndex = index > 1 ? index - 1 : index;

    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 현재 표시할 페이지 인덱스 계산
    final displayIndex = _currentIndex > 1 ? _currentIndex - 1 : _currentIndex;

    return Scaffold(
      body: _pages[displayIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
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
