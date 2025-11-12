import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/home/components/compact_job_card_widget.dart';
import 'package:danngam_app/features/home/components/map_popup_widget.dart';
import 'package:go_router/go_router.dart';

/// 지도 뷰 위젯 (더미 지도 + 드래그 가능한 패널)
/// DEV_REQUIREMENTS.md 섹션 1.2 기준
/// - 더미 지도 (회색 배경 + Material Icons 마커)
/// - DraggableScrollableSheet
/// - 핸들 바, 헤더
/// - 작업 카드 리스트 (간소화)
/// - 마커 클릭 시 팝업 표시
class MapViewWidget extends StatefulWidget {
  final List<Job> jobs;
  final VoidCallback? onJobTap;

  const MapViewWidget({
    super.key,
    required this.jobs,
    this.onJobTap,
  });

  @override
  State<MapViewWidget> createState() => _MapViewWidgetState();
}

class _MapViewWidgetState extends State<MapViewWidget>
    with SingleTickerProviderStateMixin {
  String? _selectedJobId;
  late AnimationController _rotationController;

  /// 50km 이내 작업만 필터링
  List<Job> get nearbyJobs {
    return widget.jobs.where((job) => job.distance <= 50).toList();
  }

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 더미 지도
        _buildDummyMap(),

        // 위치 새로고침 버튼
        _buildLocationRefreshButton(context),

        // 드래그 가능한 패널
        _buildDraggablePanel(context),

        // 팝업 (선택된 마커가 있을 때만)
        if (_selectedJobId != null) _buildPopup(),
      ],
    );
  }

  /// 위치 새로고침 버튼
  Widget _buildLocationRefreshButton(BuildContext context) {
    return Positioned(
      right: 16,
      top: 16,
      child: RotationTransition(
        turns: _rotationController,
        child: FloatingActionButton(
          onPressed: () => _onLocationRefresh(context),
          backgroundColor: AppTheme.white,
          elevation: 4,
          shape: const CircleBorder(),
          child: Icon(
            Icons.my_location,
            color: AppTheme.grey900,
            size: 24,
          ),
        ),
      ),
    );
  }

  /// 위치 새로고침 버튼 클릭 핸들러
  void _onLocationRefresh(BuildContext context) {
    // 회전 애니메이션 실행
    _rotationController.forward(from: 0.0);

    // SnackBar 피드백
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('위치를 업데이트했습니다'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.grey900,
      ),
    );
  }

  /// 팝업 빌더
  Widget _buildPopup() {
    // 선택된 Job 찾기 (nearbyJobs에서)
    final selectedJob = nearbyJobs.firstWhere(
      (job) => job.id == _selectedJobId,
      orElse: () => nearbyJobs.first,
    );

    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: MapPopupWidget(
        job: selectedJob,
        onClose: () {
          setState(() {
            _selectedJobId = null;
          });
        },
        onDetail: () {
          context.push('/job/${selectedJob.id}');
        },
      ),
    );
  }

  /// 더미 지도 (회색 배경 + Material Icons 마커)
  Widget _buildDummyMap() {
    return Container(
      color: AppTheme.grey300,
      child: Stack(
        children: [
          // 중앙 텍스트
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_outlined, size: 80, color: AppTheme.grey500),
                const SizedBox(height: 16),
                Text(
                  '지도 영역 (더미)',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.grey600,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '실제 지도는 향후 구현 예정',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.grey500,
                  ),
                ),
              ],
            ),
          ),

          // 마커들 (더미) - nearbyJobs와 매핑
          ...List.generate(8, (index) {
            // 8개 마커 → 처음 8개 nearbyJobs 매핑
            if (index >= nearbyJobs.length) {
              return const SizedBox.shrink();
            }

            final job = nearbyJobs[index];
            final bool isSelected = _selectedJobId == job.id;

            // 마커 위치 계산 (간단한 분산 배치)
            final double left = 40.0 + (index % 3) * 100.0;
            final double top = 80.0 + (index ~/ 3) * 80.0;

            return Positioned(
              left: left,
              top: top,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    // 같은 마커 재클릭 시 팝업 닫기
                    if (_selectedJobId == job.id) {
                      _selectedJobId = null;
                    } else {
                      _selectedJobId = job.id;
                    }
                  });
                },
                child: Icon(
                  Icons.location_pin,
                  size: isSelected ? 40 : 32,
                  color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  /// 드래그 가능한 패널
  Widget _buildDraggablePanel(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.3, // 초기 높이 (화면의 30%)
      minChildSize: 0.2, // 최소 높이 (화면의 20%)
      maxChildSize: 0.85, // 최대 높이 (화면의 85% - 내위치 버튼 아래까지)
      snap: true, // 스냅 동작 활성화
      builder: (context, scrollController) {
        return Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.grey900.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: CustomScrollView(
            controller: scrollController,
            slivers: [
              // 핸들 바 (고정)
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverHeaderDelegate(
                  minHeight: 24,
                  maxHeight: 24,
                  child: Container(
                    color: AppTheme.white,
                    child: _buildHandleBar(),
                  ),
                ),
              ),

              // 헤더 (고정)
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverHeaderDelegate(
                  minHeight: 48,
                  maxHeight: 48,
                  child: Container(
                    color: AppTheme.white,
                    child: _buildHeader(),
                  ),
                ),
              ),

              // 작업 카드 리스트 (스크롤)
              SliverList(
                delegate: SliverChildListDelegate(_buildJobList()),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 핸들 바
  Widget _buildHandleBar() {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 12, bottom: 8),
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppTheme.grey400,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  /// 헤더 (작업 개수)
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '내 주변 작업',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          Text(
            '${nearbyJobs.length}건',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
        ],
      ),
    );
  }

  /// 작업 카드 리스트 (세로 배치)
  List<Widget> _buildJobList() {
    if (nearbyJobs.isEmpty) {
      return [
        SizedBox(
          height: 200,
          child: Center(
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
                  '50km 이내에 작업이 없습니다',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }

    return nearbyJobs.map((job) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: CompactJobCardWidget(
          job: job,
          onTap: () {
            if (widget.onJobTap != null) {
              widget.onJobTap!();
            }
          },
        ),
      );
    }).toList();
  }
}

/// SliverPersistentHeader용 Delegate
class _SliverHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _SliverHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverHeaderDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
