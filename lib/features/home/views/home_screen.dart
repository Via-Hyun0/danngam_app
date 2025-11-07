import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';

/// 홈 화면 (작업 찾기)
/// DEV_REQUIREMENTS.md 섹션 1 기준
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = '전체';
  String _selectedSort = '최신순';
  bool _isListView = true; // true: 리스트 뷰, false: 지도 뷰

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: DummyData.categories.length,
      vsync: this,
    );

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _selectedCategory = DummyData.categories[_tabController.index];
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Job> get _filteredJobs {
    final jobs = DummyData.getJobsByCategory(_selectedCategory);
    return DummyData.getSortedJobs(jobs, _selectedSort);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        title: Row(
          children: [
            Text(
              '전북 전주시',
              style: TextStyle(
                color: AppTheme.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, color: AppTheme.grey700),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: AppTheme.grey700),
            onPressed: () {
              // TODO: 검색 기능
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('검색 기능 (추후 구현)')),
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_outlined, color: AppTheme.grey700),
                onPressed: () {
                  // TODO: 알림 기능
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('알림 기능 (추후 구현)')),
                  );
                },
              ),
              // 알림 배지 (더미)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppTheme.grey900,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            color: AppTheme.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: AppTheme.black,
              unselectedLabelColor: AppTheme.grey600,
              indicatorColor: AppTheme.grey900,
              labelStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.normal,
              ),
              tabs: DummyData.categories
                  .map((category) => Tab(text: category))
                  .toList(),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // 뷰 전환 + 정렬 바
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.white,
              border: Border(
                bottom: BorderSide(color: AppTheme.grey300, width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 뷰 전환 토글
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.grey200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      _buildViewToggleButton(
                        icon: Icons.list,
                        label: '리스트',
                        isSelected: _isListView,
                        onTap: () {
                          setState(() {
                            _isListView = true;
                          });
                        },
                      ),
                      _buildViewToggleButton(
                        icon: Icons.map,
                        label: '지도',
                        isSelected: !_isListView,
                        onTap: () {
                          setState(() {
                            _isListView = false;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('지도 뷰 (추후 구현)')),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // 정렬 드롭다운
                PopupMenuButton<String>(
                  initialValue: _selectedSort,
                  onSelected: (value) {
                    setState(() {
                      _selectedSort = value;
                    });
                  },
                  itemBuilder: (context) {
                    return DummyData.sortOptions.map((option) {
                      return PopupMenuItem<String>(
                        value: option,
                        child: Text(option),
                      );
                    }).toList();
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.grey400),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Text(
                          _selectedSort,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.grey900,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.arrow_drop_down,
                            size: 20, color: AppTheme.grey700),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 작업 리스트
          Expanded(
            child: _isListView
                ? ListView.builder(
                    itemCount: _filteredJobs.length,
                    itemBuilder: (context, index) {
                      final job = _filteredJobs[index];
                      return JobCardWidget(
                        job: job,
                        onTap: () {
                          // TODO: 작업 상세 화면 이동
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${job.title} 상세 (추후 구현)')),
                          );
                        },
                      );
                    },
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.map, size: 80, color: AppTheme.grey400),
                        const SizedBox(height: 16),
                        Text(
                          '지도 뷰',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppTheme.grey600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Phase 4에서 구현 예정',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.grey500,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewToggleButton({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? AppTheme.grey900 : AppTheme.grey600,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: isSelected ? AppTheme.grey900 : AppTheme.grey600,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
