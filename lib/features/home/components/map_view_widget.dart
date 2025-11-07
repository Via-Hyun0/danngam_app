import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/home/components/compact_job_card_widget.dart';

/// 지도 뷰 위젯 (더미 지도 + 드래그 가능한 패널)
/// DEV_REQUIREMENTS.md 섹션 1.2 기준
/// - 더미 지도 (회색 배경 + Material Icons 마커)
/// - DraggableScrollableSheet
/// - 핸들 바, 헤더
/// - 작업 카드 리스트 (간소화)
class MapViewWidget extends StatelessWidget {
  final List<Job> jobs;
  final VoidCallback? onJobTap;

  const MapViewWidget({
    super.key,
    required this.jobs,
    this.onJobTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 더미 지도
        _buildDummyMap(),

        // 드래그 가능한 패널
        _buildDraggablePanel(context),
      ],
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

          // 마커들 (더미)
          ...List.generate(8, (index) {
            // 마커 위치 계산 (간단한 분산 배치)
            final double left = 40.0 + (index % 3) * 100.0;
            final double top = 80.0 + (index ~/ 3) * 80.0;

            return Positioned(
              left: left,
              top: top,
              child: Icon(
                Icons.location_pin,
                size: 32,
                color: AppTheme.grey700,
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
      maxChildSize: 0.7, // 최대 높이 (화면의 70%)
      builder: (context, scrollController) {
        return Container(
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
          child: Column(
            children: [
              // 핸들 바
              _buildHandleBar(),

              // 헤더
              _buildHeader(),

              // 작업 카드 리스트
              Expanded(
                child: _buildJobList(scrollController),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 핸들 바
  Widget _buildHandleBar() {
    return Container(
      margin: const EdgeInsets.only(top: 12, bottom: 8),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: AppTheme.grey400,
        borderRadius: BorderRadius.circular(2),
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
            '작업 ${jobs.length}개',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          Icon(Icons.filter_list, size: 20, color: AppTheme.grey700),
        ],
      ),
    );
  }

  /// 작업 카드 리스트 (가로 스크롤)
  Widget _buildJobList(ScrollController scrollController) {
    if (jobs.isEmpty) {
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
              '작업이 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.grey600,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      scrollDirection: Axis.horizontal,
      itemCount: jobs.length,
      itemBuilder: (context, index) {
        final job = jobs[index];
        return CompactJobCardWidget(
          job: job,
          onTap: () {
            if (onJobTap != null) {
              onJobTap!();
            }
          },
        );
      },
    );
  }
}
