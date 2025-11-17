import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/providers/dummy_data_provider.dart';
import 'package:danngam_app/shared/models/reservation.dart';
import 'package:danngam_app/shared/models/service.dart';

/// ReservationsScreen (내 예약 내역)
/// 사용자의 모든 예약 내역을 상태별로 표시
class ReservationsScreen extends ConsumerStatefulWidget {
  const ReservationsScreen({super.key});

  @override
  ConsumerState<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends ConsumerState<ReservationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        title: const Text('내 예약'),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(49),
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                labelColor: AppTheme.black,
                unselectedLabelColor: AppTheme.grey600,
                indicatorColor: AppTheme.grey900,
                indicatorWeight: 2,
                tabs: const [
                  Tab(text: '예정'),
                  Tab(text: '진행중'),
                  Tab(text: '완료'),
                  Tab(text: '취소'),
                ],
              ),
              Container(
                color: AppTheme.grey300,
                height: 1,
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildReservationList(ReservationStatus.confirmed),
          _buildReservationList(ReservationStatus.inProgress),
          _buildReservationList(ReservationStatus.completed),
          _buildReservationList(ReservationStatus.cancelled),
        ],
      ),
    );
  }

  Widget _buildReservationList(ReservationStatus status) {
    final allReservations = ref.watch(myReservationsProvider);
    final filteredReservations =
        allReservations.where((r) => r.status == status).toList();

    if (filteredReservations.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: filteredReservations.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final reservation = filteredReservations[index];
        final service = ref.watch(serviceByIdProvider(reservation.serviceId));
        return _buildReservationCard(reservation, service);
      },
    );
  }

  Widget _buildReservationCard(Reservation reservation, Service? service) {
    return InkWell(
      onTap: () {
        context.push('/reservation/${reservation.id}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.grey300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더: 서비스 타입 배지 + 제목
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 서비스 타입 배지
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      service?.type.displayName ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // 서비스 제목
                  Text(
                    service?.title ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // 사업자 이름
                  Text(
                    reservation.providerName,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                ],
              ),
            ),

            // 구분선
            Container(
              height: 1,
              color: AppTheme.grey300,
            ),

            // 내용: 날짜/시간, 위치, 가격
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 날짜/시간
                  _buildInfoRow(
                    icon: Icons.calendar_today,
                    label: '날짜',
                    value: _formatDateRange(reservation),
                  ),
                  const SizedBox(height: 8),
                  // 위치
                  _buildInfoRow(
                    icon: Icons.location_on,
                    label: '위치',
                    value: reservation.location,
                  ),
                  const SizedBox(height: 8),
                  // 가격
                  _buildInfoRow(
                    icon: Icons.payments,
                    label: '금액',
                    value: '${reservation.totalPrice}만원',
                  ),
                  const SizedBox(height: 12),
                  // 상태별 추가 정보
                  _buildStatusInfo(reservation, service),
                ],
              ),
            ),
          ],
        ),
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
        Icon(icon, size: 16, color: AppTheme.grey600),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 14,
            color: AppTheme.grey600,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.grey900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusInfo(Reservation reservation, Service? service) {
    switch (reservation.status) {
      case ReservationStatus.confirmed:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.check_circle, size: 20, color: AppTheme.grey900),
              const SizedBox(width: 8),
              Text(
                '예약 확정 (${DateFormat('M월 d일').format(reservation.confirmedAt!)})',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        );

      case ReservationStatus.inProgress:
        // Dry 서비스는 진행률 표시, Ground는 "작업 진행중"
        if (service?.type == ServiceType.dry && reservation.progress != null) {
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '건조 진행중',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.grey900,
                      ),
                    ),
                    Text(
                      '${reservation.progress}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (reservation.progress ?? 0) / 100,
                    backgroundColor: AppTheme.grey300,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppTheme.grey900),
                    minHeight: 6,
                  ),
                ),
                if (reservation.currentTemperature != null ||
                    reservation.currentHumidity != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (reservation.currentTemperature != null) ...[
                        const Icon(Icons.thermostat,
                            size: 16, color: AppTheme.grey600),
                        const SizedBox(width: 4),
                        Text(
                          '${reservation.currentTemperature!.toStringAsFixed(1)}°C',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey700,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      if (reservation.currentHumidity != null) ...[
                        const Icon(Icons.water_drop,
                            size: 16, color: AppTheme.grey600),
                        const SizedBox(width: 4),
                        Text(
                          '${reservation.currentHumidity!.toStringAsFixed(1)}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.grey700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          );
        } else {
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.construction,
                    size: 20, color: AppTheme.grey900),
                const SizedBox(width: 8),
                Text(
                  '작업 진행중 (${DateFormat('M월 d일').format(reservation.startedAt!)})',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.grey900,
                  ),
                ),
              ],
            ),
          );
        }

      case ReservationStatus.completed:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.check_circle_outline,
                  size: 20, color: AppTheme.grey700),
              const SizedBox(width: 8),
              Text(
                '완료됨 (${DateFormat('M월 d일').format(reservation.completedAt!)})',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey700,
                ),
              ),
            ],
          ),
        );

      case ReservationStatus.cancelled:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.cancel_outlined,
                      size: 20, color: AppTheme.grey700),
                  const SizedBox(width: 8),
                  Text(
                    '취소됨 (${DateFormat('M월 d일').format(reservation.cancelledAt!)})',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                    ),
                  ),
                ],
              ),
              if (reservation.cancellationReason != null) ...[
                const SizedBox(height: 4),
                Text(
                  '사유: ${reservation.cancellationReason}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ],
          ),
        );

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy,
            size: 64,
            color: AppTheme.grey400,
          ),
          const SizedBox(height: 16),
          const Text(
            '예약 내역이 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateRange(Reservation reservation) {
    final startStr = DateFormat('M월 d일').format(reservation.startDate);
    if (reservation.endDate != null) {
      final endStr = DateFormat('M월 d일').format(reservation.endDate!);
      return '$startStr - $endStr';
    }
    return startStr;
  }
}