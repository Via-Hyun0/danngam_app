import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/service.dart';

/// ServiceCardWidget (서비스 카드 컴포넌트)
/// 홈 화면에서 사용되는 서비스 카드
class ServiceCardWidget extends ConsumerWidget {
  final Service service;

  const ServiceCardWidget({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        context.push('/service/${service.id}');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.grey300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더: 타입 배지 + 거리
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.grey200,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    service.type.displayName,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.location_on,
                  size: 14,
                  color: AppTheme.grey600,
                ),
                const SizedBox(width: 4),
                Text(
                  '${service.distance.toStringAsFixed(1)}km',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 제목
            Text(
              service.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 4),

            // 사업자명 + 위치
            Row(
              children: [
                Text(
                  service.providerName,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey700,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '·',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey500,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  service.location,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // 설명
            Text(
              service.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.grey600,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),

            // 평점 + 완료 건수 + 가격
            Row(
              children: [
                Icon(
                  Icons.star,
                  size: 16,
                  color: AppTheme.grey900,
                ),
                const SizedBox(width: 4),
                Text(
                  service.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '(${service.completedCount})',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
                const Spacer(),
                Text(
                  '${service.price}만원',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  service.priceUnit,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),

            // 리뷰 스니펫 (있을 경우)
            if (service.reviewSnippets.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.grey100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0;
                        i < service.reviewSnippets.length && i < 2;
                        i++) ...[
                      if (i > 0) const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '"',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.grey500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              service.reviewSnippets[i],
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.grey700,
                                height: 1.3,
                              ),
                            ),
                          ),
                          Text(
                            '"',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.grey500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}