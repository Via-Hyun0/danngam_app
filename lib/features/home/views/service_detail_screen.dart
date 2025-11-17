import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/providers/dummy_data_provider.dart';
import 'package:danngam_app/shared/models/service.dart';
import 'package:danngam_app/shared/models/timeslot.dart';
import 'package:danngam_app/features/reservations/views/timeslot_selection_bottom_sheet.dart';
import 'package:intl/intl.dart';

/// ServiceDetailScreen (서비스 상세 화면)
/// 서비스 정보, 제공자 정보, 타임슬롯, 리뷰 표시
class ServiceDetailScreen extends ConsumerWidget {
  final String serviceId;

  const ServiceDetailScreen({
    super.key,
    required this.serviceId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(serviceByIdProvider(serviceId));
    final timeslots = ref.watch(timeslotsByServiceProvider(serviceId));

    if (service == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('서비스 상세'),
          backgroundColor: AppTheme.white,
          foregroundColor: AppTheme.black,
        ),
        body: const Center(
          child: Text('서비스를 찾을 수 없습니다.'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        title: const Text('서비스 상세'),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppTheme.grey300,
            height: 1,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 서비스 이미지 (Placeholder)
                _buildImageSection(service),

                // 기본 정보 섹션
                _buildBasicInfoSection(service),

                const SizedBox(height: 8),

                // 제공자 정보
                _buildProviderSection(context, service),

                const SizedBox(height: 8),

                // 장비 정보 (Ground만)
                if (service.type == ServiceType.ground &&
                    service.equipment.isNotEmpty)
                  _buildEquipmentSection(service),

                const SizedBox(height: 8),

                // 타임슬롯 미리보기
                _buildTimeslotPreviewSection(timeslots),

                const SizedBox(height: 8),

                // 리뷰 섹션
                _buildReviewSection(service),

                const SizedBox(height: 100), // Bottom button padding
              ],
            ),
          ),

          // 예약하기 버튼 (하단 고정)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomButton(context, service),
          ),
        ],
      ),
    );
  }

  /// 이미지 섹션
  Widget _buildImageSection(Service service) {
    return Container(
      height: 250,
      color: AppTheme.grey200,
      child: Center(
        child: Icon(
          service.type == ServiceType.dry
              ? Icons.wb_sunny_outlined
              : Icons.agriculture_outlined,
          size: 80,
          color: AppTheme.grey500,
        ),
      ),
    );
  }

  /// 기본 정보 섹션
  Widget _buildBasicInfoSection(Service service) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 타입 배지
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
          const SizedBox(height: 12),

          // 제목
          Text(
            service.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 16),

          // 위치 + 거리
          Row(
            children: [
              const Icon(Icons.location_on, size: 16, color: AppTheme.grey600),
              const SizedBox(width: 4),
              Text(
                service.location,
                style: const TextStyle(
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
                '${service.distance.toStringAsFixed(1)}km',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 설명
          Text(
            service.description,
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.grey700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          // 가격
          Row(
            children: [
              Text(
                '${service.price}만원',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                service.priceUnit,
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 제공자 정보 섹션
  Widget _buildProviderSection(BuildContext context, Service service) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '제공자 정보',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              // 아바타
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.grey300,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.person,
                  size: 24,
                  color: AppTheme.grey600,
                ),
              ),
              const SizedBox(width: 12),

              // 이름 + 평점
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.providerName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 14,
                          color: AppTheme.grey900,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          service.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.grey900,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '완료 ${service.completedCount}건',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.grey600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 프로필 보기 버튼
              GestureDetector(
                onTap: () {
                  // TODO: Navigate to provider profile
                  context.push('/user/${service.providerId}');
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.grey400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '프로필',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.grey700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 장비 정보 섹션 (Ground 서비스만)
  Widget _buildEquipmentSection(Service service) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '장비 정보',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),

          ...service.equipment.map((equipment) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.grey300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        equipment.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.grey900,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.grey900,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          equipment.status,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${equipment.manufacturer} ${equipment.model}',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${equipment.year}년식',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.grey600,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  /// 타임슬롯 미리보기 섹션
  Widget _buildTimeslotPreviewSection(List<Timeslot> timeslots) {
    final availableSlots =
        timeslots.where((t) => t.status == TimeslotStatus.available).toList();

    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                '예약 가능 일정',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              const Spacer(),
              Text(
                '${availableSlots.length}개 슬롯',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (availableSlots.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  '현재 예약 가능한 일정이 없습니다',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey600,
                  ),
                ),
              ),
            )
          else
            ...availableSlots.take(3).map((timeslot) {
              final dateFormat = DateFormat('MM월 dd일 (E)', 'ko_KR');
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: AppTheme.grey600,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      dateFormat.format(timeslot.date),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.grey900,
                      ),
                    ),
                    if (timeslot.timeRange != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        timeslot.timeRange!,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey600,
                        ),
                      ),
                    ],
                    const Spacer(),
                    Text(
                      '${timeslot.capacity - timeslot.currentBookings}석 남음',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.grey600,
                      ),
                    ),
                  ],
                ),
              );
            }),

          if (availableSlots.length > 3)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Center(
                child: Text(
                  '외 ${availableSlots.length - 3}개',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.grey600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// 리뷰 섹션
  Widget _buildReviewSection(Service service) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                '리뷰',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              const Spacer(),
              const Icon(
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
            ],
          ),
          const SizedBox(height: 16),

          if (service.reviewSnippets.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  '아직 리뷰가 없습니다',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey600,
                  ),
                ),
              ),
            )
          else
            ...service.reviewSnippets.map((review) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.grey100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  review,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey700,
                    height: 1.4,
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  /// 하단 예약 버튼
  Widget _buildBottomButton(BuildContext context, Service service) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: service.isAvailable
                ? () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) =>
                          TimeslotSelectionBottomSheet(serviceId: service.id),
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.grey900,
              foregroundColor: AppTheme.white,
              disabledBackgroundColor: AppTheme.grey400,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: Text(
              service.isAvailable ? '예약하기' : '예약 불가',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}