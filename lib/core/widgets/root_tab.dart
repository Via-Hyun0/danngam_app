import 'package:flutter/material.dart';
import 'package:danngam_app/features/home/views/home_screen.dart';
import 'package:danngam_app/features/reservations/views/reservations_screen.dart';

/// RootTab (하단 네비게이션)
/// 예약형 플랫폼: 4개 탭 (홈, 예약, 채팅, MY)
class RootTab extends StatefulWidget {
  const RootTab({super.key});

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> {
  int _currentIndex = 0;

  // 4개 탭 페이지
  static final List<Widget> _pages = [
    const HomeScreen(), // 서비스 리스트
    const ReservationsScreen(), // 예약 내역
    const Placeholder(), // TODO: ChatsScreen() - 채팅 (마이그레이션 필요)
    const Placeholder(), // TODO: MyScreen() - MY (마이그레이션 필요)
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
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
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: '예약',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            activeIcon: Icon(Icons.chat),
            label: '채팅',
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
