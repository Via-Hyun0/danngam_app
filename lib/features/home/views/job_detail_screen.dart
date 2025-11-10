import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 작업 상세 화면
/// HTML 디자인 기준으로 재구성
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
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 작업 헤더 섹션
                    _buildJobHeader(job),
                    const SizedBox(height: 20),

                    // 작업 기본 정보 카드
                    _buildBasicInfoCard(job),
                    const SizedBox(height: 20),

                    // 사용 장비 섹션
                    _buildEquipmentSection(job),
                    const SizedBox(height: 20),

                    // 농장 정보 섹션
                    _buildFarmInfoSection(job),
                    const SizedBox(height: 20),

                    // 작업 내용 섹션
                    _buildWorkContentSection(job),
                    const SizedBox(height: 80), // Bottom button 공간
                  ],
                ),
              ),
            ),
          ),

          // 하단 버튼 (파트너만 표시)
          if (isPartner) _buildBottomButton(context, jobId),
        ],
      ),
    );
  }

  /// 작업 헤더 섹션 (카테고리 + 제목 + 가격)
  Widget _buildJobHeader(job) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 카테고리 배지 + 작업 제목 (같은 줄)
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 카테고리 배지
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
            const SizedBox(width: 8),

            // 작업 제목
            Expanded(
              child: Text(
                job.title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // 가격 (큰 글씨)
        Text(
          job.price,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.black,
          ),
        ),

        // Divider
        const SizedBox(height: 16),
        Divider(
          color: AppTheme.grey300,
          thickness: 1,
          height: 1,
        ),
      ],
    );
  }

  /// 작업 기본 정보 카드
  Widget _buildBasicInfoCard(job) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '작업 기본 정보',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 정보 카드
        Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            border: Border.all(color: AppTheme.grey300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              _buildInfoRow(
                icon: Icons.calendar_today,
                label: '작업 기간',
                value: '2025.${job.date}',
              ),
              _buildInfoRow(
                icon: Icons.location_on,
                label: '작업 위치',
                value: job.location,
              ),
              _buildInfoRow(
                icon: Icons.home,
                label: '작업 규모',
                value: '${job.area}ha',
              ),
              _buildInfoRow(
                icon: Icons.access_time,
                label: '예상 소요',
                value: job.time,
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 정보 행 (아이콘 + 라벨 + 값)
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: isLast
              ? BorderSide.none
              : BorderSide(color: AppTheme.grey200, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 아이콘 + 라벨
          Row(
            children: [
              Icon(icon, size: 18, color: AppTheme.grey600),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                ),
              ),
            ],
          ),

          // 값
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.black,
            ),
          ),
        ],
      ),
    );
  }

  /// 사용 장비 섹션
  Widget _buildEquipmentSection(job) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '사용 장비',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 장비 태그
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            border: Border.all(color: AppTheme.grey400),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _getEquipmentIcon(job.equipment),
                size: 20,
                color: AppTheme.grey900,
              ),
              const SizedBox(width: 8),
              Text(
                job.equipment,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 농장 정보 섹션 (프로필 카드)
  Widget _buildFarmInfoSection(job) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '농장 정보',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 프로필 카드
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.white,
            border: Border.all(color: AppTheme.grey300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // 프로필 영역
              Row(
                children: [
                  // 아바타
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person,
                      size: 28,
                      color: AppTheme.grey600,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // 농장명 + 평점
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.farmName,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '평점 4.8 (후기 32건)',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // 거리 정보
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.only(top: 12),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppTheme.grey200, width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.navigation,
                      size: 16,
                      color: AppTheme.grey600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '현재 위치에서 약 ${job.distance}km',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 작업 내용 섹션
  Widget _buildWorkContentSection(job) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 섹션 제목
        Text(
          '작업 내용',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.grey900,
          ),
        ),
        const SizedBox(height: 12),

        // 작업 설명
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            job.description,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.grey800,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }

  /// 하단 버튼
  Widget _buildBottomButton(BuildContext context, String jobId) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.grey900.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              context.pushNamed('job-apply', pathParameters: {'jobId': jobId});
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
              '작업신청',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 장비명에 따른 Material Icons 반환
  IconData _getEquipmentIcon(String equipment) {
    switch (equipment) {
      case '트랙터':
        return Icons.local_shipping;
      case '콤바인':
        return Icons.agriculture;
      case '이앙기':
        return Icons.eco;
      case '파종기':
        return Icons.grass;
      case '드론':
        return Icons.flight;
      case '분무기':
        return Icons.opacity;
      case '제초기':
        return Icons.cleaning_services;
      case '전지가위':
        return Icons.content_cut;
      case '수확기':
        return Icons.shopping_basket;
      case '공구세트':
        return Icons.build;
      case '설치도구':
        return Icons.handyman;
      default:
        return Icons.build;
    }
  }
}
