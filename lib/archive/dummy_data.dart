import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/shared/models/quotation.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:danngam_app/shared/models/work_log.dart';

class DummyData {
  // 현재 로그인한 사용자 (user3 - 박민수)
  // hasEquipment를 true로 설정하여 파트너스 탭 테스트 가능
  static User currentUser = User(
    uid: 'user3',
    displayName: '박민수',
    region: '경기 안성시',
    rating: 4.2,
    completedJobsAsRequester: 8,
    completedJobsAsProvider: 0,
    totalReviews: 8,
    hasEquipment: true, // 파트너스 활동 중
    createdAt: DateTime.now().subtract(const Duration(days: 180)),
  );

  static final List<User> users = [
    User(
      uid: 'user1',
      displayName: '김철수',
      region: '경기 이천시',
      rating: 4.5,
      completedJobsAsRequester: 12,
      completedJobsAsProvider: 5,
      totalReviews: 17,
      hasEquipment: true,
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
    ),
    User(
      uid: 'user2',
      displayName: '이영수',
      region: '경기 여주시',
      rating: 4.8,
      completedJobsAsRequester: 3,
      completedJobsAsProvider: 32,
      totalReviews: 35,
      hasEquipment: true,
      createdAt: DateTime.now().subtract(const Duration(days: 730)),
    ),
    User(
      uid: 'user3',
      displayName: '박민수',
      region: '경기 안성시',
      rating: 4.2,
      completedJobsAsRequester: 8,
      completedJobsAsProvider: 0,
      totalReviews: 8,
      hasEquipment: false,
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
    ),
    User(
      uid: 'user4',
      displayName: '정한솔',
      region: '경기 평택시',
      rating: 4.6,
      completedJobsAsRequester: 2,
      completedJobsAsProvider: 18,
      totalReviews: 20,
      hasEquipment: true,
      createdAt: DateTime.now().subtract(const Duration(days: 450)),
    ),
  ];

  static final List<Equipment> equipment = [
    Equipment(
      equipmentId: 'eq1',
      ownerId: 'user1',
      type: EquipmentType.tractor,
      manufacturer: 'TYM',
      model: 'T2540',
      year: 2020,
      createdAt: DateTime.now().subtract(const Duration(days: 300)),
    ),
    Equipment(
      equipmentId: 'eq2',
      ownerId: 'user2',
      type: EquipmentType.tractor,
      manufacturer: 'LS엠트론',
      model: 'XR50',
      year: 2019,
      createdAt: DateTime.now().subtract(const Duration(days: 600)),
    ),
    Equipment(
      equipmentId: 'eq3',
      ownerId: 'user2',
      type: EquipmentType.transplanter,
      manufacturer: '대동',
      model: 'PF80',
      year: 2021,
      createdAt: DateTime.now().subtract(const Duration(days: 400)),
    ),
  ];

  static final List<Job> jobs = [
    Job(
      jobId: 'job1',
      requesterId: 'user3',
      cropId: 'rice',
      cropName: '벼',
      fieldType: FieldType.paddy,
      type: '경운/정지',
      location: JobLocation(
        latitude: 37.2722,
        longitude: 127.4353,
        address: '경기 이천시 신둔면',
      ),
      schedule: JobSchedule(
        startDate: DateTime.now().add(const Duration(days: 3)),
        endDate: DateTime.now().add(const Duration(days: 5)),
        startTime: '09:00',
        endTime: '17:00',
      ),
      budget: 500000,
      paymentType: PaymentType.daily,
      area: 5000,
      requirements: ['트랙터 작업 경험', '물 빠짐 고려'],
      description: '논 경운 작업 필요합니다. 물 빠짐이 좋지 않아 트랙터 작업 경험 많으신 분 찾습니다.',
      status: JobStatus.open,
      interestCount: 3,
      chatCount: 2,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    Job(
      jobId: 'job2',
      requesterId: 'user1',
      cropId: 'rice',
      cropName: '벼',
      fieldType: FieldType.paddy,
      type: '이앙/파종',
      location: JobLocation(
        latitude: 37.2985,
        longitude: 127.5111,
        address: '경기 여주시 대신면',
      ),
      schedule: JobSchedule(
        startDate: DateTime.now().add(const Duration(days: 7)),
        endDate: DateTime.now().add(const Duration(days: 8)),
        startTime: '08:00',
        endTime: '18:00',
      ),
      budget: 800000,
      paymentType: PaymentType.daily,
      area: 3000,
      requirements: ['이앙기 보유', '정밀 작업'],
      description: '벼 이앙 작업 부탁드립니다.',
      status: JobStatus.negotiating, // 채팅 활발 - 논의중
      interestCount: 5,
      chatCount: 3,
      createdAt: DateTime.now().subtract(const Duration(hours: 24)),
    ),
    Job(
      jobId: 'job3',
      requesterId: 'user3',
      cropId: 'rice',
      cropName: '벼',
      fieldType: FieldType.paddy,
      type: '방제',
      location: JobLocation(
        latitude: 37.0078,
        longitude: 127.2798,
        address: '경기 안성시 일죽면',
      ),
      schedule: JobSchedule(
        startDate: DateTime.now().add(const Duration(days: 1)),
        endDate: DateTime.now().add(const Duration(days: 1)),
        startTime: '06:00',
        endTime: '12:00',
      ),
      budget: 300000,
      paymentType: PaymentType.daily,
      area: 2000,
      requirements: ['드론 방제', '친환경 약제'],
      description: '드론 방제 작업 필요합니다.',
      status: JobStatus.matched, // 파트너 확정 - 착수대기
      confirmedProviderId: 'user3',
      agreedAmount: 300000,
      interestCount: 1,
      chatCount: 1,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    Job(
      jobId: 'job4',
      requesterId: 'user2',
      cropId: 'rice',
      cropName: '벼',
      fieldType: FieldType.paddy,
      type: '수확',
      location: JobLocation(
        latitude: 37.1538,
        longitude: 127.4503,
        address: '경기 이천시 마장면',
      ),
      schedule: JobSchedule(
        startDate: DateTime.now().add(const Duration(days: 14)),
        endDate: DateTime.now().add(const Duration(days: 16)),
        startTime: '07:00',
        endTime: '19:00',
      ),
      budget: 1200000,
      paymentType: PaymentType.daily,
      area: 4000,
      requirements: ['콤바인 보유', '수확 경험'],
      description: '벼 수확 작업입니다. 콤바인 보유하신 분 연락 주세요.',
      status: JobStatus.inProgress, // 작업 진행중
      confirmedProviderId: 'user3',
      agreedAmount: 1150000,
      startedAt: DateTime.now().subtract(const Duration(hours: 2)),
      interestCount: 2,
      chatCount: 1,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    Job(
      jobId: 'job5',
      requesterId: 'user3',
      cropId: 'rice',
      cropName: '벼',
      fieldType: FieldType.paddy,
      type: '경운/정지',
      location: JobLocation(
        latitude: 37.2000,
        longitude: 127.3500,
        address: '경기 이천시 백사면',
      ),
      schedule: JobSchedule(
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        endDate: DateTime.now().subtract(const Duration(days: 8)),
        startTime: '09:00',
        endTime: '17:00',
      ),
      budget: 450000,
      paymentType: PaymentType.daily,
      area: 4500,
      requirements: ['트랙터 작업'],
      description: '논 경운 작업 완료되었습니다.',
      status: JobStatus.completed, // 작업 완료
      confirmedProviderId: 'user2', // 이영수 파트너스
      agreedAmount: 450000,
      startedAt: DateTime.now().subtract(const Duration(days: 10)),
      completedAt: DateTime.now().subtract(const Duration(days: 8)),
      interestCount: 2,
      chatCount: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    Job(
      jobId: 'job6',
      requesterId: 'user1',
      cropId: 'rice',
      cropName: '벼',
      fieldType: FieldType.paddy,
      type: '이앙/파종',
      location: JobLocation(
        latitude: 37.2500,
        longitude: 127.4000,
        address: '경기 이천시 장호원읍',
      ),
      schedule: JobSchedule(
        startDate: DateTime.now().add(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 6)),
        startTime: '08:00',
        endTime: '18:00',
      ),
      budget: 700000,
      paymentType: PaymentType.daily,
      area: 3500,
      requirements: ['이앙기 보유'],
      description: '계획 변경으로 삭제된 작업입니다.',
      status: JobStatus.deleted, // 삭제됨
      interestCount: 0,
      chatCount: 0,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  // Interest 데이터 (새로운 2단계 플로우)
  static final List<Interest> interests = [
    // job1 (user3이 요청자) - 3개의 관심
    Interest(
      interestId: 'int1',
      jobId: 'job1',
      userId: 'user1', // 김철수
      chatRoomId: 'chat1', // 농가가 채팅 시작함
      status: InterestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(hours: 11)),
    ),
    Interest(
      interestId: 'int2',
      jobId: 'job1',
      userId: 'user2', // 이영수
      chatRoomId: null, // 아직 채팅 시작 안함
      status: InterestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    Interest(
      interestId: 'int3',
      jobId: 'job1',
      userId: 'user4', // 정한솔
      chatRoomId: null,
      status: InterestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    // job2 (user1이 요청자) - 5개 중 2개만 샘플
    Interest(
      interestId: 'int4',
      jobId: 'job2',
      userId: 'user2', // 이영수
      chatRoomId: 'chat2',
      status: InterestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(hours: 20)),
    ),
    Interest(
      interestId: 'int5',
      jobId: 'job2',
      userId: 'user4', // 정한솔
      chatRoomId: null,
      status: InterestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 15)),
    ),
    // job3 (user3이 요청자) - 1개 관심
    Interest(
      interestId: 'int6',
      jobId: 'job3',
      userId: 'user2', // 이영수
      chatRoomId: 'chat3',
      status: InterestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    // job4 (user2가 요청자) - 2개 관심
    Interest(
      interestId: 'int7',
      jobId: 'job4',
      userId: 'user1', // 김철수
      chatRoomId: null,
      status: InterestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    Interest(
      interestId: 'int8',
      jobId: 'job4',
      userId: 'user4', // 정한솔
      chatRoomId: null,
      status: InterestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    // user3 (박민수)가 파트너스로서 관심 표시한 작업들
    Interest(
      interestId: 'int9',
      jobId: 'job2',
      userId: 'user3', // 박민수
      chatRoomId: 'chat4',
      status: InterestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(hours: 18)),
    ),
    Interest(
      interestId: 'int10',
      jobId: 'job4',
      userId: 'user3', // 박민수
      chatRoomId: 'chat5',
      status: InterestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  static User getUserById(String uid) {
    return users.firstWhere((user) => user.uid == uid, orElse: () => users[0]);
  }

  static List<Equipment> getEquipmentByOwnerId(String ownerId) {
    return equipment.where((eq) => eq.ownerId == ownerId).toList();
  }

  static List<Interest> getInterestsByJobId(String jobId) {
    return interests.where((interest) => interest.jobId == jobId).toList();
  }

  static List<Interest> getInterestsByUserId(String userId) {
    return interests.where((interest) => interest.userId == userId).toList();
  }

  static final List<ChatRoom> chatRooms = [
    ChatRoom(
      chatRoomId: 'chat1',
      jobId: 'job1',
      requesterId: 'user3',
      providerId: 'user1',
      quotationSent: true,
      quotationId: 'quote1',
      status: ChatRoomStatus.active,
      expiresAt: DateTime.now().add(const Duration(days: 5)),
      lastMessageAt: DateTime.now().subtract(const Duration(minutes: 30)),
      lastMessage: '견적서를 확인해주세요',
      createdAt: DateTime.now().subtract(const Duration(hours: 10)),
    ),
    ChatRoom(
      chatRoomId: 'chat2',
      jobId: 'job2',
      requesterId: 'user1',
      providerId: 'user2',
      quotationSent: false,
      status: ChatRoomStatus.active,
      expiresAt: DateTime.now().add(const Duration(days: 6)),
      lastMessageAt: DateTime.now().subtract(const Duration(hours: 2)),
      lastMessage: '작업 가능합니다. 견적 보내드릴게요',
      createdAt: DateTime.now().subtract(const Duration(hours: 18)),
    ),
    ChatRoom(
      chatRoomId: 'chat3',
      jobId: 'job3',
      requesterId: 'user3',
      providerId: 'user2',
      quotationSent: false,
      status: ChatRoomStatus.active,
      expiresAt: DateTime.now().add(const Duration(days: 3)),
      lastMessageAt: DateTime.now().subtract(const Duration(hours: 5)),
      lastMessage: '드론 방제 경험 많습니다',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    // user3이 파트너스 역할로 참여하는 채팅 (테스트용)
    ChatRoom(
      chatRoomId: 'chat4',
      jobId: 'job4',
      requesterId: 'user2',
      providerId: 'user3',
      quotationSent: false,
      status: ChatRoomStatus.active,
      expiresAt: DateTime.now().add(const Duration(days: 4)),
      lastMessageAt: DateTime.now().subtract(const Duration(hours: 1)),
      lastMessage: '수확 작업 가능합니다',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  static final List<Message> messages = [
    Message(
      messageId: 'msg1',
      chatRoomId: 'chat1',
      senderId: 'user1',
      receiverId: 'user3',
      type: MessageType.text,
      text: '안녕하세요. 경운 작업 가능합니다.',
      createdAt: DateTime.now().subtract(const Duration(hours: 10)),
    ),
    Message(
      messageId: 'msg2',
      chatRoomId: 'chat1',
      senderId: 'user3',
      receiverId: 'user1',
      type: MessageType.text,
      text: '네 감사합니다. 견적 부탁드립니다',
      createdAt: DateTime.now().subtract(const Duration(hours: 9)),
    ),
    Message(
      messageId: 'msg3',
      chatRoomId: 'chat1',
      senderId: 'user1',
      receiverId: 'user3',
      type: MessageType.quotation,
      quotationId: 'quote1',
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  static final List<Quotation> quotations = [
    Quotation(
      quotationId: 'quote1',
      chatRoomId: 'chat1',
      jobId: 'job1',
      providerId: 'user1',
      proposedAmount: 480000,
      availableDates: QuotationDates(
        startDate: DateTime.now().add(const Duration(days: 3)),
        endDate: DateTime.now().add(const Duration(days: 5)),
      ),
      workPlan: '논 5,000평 경운 작업 진행하겠습니다.\n\n'
          '- 트랙터(TYM T2540) 활용하여 작업\n'
          '- 물 빠짐 고려한 작업 순서 계획\n'
          '- 2일 소요 예상 (날씨 양호 시)',
      equipmentIds: ['eq1'],
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  static ChatRoom? getChatRoomById(String chatRoomId) {
    try {
      return chatRooms.firstWhere((room) => room.chatRoomId == chatRoomId);
    } catch (e) {
      return null;
    }
  }

  static List<Message> getMessagesByChatRoomId(String chatRoomId) {
    return messages.where((msg) => msg.chatRoomId == chatRoomId).toList();
  }

  static Quotation? getQuotationById(String quotationId) {
    try {
      return quotations.firstWhere((q) => q.quotationId == quotationId);
    } catch (e) {
      return null;
    }
  }

  static Equipment? getEquipmentById(String equipmentId) {
    try {
      return equipment.firstWhere((eq) => eq.equipmentId == equipmentId);
    } catch (e) {
      return null;
    }
  }

  // WorkLog 데이터 (job4 - 진행중인 작업)
  static final List<WorkLog> workLogs = [
    // 작업 착수 - 20%
    WorkLog(
      logId: 'log1',
      jobId: 'job4',
      chatRoomId: 'chat4',
      authorId: 'user3', // 박민수 (현재 파트너)
      content: '작업을 시작했습니다. 콤바인 점검 완료 후 첫 구역 수확 진행 중입니다.',
      imageUrls: [],
      progressRate: 20,
      isSystemLog: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    // 중간 진척 - 50%
    WorkLog(
      logId: 'log2',
      jobId: 'job4',
      chatRoomId: 'chat4',
      authorId: 'user3', // 박민수
      content: '전체 작업의 절반 완료했습니다. 날씨가 좋아 순조롭게 진행되고 있습니다.',
      imageUrls: [],
      progressRate: 50,
      isSystemLog: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
    ),
    // 거의 완료 - 80%
    WorkLog(
      logId: 'log3',
      jobId: 'job4',
      chatRoomId: 'chat4',
      authorId: 'user3', // 박민수
      content: '마지막 구역 수확 중입니다. 예상보다 빨리 진행되어 오늘 중 완료 가능할 것 같습니다.',
      imageUrls: [],
      progressRate: 80,
      isSystemLog: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    // 작업 완료 - 100%
    WorkLog(
      logId: 'log4',
      jobId: 'job4',
      chatRoomId: 'chat4',
      authorId: 'user3', // 박민수
      content: '수확 작업 완료했습니다. 장비 정리 후 현장 정리까지 마무리했습니다.',
      imageUrls: [],
      progressRate: 100,
      isSystemLog: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    // job5 작업 완료 - 100%
    WorkLog(
      logId: 'log5',
      jobId: 'job5',
      chatRoomId: 'chat5',
      authorId: 'user2', // 파트너스
      content: '논 경운 작업 완료했습니다. 깔끔하게 정리했습니다.',
      imageUrls: [],
      progressRate: 100,
      isSystemLog: false,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
  ];

  static List<WorkLog> getWorkLogsByJobId(String jobId) {
    return workLogs.where((log) => log.jobId == jobId).toList();
  }
}
