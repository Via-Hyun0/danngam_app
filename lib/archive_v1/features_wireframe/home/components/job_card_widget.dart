import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 작업 카드 (리스트 뷰용)
/// DEV_REQUIREMENTS.md 섹션 1.2 기준
class JobCardWidget extends StatelessWidget {
  final Job job;
  final VoidCallback? onTap;

  const JobCardWidget({
    super.key,
    required this.job,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상단: 카테고리 라벨 + 단가
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 카테고리 라벨
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      job.category,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // 단가
                  Text(
                    job.price,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 작업 제목
              Text(
                job.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
              ),

              const SizedBox(height: 4),

              // 농장명
              Text(
                job.farmName,
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey600,
                ),
              ),

              const SizedBox(height: 12),

              // 메타 정보 첫째줄 (위치 + 날짜)
              Row(
                children: [
                  // 위치
                  Icon(Icons.location_on, size: 16, color: AppTheme.grey600),
                  const SizedBox(width: 4),
                  Text(
                    job.location,
                    style: TextStyle(fontSize: 13, color: AppTheme.grey700),
                  ),
                  const SizedBox(width: 12),

                  // 날짜 (년도 포함)
                  Icon(Icons.calendar_today, size: 16, color: AppTheme.grey600),
                  const SizedBox(width: 4),
                  Text(
                    '2025.${job.date}',
                    style: TextStyle(fontSize: 13, color: AppTheme.grey700),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // 메타 정보 둘째줄 (시간 + 면적)
              Row(
                children: [
                  // 시간
                  Icon(Icons.access_time, size: 16, color: AppTheme.grey600),
                  const SizedBox(width: 4),
                  Text(
                    job.time,
                    style: TextStyle(fontSize: 13, color: AppTheme.grey700),
                  ),
                  const SizedBox(width: 12),

                  // 면적
                  Text(
                    '(${job.area}ha)',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 구분선
              Divider(color: AppTheme.grey300, height: 1),

              const SizedBox(height: 12),

              // 거리 배지
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.grey100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.grey400),
                    ),
                    child: Text(
                      '${job.distance}km',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
