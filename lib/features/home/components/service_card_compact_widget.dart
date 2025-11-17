import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/shared/models/service.dart';

/// ServiceCardCompactWidget (컴팩트 서비스 카드)
/// 가로 스크롤용 작은 카드
class ServiceCardCompactWidget extends ConsumerWidget {
  final Service service;

  const ServiceCardCompactWidget({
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
        width: 160,
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.grey300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 이미지 영역 (Placeholder)
            Container(
              height: 100,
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
                  size: 40,
                  color: AppTheme.grey500,
                ),
              ),
            ),

            // 정보 영역
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 제목
                    Text(
                      service.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // 거리
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 12,
                          color: AppTheme.grey600,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${service.distance.toStringAsFixed(1)}km',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // 가격
                    Text(
                      '${service.price}만원',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
