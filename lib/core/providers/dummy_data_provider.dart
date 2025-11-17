import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/service.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/timeslot.dart';
import 'package:danngam_app/shared/models/reservation.dart';

// ============================================
// 1. Current User Provider
// ============================================

final currentUserProvider = Provider<User>((ref) {
  return User(
    id: 'user1',
    name: '김농가',
    role: 'client', // client (의뢰자) or provider (사업자)
    rating: 4.8,
    completedCount: 23,
    joinedAt: _defaultDate,
  );
});

// ============================================
// 2. Services Provider (더미 서비스 목록)
// ============================================

/// ServicesNotifier (서비스 목록 관리)
class ServicesNotifier extends StateNotifier<List<Service>> {
  ServicesNotifier() : super(_initialServices);

  /// 새로운 서비스 추가
  void addService(Service service) {
    state = [...state, service];
  }

  /// 서비스 업데이트
  void updateService(Service service) {
    state = [
      for (final s in state)
        if (s.id == service.id) service else s,
    ];
  }

  /// 서비스 삭제
  void removeService(String serviceId) {
    state = state.where((s) => s.id != serviceId).toList();
  }
}

final servicesProvider =
    StateNotifierProvider<ServicesNotifier, List<Service>>((ref) {
  return ServicesNotifier();
});

/// 초기 서비스 목록
final List<Service> _initialServices = [
    // Dry 서비스 1
    Service(
      id: 'service1',
      providerId: 'provider1',
      providerName: '이건조',
      type: ServiceType.dry,
      title: '고추 건조 서비스',
      description: 'IoT 기반 스마트 건조 시스템으로 최상의 품질을 보장합니다.',
      location: '경북 안동시',
      distance: 2.3,
      rating: 4.9,
      completedCount: 127,
      price: 15,
      priceUnit: '컨테이너당',
      equipment: const [],
      reviewSnippets: const [
        '온도 관리가 완벽해요',
        '품질이 정말 좋아졌습니다',
      ],
      createdAt: _defaultDate,
      isAvailable: true,
    ),

    // Dry 서비스 2
    Service(
      id: 'service2',
      providerId: 'provider2',
      providerName: '박건조',
      type: ServiceType.dry,
      title: '당근 건조 대행',
      description: '24시간 모니터링으로 안심하고 맡기실 수 있습니다.',
      location: '전북 정읍시',
      distance: 5.7,
      rating: 4.7,
      completedCount: 89,
      price: 12,
      priceUnit: '컨테이너당',
      equipment: const [],
      reviewSnippets: const [
        '습도 조절이 잘 되어요',
        '가격 대비 만족스럽습니다',
      ],
      createdAt: _defaultDate,
      isAvailable: true,
    ),

    // Ground 서비스 1
    Service(
      id: 'service3',
      providerId: 'provider3',
      providerName: '최트랙터',
      type: ServiceType.ground,
      title: '트랙터 경운 작업',
      description: '대형 트랙터로 빠르고 정확한 경운 작업을 제공합니다.',
      location: '충남 당진시',
      distance: 8.2,
      rating: 4.8,
      completedCount: 203,
      price: 3,
      priceUnit: '평당',
      equipment: const [
        Equipment(
          name: '트랙터',
          manufacturer: '대동농기계',
          model: 'DS-800',
          year: 2022,
          status: '점검 완료',
          lastWork: '2025.11.10 "경운 작업"',
          isPrimary: true,
        ),
      ],
      reviewSnippets: const [
        '작업이 빠르고 꼼꼼해요',
        '장비 상태가 좋습니다',
      ],
      createdAt: _defaultDate,
      isAvailable: true,
    ),

    // Ground 서비스 2
    Service(
      id: 'service4',
      providerId: 'provider4',
      providerName: '강콤바인',
      type: ServiceType.ground,
      title: '벼 수확 작업',
      description: '최신 콤바인으로 손실 없는 수확을 보장합니다.',
      location: '전남 나주시',
      distance: 12.5,
      rating: 4.6,
      completedCount: 156,
      price: 4,
      priceUnit: '평당',
      equipment: const [
        Equipment(
          name: '콤바인',
          manufacturer: 'TYM',
          model: 'T7000',
          year: 2023,
          status: '점검 완료',
          lastWork: '2025.11.08 "벼 수확"',
          isPrimary: true,
        ),
      ],
      reviewSnippets: const [
        '수확 속도가 빠릅니다',
        '알곡 손실이 거의 없어요',
      ],
      createdAt: _defaultDate,
      isAvailable: true,
    ),

    // Ground 서비스 3
    Service(
      id: 'service5',
      providerId: 'provider5',
      providerName: '윤파종',
      type: ServiceType.ground,
      title: '파종기 작업',
      description: '정밀 파종으로 발아율을 높입니다.',
      location: '경기 이천시',
      distance: 15.3,
      rating: 4.5,
      completedCount: 78,
      price: 2,
      priceUnit: '평당',
      equipment: const [
        Equipment(
          name: '파종기',
          manufacturer: 'LS엠트론',
          model: 'SP-500',
          year: 2021,
          status: '점검 완료',
          lastWork: '2025.11.05 "옥수수 파종"',
          isPrimary: true,
        ),
      ],
      reviewSnippets: const [
        '간격이 정확해요',
        '발아율이 높습니다',
      ],
      createdAt: _defaultDate,
      isAvailable: true,
    ),
  ];

// ============================================
// 3. Timeslots Provider (예약 가능 시간대)
// ============================================

final timeslotsProvider = Provider<List<Timeslot>>((ref) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  return [
    // Service 1 (고추 건조) 타임슬롯
    Timeslot(
      id: 'timeslot1',
      serviceId: 'service1',
      date: today.add(const Duration(days: 1)),
      status: TimeslotStatus.available,
      capacity: 3,
      currentBookings: 0,
    ),
    Timeslot(
      id: 'timeslot2',
      serviceId: 'service1',
      date: today.add(const Duration(days: 2)),
      status: TimeslotStatus.available,
      capacity: 3,
      currentBookings: 1,
    ),
    Timeslot(
      id: 'timeslot3',
      serviceId: 'service1',
      date: today.add(const Duration(days: 3)),
      status: TimeslotStatus.booked,
      capacity: 3,
      currentBookings: 3,
      reservationId: 'reservation1',
    ),

    // Service 3 (트랙터 경운) 타임슬롯
    Timeslot(
      id: 'timeslot4',
      serviceId: 'service3',
      date: today.add(const Duration(days: 1)),
      timeRange: '09:00-12:00',
      status: TimeslotStatus.available,
      capacity: 1,
      currentBookings: 0,
    ),
    Timeslot(
      id: 'timeslot5',
      serviceId: 'service3',
      date: today.add(const Duration(days: 1)),
      timeRange: '13:00-17:00',
      status: TimeslotStatus.available,
      capacity: 1,
      currentBookings: 0,
    ),
    Timeslot(
      id: 'timeslot6',
      serviceId: 'service3',
      date: today.add(const Duration(days: 2)),
      timeRange: '09:00-12:00',
      status: TimeslotStatus.blocked,
      capacity: 1,
      currentBookings: 0,
      note: '장비 점검',
    ),
  ];
});

// ============================================
// 4. Reservations StateNotifier (예약 목록, 변경 가능)
// ============================================

class ReservationsNotifier extends StateNotifier<List<Reservation>> {
  ReservationsNotifier() : super(_initialReservations);

  static final _initialReservations = <Reservation>[
    // 확정된 예약 (Dry)
    Reservation(
      id: 'reservation1',
      serviceId: 'service1',
      timeslotId: 'timeslot3',
      clientId: 'user1',
      clientName: '김농가',
      providerId: 'provider1',
      providerName: '이건조',
      status: ReservationStatus.confirmed,
      startDate: DateTime.now().add(const Duration(days: 3)),
      location: '경북 안동시',
      requestMessage: '고추 2컨테이너 건조 부탁드립니다.',
      totalPrice: 30,
      priceUnit: '컨테이너당',
      quantity: 2,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      confirmedAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),

    // 진행중인 예약 (Dry with IoT)
    Reservation(
      id: 'reservation2',
      serviceId: 'service2',
      timeslotId: 'timeslot7',
      clientId: 'user1',
      clientName: '김농가',
      providerId: 'provider2',
      providerName: '박건조',
      status: ReservationStatus.inProgress,
      startDate: DateTime.now().subtract(const Duration(days: 2)),
      endDate: DateTime.now().add(const Duration(days: 1)),
      location: '전북 정읍시',
      requestMessage: '당근 1컨테이너 건조 부탁드립니다.',
      totalPrice: 12,
      priceUnit: '컨테이너당',
      quantity: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      confirmedAt: DateTime.now().subtract(const Duration(days: 4)),
      startedAt: DateTime.now().subtract(const Duration(days: 2)),
      currentTemperature: 55.3,
      currentHumidity: 42.1,
      progress: 67,
    ),

    // 완료된 예약 (Ground)
    Reservation(
      id: 'reservation3',
      serviceId: 'service3',
      timeslotId: 'timeslot8',
      clientId: 'user1',
      clientName: '김농가',
      providerId: 'provider3',
      providerName: '최트랙터',
      status: ReservationStatus.completed,
      startDate: DateTime.now().subtract(const Duration(days: 10)),
      location: '충남 당진시',
      requestMessage: '밭 1000평 경운 작업 부탁드립니다.',
      totalPrice: 300,
      priceUnit: '평당',
      quantity: 1000,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      confirmedAt: DateTime.now().subtract(const Duration(days: 14)),
      startedAt: DateTime.now().subtract(const Duration(days: 10)),
      completedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  // 예약 추가
  void addReservation(Reservation reservation) {
    state = [...state, reservation];
  }

  // 예약 상태 업데이트
  void updateReservationStatus(String reservationId, ReservationStatus status) {
    state = [
      for (final reservation in state)
        if (reservation.id == reservationId)
          reservation.copyWith(status: status)
        else
          reservation,
    ];
  }

  // 예약 취소
  void cancelReservation(String reservationId, String reason) {
    state = [
      for (final reservation in state)
        if (reservation.id == reservationId)
          reservation.copyWith(
            status: ReservationStatus.cancelled,
            cancelledAt: DateTime.now(),
            cancellationReason: reason,
          )
        else
          reservation,
    ];
  }

  // IoT 데이터 업데이트 (Dry 전용)
  void updateIoTData(
    String reservationId, {
    double? temperature,
    double? humidity,
    int? progress,
  }) {
    state = [
      for (final reservation in state)
        if (reservation.id == reservationId)
          reservation.copyWith(
            currentTemperature: temperature,
            currentHumidity: humidity,
            progress: progress,
          )
        else
          reservation,
    ];
  }
}

final reservationsProvider =
    StateNotifierProvider<ReservationsNotifier, List<Reservation>>((ref) {
  return ReservationsNotifier();
});

// ============================================
// 5. Selected Service Provider (선택된 서비스)
// ============================================

final selectedServiceProvider = StateProvider<Service?>((ref) => null);

// ============================================
// 6. Selected Timeslot Provider (선택된 시간대)
// ============================================

final selectedTimeslotProvider = StateProvider<Timeslot?>((ref) => null);

// ============================================
// 7. Filtered Services Provider (필터링된 서비스 목록)
// ============================================

final selectedServiceTypeProvider = StateProvider<ServiceType?>((ref) => null);

final filteredServicesProvider = Provider<List<Service>>((ref) {
  final services = ref.watch(servicesProvider);
  final selectedType = ref.watch(selectedServiceTypeProvider);

  if (selectedType == null) {
    return services;
  }

  return services.where((service) => service.type == selectedType).toList();
});

// ============================================
// 8. My Reservations Provider (내 예약 목록)
// ============================================

final myReservationsProvider = Provider<List<Reservation>>((ref) {
  final reservations = ref.watch(reservationsProvider);
  final currentUser = ref.watch(currentUserProvider);

  return reservations
      .where((reservation) => reservation.clientId == currentUser.id)
      .toList();
});

// ============================================
// 9. Service By ID Provider (ID로 서비스 조회)
// ============================================

final serviceByIdProvider = Provider.family<Service?, String>((ref, serviceId) {
  final services = ref.watch(servicesProvider);
  try {
    return services.firstWhere((service) => service.id == serviceId);
  } catch (e) {
    return null;
  }
});

// ============================================
// 10. Timeslots By Service Provider (서비스별 타임슬롯 조회)
// ============================================

final timeslotsByServiceProvider =
    Provider.family<List<Timeslot>, String>((ref, serviceId) {
  final timeslots = ref.watch(timeslotsProvider);
  return timeslots
      .where((timeslot) => timeslot.serviceId == serviceId)
      .toList();
});

// ============================================
// 11. Reservation By ID Provider (ID로 예약 조회)
// ============================================

final reservationByIdProvider =
    Provider.family<Reservation?, String>((ref, reservationId) {
  final reservations = ref.watch(reservationsProvider);
  try {
    return reservations.firstWhere(
      (reservation) => reservation.id == reservationId,
    );
  } catch (e) {
    return null;
  }
});

// ============================================
// Constants
// ============================================

final _defaultDate = DateTime(2025, 11, 13);