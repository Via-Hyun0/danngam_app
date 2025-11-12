import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// 간소화된 작업 카드 (지도 뷰용)
/// DEV_REQUIREMENTS.md 섹션 1.2 기준
/// 제목, 농장명, 단가만 간략히 표시
class CompactJobCardWidget extends StatelessWidget {
  final Job job;
  final VoidCallback? onTap;

  const CompactJobCardWidget({
    super.key,
    required this.job,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // 상단: 카테고리 라벨 + 단가
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 카테고리 라벨
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      job.category,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.grey700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // 단가
                  Text(
                    job.price,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // 작업 제목
              Text(
                job.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 8),

              // 메타 정보 (위치 + 날짜)
              Row(
                children: [
                  // 위치
                  Icon(Icons.location_on, size: 12, color: AppTheme.grey600),
                  const SizedBox(width: 2),
                  Flexible(
                    child: Text(
                      job.location,
                      style: TextStyle(fontSize: 11, color: AppTheme.grey600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),

                  // 날짜 (년도 포함)
                  Icon(Icons.calendar_today, size: 12, color: AppTheme.grey600),
                  const SizedBox(width: 2),
                  Text(
                    '2025.${job.date}',
                    style: TextStyle(fontSize: 11, color: AppTheme.grey600),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // 거리 배지 (좌측)
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.grey100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTheme.grey400),
                    ),
                    child: Text(
                      '${job.distance}km',
                      style: TextStyle(
                        fontSize: 10,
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
