import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';
import 'package:danngam_app/features/home/components/map_view_widget.dart';
import 'package:danngam_app/features/home/views/location_selection_bottom_sheet.dart';
import 'package:danngam_app/features/home/views/notification_bottom_sheet.dart';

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
  String _currentLocation = '전북특별자치도 전주시'; // 현재 선택된 위치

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
        title: InkWell(
          onTap: () async {
            final selectedLocation = await showModalBottomSheet<String>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: LocationSelectionBottomSheet(
                  initialLocation: _currentLocation,
                ),
              ),
            );

            if (selectedLocation != null && selectedLocation.isNotEmpty) {
              setState(() {
                _currentLocation = selectedLocation;
              });
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('위치가 $_currentLocation(으)로 변경되었습니다'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            }
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _currentLocation,
                style: const TextStyle(
                  color: AppTheme.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_drop_down, color: AppTheme.grey700),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: AppTheme.grey700),
            onPressed: () {
              context.pushNamed('search');
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.notifications_outlined, color: AppTheme.grey700),
                onPressed: () async {
                  await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => DraggableScrollableSheet(
                      initialChildSize: 0.7,
                      minChildSize: 0.5,
                      maxChildSize: 0.9,
                      builder: (context, scrollController) =>
                          const NotificationBottomSheet(),
                    ),
                  );
                },
              ),
              // 알림 배지 (개수 표시)
              if (DummyData.getUnreadNotificationCount() > 0)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.grey900,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Center(
                      child: Text(
                        '${DummyData.getUnreadNotificationCount()}',
                        style: const TextStyle(
                          color: AppTheme.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

          // 작업 리스트 또는 지도 뷰
          Expanded(
            child: _isListView
                ? ListView.builder(
                    itemCount: _filteredJobs.length,
                    itemBuilder: (context, index) {
                      final job = _filteredJobs[index];
                      return JobCardWidget(
                        job: job,
                        onTap: () {
                          // 작업 상세 화면으로 이동
                          context.pushNamed('job-detail',
                              pathParameters: {'jobId': job.id});
                        },
                      );
                    },
                  )
                : MapViewWidget(
                    jobs: _filteredJobs,
                    onJobTap: () {
                      // TODO: 지도에서 작업 클릭 시 상세 화면 이동 (jobId 필요)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('작업 상세 (추후 구현)')),
                      );
                    },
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
