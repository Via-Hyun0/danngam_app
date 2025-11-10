import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/partners/components/work_card_widget.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _filter = 'all';

  final List<Work> _dummyWorks = [
    const Work(
      id: 'w1',
      jobId: 'j1',
      role: 'partner',
      status: 'today',
      title: '벼 수확 작업',
      location: '전북 익산시 삼기면',
      dateRange: '2024.11.07 - 11.09',
      partnerName: '행복농장 김농부',
      hourlyRate: 35,
      totalHours: 0,
      progress: 0,
      logCount: 0,
      totalCost: 0,
    ),
    const Work(
      id: 'w2',
      jobId: 'j2',
      role: 'farm',
      status: 'in-progress',
      title: '과수원 방제 작업',
      location: '전북 정읍시 산외면',
      dateRange: '2024.11.05 - 11.08',
      partnerName: '김파트너',
      hourlyRate: 40,
      totalHours: 12.5,
      progress: 65,
      logCount: 3,
      totalCost: 500,
    ),
    const Work(
      id: 'w3',
      jobId: 'j3',
      role: 'partner',
      status: 'scheduled',
      title: '경운 정지 작업',
      location: '전북 전주시 덕진구',
      dateRange: '2024.11.11 - 11.12',
      partnerName: '풍년농장 이농부',
      hourlyRate: 45,
      totalHours: 0,
      progress: 0,
      logCount: 0,
      totalCost: 0,
    ),
    const Work(
      id: 'w4',
      jobId: 'j4',
      role: 'partner',
      status: 'in-progress',
      title: '감자 수확 작업',
      location: '전북 김제시 백산면',
      dateRange: '2024.11.06 - 11.09',
      partnerName: '청년농장 박농부',
      hourlyRate: 38,
      totalHours: 8.0,
      progress: 40,
      logCount: 2,
      totalCost: 304,
    ),
    const Work(
      id: 'w5',
      jobId: 'j5',
      role: 'farm',
      status: 'inspection',
      title: '논 써레질 작업',
      location: '전북 부안군 백산면',
      dateRange: '2024.11.03 - 11.05',
      partnerName: '최파트너',
      hourlyRate: 42,
      totalHours: 15.0,
      progress: 100,
      logCount: 3,
      totalCost: 630,
    ),
    // 완료된 작업들
    const Work(
      id: 'w6',
      jobId: 'j6',
      role: 'partner',
      status: 'completed',
      title: '밭 경운 작업',
      location: '전북 익산시 왕궁면',
      dateRange: '2024.10.28 - 10.30',
      partnerName: '한우농장 정농부',
      hourlyRate: 40,
      totalHours: 18.5,
      progress: 100,
      logCount: 4,
      totalCost: 740,
    ),
    const Work(
      id: 'w7',
      jobId: 'j7',
      role: 'farm',
      status: 'completed',
      title: '콩 수확 작업',
      location: '전북 정읍시 감곡면',
      dateRange: '2024.10.20 - 10.23',
      partnerName: '이파트너',
      hourlyRate: 38,
      totalHours: 24.0,
      progress: 100,
      logCount: 5,
      totalCost: 912,
    ),
    const Work(
      id: 'w8',
      jobId: 'j8',
      role: 'partner',
      status: 'completed',
      title: '과수원 제초 작업',
      location: '전북 완주군 봉동읍',
      dateRange: '2024.10.15 - 10.17',
      partnerName: '청년과수원 박농부',
      hourlyRate: 35,
      totalHours: 16.0,
      progress: 100,
      logCount: 3,
      totalCost: 560,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Work> get _inProgressWorks {
    return _dummyWorks
        .where((w) => ['today', 'scheduled', 'in-progress', 'inspection'].contains(w.status))
        .where(_applyFilter)
        .toList();
  }

  List<Work> get _completedWorks {
    return _dummyWorks.where((w) => w.status == 'completed').where(_applyFilter).toList();
  }

  bool _applyFilter(Work work) {
    if (_filter == 'all') return true;
    if (_filter == 'farm') return work.role == 'farm';
    if (_filter == 'partner') return work.role == 'partner';
    return true;
  }

  bool _hasTodayWork() {
    return _dummyWorks.any((w) => w.status == 'today');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '진행중'),
            Tab(text: '완료'),
          ],
        ),
      ),
      body: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('전체'),
                    selected: _filter == 'all',
                    onSelected: (selected) {
                      setState(() => _filter = 'all');
                    },
                    selectedColor: AppTheme.grey900,
                    backgroundColor: AppTheme.white,
                    labelStyle: TextStyle(
                      color: _filter == 'all' ? AppTheme.white : AppTheme.grey700,
                      fontWeight: _filter == 'all' ? FontWeight.w600 : FontWeight.w400,
                    ),
                    side: BorderSide(color: _filter == 'all' ? AppTheme.grey900 : AppTheme.grey300),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('농가'),
                    selected: _filter == 'farm',
                    onSelected: (selected) {
                      setState(() => _filter = 'farm');
                    },
                    selectedColor: AppTheme.grey900,
                    backgroundColor: AppTheme.white,
                    labelStyle: TextStyle(
                      color: _filter == 'farm' ? AppTheme.white : AppTheme.grey700,
                      fontWeight: _filter == 'farm' ? FontWeight.w600 : FontWeight.w400,
                    ),
                    side: BorderSide(color: _filter == 'farm' ? AppTheme.grey900 : AppTheme.grey300),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('파트너'),
                    selected: _filter == 'partner',
                    onSelected: (selected) {
                      setState(() => _filter = 'partner');
                    },
                    selectedColor: AppTheme.grey900,
                    backgroundColor: AppTheme.white,
                    labelStyle: TextStyle(
                      color: _filter == 'partner' ? AppTheme.white : AppTheme.grey700,
                      fontWeight: _filter == 'partner' ? FontWeight.w600 : FontWeight.w400,
                    ),
                    side: BorderSide(
                      color: _filter == 'partner' ? AppTheme.grey900 : AppTheme.grey300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_hasTodayWork())
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.grey100, AppTheme.grey200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.notifications, color: AppTheme.grey700),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '오늘의 작업',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.grey900,
                          ),
                        ),
                        Text(
                          '오늘 총 ${_dummyWorks.where((w) => w.status == 'today').length}건의 작업이 예정되어 있습니다',
                          style: const TextStyle(fontSize: 12, color: AppTheme.grey700),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppTheme.grey600),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: TabBarView(
              key: ValueKey(_filter),
              controller: _tabController,
              children: [_buildWorkList(_inProgressWorks), _buildWorkList(_completedWorks)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkList(List<Work> works) {
    if (works.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment, size: 64, color: AppTheme.grey400),
            const SizedBox(height: 16),
            Text('작업이 없습니다', style: TextStyle(fontSize: 16, color: AppTheme.grey600)),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: works.length,
      itemBuilder: (context, index) {
        return WorkCard(work: works[index]);
      },
    );
  }
}
