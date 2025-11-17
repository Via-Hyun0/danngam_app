import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/providers/dummy_data_provider.dart';
import 'package:danngam_app/shared/models/reservation.dart';
import 'package:danngam_app/shared/models/service.dart';

/// Reservation Detail Screen (예약 상세)
/// 예약의 상세 정보를 표시하고, IoT 모니터링 패널을 제공합니다.
class ReservationDetailScreen extends ConsumerWidget {
  final String reservationId;

  const ReservationDetailScreen({
    super.key,
    required this.reservationId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reservation = ref.watch(reservationByIdProvider(reservationId));

    if (reservation == null) {
      return Scaffold(
        backgroundColor: AppTheme.white,
        appBar: AppBar(
          title: const Text('예약 상세'),
        ),
        body: const Center(
          child: Text(
            '예약을 찾을 수 없습니다.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.grey600,
            ),
          ),
        ),
      );
    }

    final service = ref.watch(serviceByIdProvider(reservation.serviceId));

    if (service == null) {
      return Scaffold(
        backgroundColor: AppTheme.white,
        appBar: AppBar(
          title: const Text('예약 상세'),
        ),
        body: const Center(
          child: Text(
            '서비스 정보를 찾을 수 없습니다.',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.grey600,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        title: const Text('예약 상세'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Status Header
                  _buildStatusHeader(reservation),

                  const SizedBox(height: 8),

                  // Service Info Section
                  _buildServiceInfoSection(context, ref, reservation, service),

                  const SizedBox(height: 8),

                  // Price Info Section
                  _buildPriceInfoSection(reservation),

                  const SizedBox(height: 8),

                  // IoT Monitoring Panel (Dry + inProgress only)
                  if (service.type == ServiceType.dry &&
                      reservation.status == ReservationStatus.inProgress)
                    _buildIoTMonitoringPanel(reservation),

                  if (service.type == ServiceType.dry &&
                      reservation.status == ReservationStatus.inProgress)
                    const SizedBox(height: 8),

                  // Timeline Section
                  _buildTimelineSection(reservation),

                  const SizedBox(height: 80), // Space for bottom buttons
                ],
              ),
            ),
          ),

          // Action Buttons
          _buildActionButtons(context, ref, reservation),
        ],
      ),
    );
  }

  /// Status Header
  Widget _buildStatusHeader(Reservation reservation) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.grey900,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              reservation.status.displayName,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getStatusMessage(reservation.status),
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }

  /// Service Info Section
  Widget _buildServiceInfoSection(
    BuildContext context,
    WidgetRef ref,
    Reservation reservation,
    Service service,
  ) {
    final dateFormat = DateFormat('yyyy년 MM월 dd일 (E)', 'ko_KR');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '서비스 정보',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),

          // Service title and type badge
          Row(
            children: [
              Expanded(
                child: Text(
                  service.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
              ),
              const SizedBox(width: 8),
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
                    color: AppTheme.grey700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Provider
          InkWell(
            onTap: () {
              context.pushNamed(
                'user-profile',
                pathParameters: {'userId': reservation.providerId},
              );
            },
            child: Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 20,
                  color: AppTheme.grey600,
                ),
                const SizedBox(width: 8),
                Text(
                  reservation.providerName,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey900,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: AppTheme.grey500,
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Location
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 20,
                color: AppTheme.grey600,
              ),
              const SizedBox(width: 8),
              Text(
                reservation.location,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Date and time
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 20,
                color: AppTheme.grey600,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateFormat.format(reservation.startDate),
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.grey900,
                      ),
                    ),
                    if (reservation.endDate != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '~ ${dateFormat.format(reservation.endDate!)}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.grey600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          // Request message
          if (reservation.requestMessage != null) ...[
            const SizedBox(height: 16),
            const Divider(height: 1, color: AppTheme.grey300),
            const SizedBox(height: 16),
            const Text(
              '요청 메시지',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.grey900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              reservation.requestMessage!,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.grey700,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Price Info Section
  Widget _buildPriceInfoSection(Reservation reservation) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '결제 정보',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),

          // Quantity (if exists)
          if (reservation.quantity != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '수량',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey600,
                  ),
                ),
                Text(
                  '${reservation.quantity}${_getQuantityUnit(reservation.priceUnit)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.grey900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],

          // Unit price
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '단가',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.grey600,
                ),
              ),
              Text(
                '${reservation.totalPrice ~/ (reservation.quantity ?? 1)}만원 / ${reservation.priceUnit}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(height: 1, color: AppTheme.grey300),
          const SizedBox(height: 16),

          // Total price
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '총 금액',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
              Text(
                '${reservation.totalPrice}만원',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// IoT Monitoring Panel (Dry services + inProgress status only)
  Widget _buildIoTMonitoringPanel(Reservation reservation) {
    final lastUpdated = DateTime.now();
    final timeFormat = DateFormat('HH:mm:ss');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '실시간 모니터링',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),

          // Temperature and Humidity cards
          Row(
            children: [
              Expanded(
                child: _buildIoTCard(
                  icon: Icons.thermostat,
                  label: '온도',
                  value: '${reservation.currentTemperature?.toStringAsFixed(1) ?? '--'}°C',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildIoTCard(
                  icon: Icons.water_drop,
                  label: '습도',
                  value: '${reservation.currentHumidity?.toStringAsFixed(1) ?? '--'}%',
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '진행률',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                  Text(
                    '${reservation.progress ?? 0}%',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (reservation.progress ?? 0) / 100,
                  minHeight: 8,
                  backgroundColor: AppTheme.grey200,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.grey900),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Last updated time
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(
                Icons.access_time,
                size: 14,
                color: AppTheme.grey500,
              ),
              const SizedBox(width: 4),
              Text(
                '마지막 업데이트: ${timeFormat.format(lastUpdated)}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.grey500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// IoT Card (Temperature/Humidity)
  Widget _buildIoTCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.grey300, width: 1),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 32,
            color: AppTheme.grey700,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.grey600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
        ],
      ),
    );
  }

  /// Timeline Section
  Widget _buildTimelineSection(Reservation reservation) {
    final dateTimeFormat = DateFormat('yyyy.MM.dd HH:mm');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppTheme.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '예약 히스토리',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 16),

          // Created
          _buildTimelineItem(
            label: '예약 요청',
            time: dateTimeFormat.format(reservation.createdAt),
            isActive: true,
          ),

          // Confirmed
          if (reservation.confirmedAt != null)
            _buildTimelineItem(
              label: '예약 확정',
              time: dateTimeFormat.format(reservation.confirmedAt!),
              isActive: true,
            ),

          // Started
          if (reservation.startedAt != null)
            _buildTimelineItem(
              label: '서비스 시작',
              time: dateTimeFormat.format(reservation.startedAt!),
              isActive: true,
            ),

          // Completed
          if (reservation.completedAt != null)
            _buildTimelineItem(
              label: '서비스 완료',
              time: dateTimeFormat.format(reservation.completedAt!),
              isActive: true,
            ),

          // Cancelled
          if (reservation.cancelledAt != null) ...[
            _buildTimelineItem(
              label: '예약 취소',
              time: dateTimeFormat.format(reservation.cancelledAt!),
              isActive: true,
            ),
            if (reservation.cancellationReason != null) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.grey100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '취소 사유',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reservation.cancellationReason!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.grey900,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }

  /// Timeline Item
  Widget _buildTimelineItem({
    required String label,
    required String time,
    required bool isActive,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive ? AppTheme.grey900 : AppTheme.grey400,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isActive ? AppTheme.grey900 : AppTheme.grey600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: isActive ? AppTheme.grey600 : AppTheme.grey500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Action Buttons
  Widget _buildActionButtons(
    BuildContext context,
    WidgetRef ref,
    Reservation reservation,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppTheme.white,
        boxShadow: [
          BoxShadow(
            color: AppTheme.grey300,
            offset: Offset(0, -1),
            blurRadius: 4,
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Cancel button (confirmed status only)
            if (reservation.status == ReservationStatus.confirmed)
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    _showCancelDialog(context, ref, reservation.id);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.grey700,
                  ),
                  child: const Text('예약 취소'),
                ),
              ),

            // Review button (completed status only)
            if (reservation.status == ReservationStatus.completed)
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Navigate to review screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('리뷰 작성 기능은 추후 구현 예정입니다.')),
                    );
                  },
                  child: const Text('리뷰 작성'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Show Cancel Dialog
  void _showCancelDialog(
    BuildContext context,
    WidgetRef ref,
    String reservationId,
  ) {
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppTheme.white,
        title: const Text(
          '예약 취소',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '취소 사유를 입력해주세요.',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey600,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: '취소 사유를 입력하세요',
                hintStyle: TextStyle(color: AppTheme.grey500),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
            },
            child: const Text(
              '돌아가기',
              style: TextStyle(color: AppTheme.grey600),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final reason = reasonController.text.trim();
              if (reason.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('취소 사유를 입력해주세요.')),
                );
                return;
              }

              // Cancel reservation
              ref
                  .read(reservationsProvider.notifier)
                  .cancelReservation(reservationId, reason);

              Navigator.of(dialogContext).pop();
              context.pop(); // Return to previous screen

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('예약이 취소되었습니다.')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.grey700,
            ),
            child: const Text('취소하기'),
          ),
        ],
      ),
    );
  }

  /// Get status message
  String _getStatusMessage(ReservationStatus status) {
    switch (status) {
      case ReservationStatus.requested:
        return '사업자의 확정을 기다리고 있습니다.';
      case ReservationStatus.confirmed:
        return '예약이 확정되었습니다.';
      case ReservationStatus.inProgress:
        return '서비스가 진행중입니다.';
      case ReservationStatus.completed:
        return '서비스가 완료되었습니다.';
      case ReservationStatus.cancelled:
        return '예약이 취소되었습니다.';
    }
  }

  /// Get quantity unit
  String _getQuantityUnit(String priceUnit) {
    if (priceUnit.contains('컨테이너')) return '개';
    if (priceUnit.contains('평')) return '평';
    if (priceUnit.contains('시간')) return '시간';
    return '';
  }
}