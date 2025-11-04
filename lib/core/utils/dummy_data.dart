import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/shared/models/quotation.dart';

class DummyData {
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
      status: JobStatus.open,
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
      status: JobStatus.open,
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
      status: JobStatus.open,
      interestCount: 2,
      chatCount: 1,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  static User getUserById(String uid) {
    return users.firstWhere((user) => user.uid == uid, orElse: () => users[0]);
  }

  static List<Equipment> getEquipmentByOwnerId(String ownerId) {
    return equipment.where((eq) => eq.ownerId == ownerId).toList();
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
}
