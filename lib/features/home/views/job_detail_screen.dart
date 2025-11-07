import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 작업 상세 화면
/// DEV_REQUIREMENTS.md 기준
class JobDetailScreen extends StatelessWidget {
  final String jobId;

  const JobDetailScreen({
    super.key,
    required this.jobId,
  });

  @override
  Widget build(BuildContext context) {
    // jobId로 작업 찾기
    final job = DummyData.dummyJobs.firstWhere(
      (j) => j.id == jobId,
      orElse: () => throw Exception('Job not found'),
    );

    // 현재 사용자 역할 확인
    final currentUser = DummyData.dummyCurrentUser;
    final isPartner = currentUser.role == 'partner';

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
          '작업 상세',
          style: TextStyle(
            color: AppTheme.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share, color: AppTheme.grey700),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('공유 기능 (추후 구현)')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 작업 헤더
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 카테고리 라벨
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppTheme.grey200,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            job.category,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.grey700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // 작업 제목
                        Text(
                          job.title,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // 농장명
                        Text(
                          job.farmName,
                          style: TextStyle(
                            fontSize: 15,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Divider(color: AppTheme.grey300, thickness: 8, height: 8),

                  // 작업 정보
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '작업 정보',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // 위치
                        _buildInfoRow(
                          icon: Icons.location_on,
                          label: '위치',
                          value: job.location,
                        ),
                        const SizedBox(height: 12),

                        // 날짜
                        _buildInfoRow(
                          icon: Icons.calendar_today,
                          label: '날짜',
                          value: job.date,
                        ),
                        const SizedBox(height: 12),

                        // 작업 시간
                        _buildInfoRow(
                          icon: Icons.access_time,
                          label: '작업 시간',
                          value: job.time,
                        ),
                        const SizedBox(height: 12),

                        // 거리
                        _buildInfoRow(
                          icon: Icons.directions,
                          label: '거리',
                          value: '${job.distance}km',
                        ),
                      ],
                    ),
                  ),

                  Divider(color: AppTheme.grey300, thickness: 8, height: 8),

                  // 금액 정보
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '금액',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '단가',
                              style: TextStyle(
                                fontSize: 15,
                                color: AppTheme.grey700,
                              ),
                            ),
                            Text(
                              job.price,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Divider(color: AppTheme.grey300, thickness: 8, height: 8),

                  // 작업 설명 (더미)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '작업 설명',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '작업 설명이 여기에 표시됩니다. (추후 Job 모델에 description 필드 추가 예정)',
                          style: TextStyle(
                            fontSize: 15,
                            color: AppTheme.grey700,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80), // Bottom button 공간
                ],
              ),
            ),
          ),

          // 하단 버튼 (파트너만 표시)
          if (isPartner)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.white,
                border: Border(
                  top: BorderSide(color: AppTheme.grey300, width: 1),
                ),
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      // 신청 페이지로 이동
                      context.pushNamed('job-apply',
                          pathParameters: {'jobId': jobId});
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.grey900,
                      foregroundColor: AppTheme.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      '신청하기',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppTheme.grey600),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: AppTheme.grey700,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.black,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
