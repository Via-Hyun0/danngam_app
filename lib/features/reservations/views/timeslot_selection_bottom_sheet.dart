import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/providers/dummy_data_provider.dart';
import 'package:danngam_app/shared/models/service.dart';
import 'package:danngam_app/shared/models/timeslot.dart';
import 'package:danngam_app/shared/models/reservation.dart';

/// TimeslotSelectionBottomSheet
/// 예약 가능한 타임슬롯 선택 및 예약 생성
class TimeslotSelectionBottomSheet extends ConsumerStatefulWidget {
  final String serviceId;

  const TimeslotSelectionBottomSheet({
    super.key,
    required this.serviceId,
  });

  @override
  ConsumerState<TimeslotSelectionBottomSheet> createState() =>
      _TimeslotSelectionBottomSheetState();
}

class _TimeslotSelectionBottomSheetState
    extends ConsumerState<TimeslotSelectionBottomSheet> {
  Timeslot? _selectedTimeslot;

  @override
  Widget build(BuildContext context) {
    final service = ref.watch(serviceByIdProvider(widget.serviceId));
    final allTimeslots = ref.watch(timeslotsByServiceProvider(widget.serviceId));
    final availableTimeslots = allTimeslots
        .where((timeslot) => timeslot.status == TimeslotStatus.available)
        .toList();

    if (service == null) {
      return Container(
        decoration: const BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: const Center(
          child: Text('서비스를 찾을 수 없습니다.'),
        ),
      );
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Header
          _buildHeader(context, service),

          const Divider(height: 1, color: AppTheme.grey300),

          // Timeslots List
          Expanded(
            child: availableTimeslots.isEmpty
                ? _buildEmptyState()
                : _buildTimeslotList(availableTimeslots),
          ),

          // Bottom Section
          _buildBottomSection(context, service),
        ],
      ),
    );
  }

  /// Header with service name and close button
  Widget _buildHeader(BuildContext context, Service service) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '예약 날짜 선택',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  service.title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.grey600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: AppTheme.grey900),
            onPressed: () => context.pop(),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  /// Empty state when no timeslots available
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
          Text(
            '현재 예약 가능한 일정이 없습니다',
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }

  /// Timeslots list
  Widget _buildTimeslotList(List<Timeslot> timeslots) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: timeslots.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final timeslot = timeslots[index];
        final isSelected = _selectedTimeslot?.id == timeslot.id;
        return _buildTimeslotCard(timeslot, isSelected);
      },
    );
  }

  /// Individual timeslot card
  Widget _buildTimeslotCard(Timeslot timeslot, bool isSelected) {
    final dateFormat = DateFormat('MM월 dd일 (E)', 'ko_KR');
    final availableCount = timeslot.capacity - timeslot.currentBookings;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTimeslot = timeslot;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          border: Border.all(
            color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 18,
                  color: isSelected ? AppTheme.grey900 : AppTheme.grey600,
                ),
                const SizedBox(width: 8),
                Text(
                  dateFormat.format(timeslot.date),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    size: 20,
                    color: AppTheme.grey900,
                  ),
              ],
            ),
            if (timeslot.timeRange != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: AppTheme.grey600,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    timeslot.timeRange!,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey600,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.people_outline,
                  size: 16,
                  color: AppTheme.grey600,
                ),
                const SizedBox(width: 6),
                Text(
                  '$availableCount/${timeslot.capacity} 남음',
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
    );
  }

  /// Bottom section with selected info and button
  Widget _buildBottomSection(BuildContext context, Service service) {
    final hasSelection = _selectedTimeslot != null;

    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: SafeArea(
        child: Column(
          children: [
            // Selected summary
            if (hasSelection) ...[
              _buildSelectedSummary(service, _selectedTimeslot!),
              const SizedBox(height: 16),
            ],

            // Reservation button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: hasSelection
                    ? () => _handleReservation(context, service)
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
                child: const Text(
                  '예약하기',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Selected timeslot summary
  Widget _buildSelectedSummary(Service service, Timeslot timeslot) {
    final dateFormat = DateFormat('MM월 dd일 (E)', 'ko_KR');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.grey100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                '선택한 날짜',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey600,
                ),
              ),
              const Spacer(),
              Text(
                '${service.price}만원',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            dateFormat.format(timeslot.date),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
          ),
          if (timeslot.timeRange != null) ...[
            const SizedBox(height: 4),
            Text(
              timeslot.timeRange!,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.grey700,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Handle reservation creation
  void _handleReservation(BuildContext context, Service service) {
    if (_selectedTimeslot == null) return;

    final currentUser = ref.read(currentUserProvider);

    // Generate simple ID using timestamp
    final reservationId = 'reservation_${DateTime.now().millisecondsSinceEpoch}';

    // Create new reservation
    final newReservation = Reservation(
      id: reservationId,
      serviceId: service.id,
      timeslotId: _selectedTimeslot!.id,
      clientId: currentUser.id,
      clientName: currentUser.name,
      providerId: service.providerId,
      providerName: service.providerName,
      status: ReservationStatus.confirmed,
      startDate: _selectedTimeslot!.date,
      location: service.location,
      totalPrice: service.price,
      priceUnit: service.priceUnit,
      createdAt: DateTime.now(),
      confirmedAt: DateTime.now(),
    );

    // Add reservation to provider
    ref.read(reservationsProvider.notifier).addReservation(newReservation);

    // Close bottom sheet
    context.pop();

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('예약이 완료되었습니다'),
        duration: Duration(seconds: 2),
        backgroundColor: AppTheme.grey900,
      ),
    );

    // Navigate to reservation detail
    context.go('/reservation/${newReservation.id}');
  }
}