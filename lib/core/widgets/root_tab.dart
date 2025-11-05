import 'package:flutter/material.dart';
import 'package:danngam_app/features/home/views/home_screen.dart';
import 'package:danngam_app/features/my_jobs/views/my_jobs_screen.dart';
import 'package:danngam_app/features/partners/views/partners_screen.dart';
import 'package:danngam_app/features/chats/views/chats_screen.dart';
import 'package:danngam_app/features/my/views/my_screen.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:go_router/go_router.dart';

class RootTab extends StatefulWidget {
  const RootTab({super.key});

  @override
  State<RootTab> createState() => _RootTabState();
}

class _RootTabState extends State<RootTab> {
  int _currentIndex = 0;

  // 파트너스 활동 여부 확인
  bool get _hasEquipment => DummyData.currentUser.hasEquipment;

  // 탭 페이지 생성 (조건부)
  List<Widget> get _pages {
    final pages = [
      const MyJobsScreen(),
      const HomeScreen(),
      if (_hasEquipment) const PartnersScreen(),
      const ChatsScreen(),
      const MyScreen(),
    ];
    return pages;
  }

  @override
  Widget build(BuildContext context) {
    // BottomNavigationBar items 생성 (조건부)
    final items = [
      const BottomNavigationBarItem(
        icon: Icon(Icons.home_outlined),
        activeIcon: Icon(Icons.home),
        label: '홈',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.assignment_outlined),
        activeIcon: Icon(Icons.assignment),
        label: '작업',
      ),
      if (_hasEquipment)
        const BottomNavigationBarItem(
          icon: Icon(Icons.agriculture_outlined),
          activeIcon: Icon(Icons.agriculture),
          label: '파트너스',
        ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.chat_outlined),
        activeIcon: Icon(Icons.chat),
        label: '채팅',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.person_outline),
        activeIcon: Icon(Icons.person),
        label: '내 단감',
      ),
    ];

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: items,
      ),
      floatingActionButton: (_currentIndex == 0 || _currentIndex == 1)
          ? FloatingActionButton(
              onPressed: () {
                context.push('/job-create');
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
