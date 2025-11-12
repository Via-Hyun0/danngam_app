import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/features/partners/components/work_card_widget.dart';

/// 작업 이력 화면
/// - 탭: 요청한 작업 (농가) / 제공한 작업 (파트너)
/// - 필터: 전체 / 진행중 / 완료
class WorkHistoryScreen extends StatefulWidget {
  const WorkHistoryScreen({super.key});

  @override
  State<WorkHistoryScreen> createState() => _WorkHistoryScreenState();
}

class _WorkHistoryScreenState extends State<WorkHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = '전체';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '작업 이력',
          style: TextStyle(
            color: AppTheme.grey900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.grey900,
          unselectedLabelColor: AppTheme.grey600,
          indicatorColor: AppTheme.grey900,
          indicatorWeight: 2,
          labelStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          tabs: const [
            Tab(text: '요청한 작업'),
            Tab(text: '제공한 작업'),
          ],
        ),
      ),
      body: Column(
        children: [
          // 필터 바
          _buildFilterBar(),

          // 탭뷰
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildWorkList(role: 'farm'),
                _buildWorkList(role: 'partner'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 필터 바
  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          _buildFilterChip('전체'),
          const SizedBox(width: 8),
          _buildFilterChip('진행중'),
          const SizedBox(width: 8),
          _buildFilterChip('완료'),
        ],
      ),
    );
  }

  /// 필터 칩
  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.grey900 : AppTheme.grey200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? AppTheme.white : AppTheme.grey700,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  /// 작업 리스트
  Widget _buildWorkList({required String role}) {
    // 더미 데이터 필터링
    List<Work> works = DummyData.dummyWorks
        .where((work) => work.role == role)
        .toList();

    // 상태 필터링
    if (_selectedFilter == '진행중') {
      works = works.where((w) =>
          w.status == 'today' ||
          w.status == 'scheduled' ||
          w.status == 'in-progress' ||
          w.status == 'inspection').toList();
    } else if (_selectedFilter == '완료') {
      works = works.where((w) => w.status == 'completed').toList();
    }

    if (works.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: works.length,
      itemBuilder: (context, index) {
        return WorkCard(work: works[index]);
      },
    );
  }

  /// 빈 상태
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.work_outline,
            size: 64,
            color: AppTheme.grey400,
          ),
          const SizedBox(height: 16),
          Text(
            '작업 이력이 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }
}
