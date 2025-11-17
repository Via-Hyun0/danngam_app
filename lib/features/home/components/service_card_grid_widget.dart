import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/service.dart';

/// ServiceCardGridWidget (그리드 서비스 카드)
/// 2열 그리드용 카드
class ServiceCardGridWidget extends ConsumerWidget {
  final Service service;

  const ServiceCardGridWidget({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        context.push('/service/${service.id}');
      },
      child: MediaQuery(
        // 텍스트 스케일 팩터를 1.0으로 제한 (시스템 폰트 크기 설정 무시)
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.grey300),
          ),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 이미지 영역 (Placeholder) - 남은 공간을 차지
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.grey200,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Center(
                  child: Icon(
                    service.type == ServiceType.dry
                        ? Icons.wb_sunny_outlined
                        : Icons.agriculture_outlined,
                    size: 48,
                    color: AppTheme.grey500,
                  ),
                ),
              ),
            ),

            // 정보 영역 - 고정 크기
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 타입 배지
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      service.type.displayName,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),

                  // 제목
                  Text(
                    service.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // 평점 + 거리
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        size: 12,
                        color: AppTheme.grey900,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        service.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '·',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.grey500,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${service.distance.toStringAsFixed(1)}km',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.grey600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // 가격
                  Text(
                    '${service.price}만원',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
