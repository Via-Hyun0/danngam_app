import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/chat_room.dart';
import 'package:danngam_app/shared/models/application.dart';
import 'package:danngam_app/shared/models/message.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/work.dart';
import 'package:danngam_app/shared/models/work_log.dart';
import 'package:danngam_app/shared/models/notification.dart';

/// 더미 데이터
/// Wireframe 단계에서 사용
class DummyData {
  /// 현재 로그인한 사용자 (더미)
  static final User dummyCurrentUser = User(
    id: 'user1',
    name: '김농가',
    role: 'farm', // 'farm' or 'partner'
    rating: 4.8,
    completedCount: 23,
    joinedAt: DateTime(2024, 3, 15),
  );

  /// 현재 사용자 보유 장비 (더미)
  static final List<Equipment> dummyUserEquipment = [
    Equipment(
      name: '트랙터',
      manufacturer: '존디어',
      model: '6M Series',
      year: 2020,
      status: '점검 완료',
      lastWork: '2025.11.03 "경운 작업"',
      isPrimary: true,
    ),
    Equipment(
      name: '로터베이터',
      manufacturer: '쿠보타',
      model: 'RT-150',
      year: 2019,
      status: '점검 완료',
      lastWork: '2025.10.28 "정지 작업"',
    ),
    Equipment(
      name: '콤바인',
      manufacturer: 'LS엠트론',
      model: 'XR7',
      year: 2021,
      status: '점검 필요',
      lastWork: '2025.10.15 "벼 수확"',
    ),
  ];

  /// 더미 작업 이력 (Work)
  /// 진행중 및 완료된 계약 작업 목록
  static const List<Work> dummyWorks = [
    Work(
      id: 'w1',
      jobId: 'j1',
      role: 'partner',
      status: 'today',
      title: '벼 수확 작업',
      location: '전북 익산시 삼기면',
      dateRange: '2024.11.07 - 11.09',
      partnerName: '행복농장 김농부',
      hourlyRate: 35,
      totalHours: 0,
      progress: 0,
      logCount: 0,
      totalCost: 0,
    ),
    Work(
      id: 'w2',
      jobId: 'j2',
      role: 'farm',
      status: 'in-progress',
      title: '과수원 방제 작업',
      location: '전북 정읍시 산외면',
      dateRange: '2024.11.05 - 11.08',
      partnerName: '김파트너',
      hourlyRate: 40,
      totalHours: 12.5,
      progress: 65,
      logCount: 3,
      totalCost: 500,
    ),
    Work(
      id: 'w3',
      jobId: 'j3',
      role: 'partner',
      status: 'scheduled',
      title: '경운 정지 작업',
      location: '전북 전주시 덕진구',
      dateRange: '2024.11.11 - 11.12',
      partnerName: '풍년농장 이농부',
      hourlyRate: 45,
      totalHours: 0,
      progress: 0,
      logCount: 0,
      totalCost: 0,
    ),
    Work(
      id: 'w4',
      jobId: 'j4',
      role: 'partner',
      status: 'in-progress',
      title: '감자 수확 작업',
      location: '전북 김제시 백산면',
      dateRange: '2024.11.06 - 11.09',
      partnerName: '청년농장 박농부',
      hourlyRate: 38,
      totalHours: 8.0,
      progress: 40,
      logCount: 2,
      totalCost: 304,
    ),
    Work(
      id: 'w5',
      jobId: 'j5',
      role: 'farm',
      status: 'inspection',
      title: '논 써레질 작업',
      location: '전북 부안군 백산면',
      dateRange: '2024.11.03 - 11.05',
      partnerName: '최파트너',
      hourlyRate: 42,
      totalHours: 15.0,
      progress: 100,
      logCount: 3,
      totalCost: 630,
    ),
    Work(
      id: 'w6',
      jobId: 'j6',
      role: 'partner',
      status: 'completed',
      title: '트랙터 로터리 작업',
      location: '전북 전주시 완산구',
      dateRange: '2024.10.25 - 10.27',
      partnerName: '푸른들농장 이농부',
      hourlyRate: 35,
      totalHours: 24.0,
      progress: 100,
      logCount: 4,
      totalCost: 840,
    ),
    Work(
      id: 'w7',
      jobId: 'j7',
      role: 'farm',
      status: 'completed',
      title: '밭 갈이 및 정리',
      location: '전북 김제시',
      dateRange: '2024.10.20 - 10.22',
      partnerName: '박파트너',
      hourlyRate: 40,
      totalHours: 18.0,
      progress: 100,
      logCount: 3,
      totalCost: 720,
    ),
    Work(
      id: 'w8',
      jobId: 'j8',
      role: 'partner',
      status: 'completed',
      title: '콩 파종 작업',
      location: '전북 정읍시',
      dateRange: '2024.10.15 - 10.16',
      partnerName: '햇살농장 최농부',
      hourlyRate: 38,
      totalHours: 12.0,
      progress: 100,
      logCount: 2,
      totalCost: 456,
    ),
  ];

  /// 더미 작업 목록 (15개)
  /// 6개 카테고리: 경운·정지, 파종·이식, 방제·시비, 재배·관리, 수확·운반, 기타 지원
  static final List<Job> dummyJobs = [
    // 경운·정지 (3개)
    Job(
      id: 'job1',
      category: '경운·정지',
      title: '트랙터 로터리 작업',
      farmName: '푸른들농장',
      location: '전북 전주시 완산구',
      date: '11.10~11.12',
      time: '약 8시간',
      price: '35만원',
      distance: 3.2,
      area: 1.5,
      equipment: '트랙터',
      description: '트랙터를 이용한 밭 경운 작업입니다. 로터리 작업이 포함되며 평탄 작업까지 진행합니다.',
      status: 'pending',
    ),
    Job(
      id: 'job2',
      category: '경운·정지',
      title: '논 정지 작업',
      farmName: '황금벌농장',
      location: '전북 익산시 삼기면',
      date: '11.15',
      time: '4시간',
      price: '20만원',
      distance: 12.5,
      area: 2.3,
      equipment: '트랙터',
      description: '논 모내기 준비를 위한 정지 작업입니다. 트랙터로 평탄화 작업을 진행합니다.',
      status: 'pending',
    ),
    Job(
      id: 'job3',
      category: '경운·정지',
      title: '밭 갈이 및 정리',
      farmName: '새벽이슬농장',
      location: '전북 김제시',
      date: '11.20~11.22',
      time: '약 12시간',
      price: '시급 4만원',
      distance: 18.7,
      area: 3.5,
      equipment: '트랙터',
      description: '파종 전 밭 갈이 및 정리 작업입니다. 돌 제거 및 두둑 만들기가 포함됩니다.',
      status: 'pending',
    ),

    // 파종·이식 (3개)
    Job(
      id: 'job4',
      category: '파종·이식',
      title: '콩 파종 작업',
      farmName: '햇살농장',
      location: '전북 정읍시',
      date: '11.13',
      time: '6시간',
      price: '25만원',
      distance: 22.1,
      area: 1.8,
      equipment: '파종기',
      description: '파종기를 이용한 콩 파종 작업입니다. 간격 조정 및 복토 작업이 포함됩니다.',
      status: 'pending',
    ),
    Job(
      id: 'job5',
      category: '파종·이식',
      title: '양파 묘 이식',
      farmName: '행복농원',
      location: '전북 전주시 덕진구',
      date: '11.14~11.16',
      time: '약 10시간',
      price: '일급 12만원',
      distance: 5.8,
      area: 2.0,
      equipment: '이앙기',
      description: '이앙기를 이용한 양파 모종 이식 작업입니다. 정식 간격 조정이 가능합니다.',
      status: 'pending',
    ),
    Job(
      id: 'job6',
      category: '파종·이식',
      title: '벼 모내기 대행',
      farmName: '평야농장',
      location: '전북 김제시 만경읍',
      date: '11.18',
      time: '8시간',
      price: '40만원',
      distance: 25.3,
      area: 3.2,
      equipment: '이앙기',
      description: '이앙기를 이용한 벼 모내기 작업입니다. 3~4포기씩 정식 작업을 진행합니다.',
      status: 'pending',
    ),

    // 방제·시비 (2개)
    Job(
      id: 'job7',
      category: '방제·시비',
      title: '드론 방제 작업',
      farmName: '청정농장',
      location: '전북 완주군',
      date: '11.11',
      time: '3시간',
      price: '30만원',
      distance: 8.4,
      area: 2.5,
      equipment: '드론',
      description: '드론을 이용한 밭 농약 방제 작업입니다. 병충해 예방을 위한 살포 작업입니다.',
      status: 'pending',
    ),
    Job(
      id: 'job8',
      category: '방제·시비',
      title: '과수원 병해충 방제',
      farmName: '사과나무농원',
      location: '전북 전주시 완산구',
      date: '11.17~11.18',
      time: '약 6시간',
      price: '시급 3.5만원',
      distance: 4.2,
      area: 1.6,
      equipment: '분무기',
      description: '분무기를 이용한 사과나무 병해충 방제 작업입니다. 친환경 농약을 사용합니다.',
      status: 'pending',
    ),

    // 재배·관리 (2개)
    Job(
      id: 'job9',
      category: '재배·관리',
      title: '제초 작업',
      farmName: '자연농장',
      location: '전북 익산시',
      date: '11.19',
      time: '5시간',
      price: '18만원',
      distance: 14.6,
      area: 1.2,
      equipment: '제초기',
      description: '제초기를 이용한 밭 잡초 제거 작업입니다. 작물 주변 세심한 작업이 필요합니다.',
      status: 'pending',
    ),
    Job(
      id: 'job10',
      category: '재배·관리',
      title: '포도 가지치기',
      farmName: '포도향농원',
      location: '전북 정읍시',
      date: '11.21~11.23',
      time: '약 9시간',
      price: '일급 10만원',
      distance: 19.8,
      area: 2.8,
      equipment: '전지가위',
      description: '포도나무 동계 전정 작업입니다. 불필요한 가지를 제거하고 수형을 정리합니다.',
      status: 'pending',
    ),

    // 수확·운반 (3개)
    Job(
      id: 'job11',
      category: '수확·운반',
      title: '콤바인 벼 수확',
      farmName: '황금들녘',
      location: '전북 김제시',
      date: '11.12~11.14',
      time: '약 15시간',
      price: '면적당 25만원/ha',
      distance: 23.5,
      area: 4.5,
      equipment: '콤바인',
      description: '콤바인을 이용한 벼 수확 작업입니다. 탈곡 및 포장 작업이 동시에 진행됩니다.',
      status: 'pending',
    ),
    Job(
      id: 'job12',
      category: '수확·운반',
      title: '감자 수확 및 운반',
      farmName: '대지농장',
      location: '전북 완주군',
      date: '11.16',
      time: '7시간',
      price: '35만원',
      distance: 11.2,
      area: 2.7,
      equipment: '수확기',
      description: '감자 수확기를 이용한 수확 및 운반 작업입니다. 손상 최소화를 위한 세심한 작업이 필요합니다.',
      status: 'pending',
    ),
    Job(
      id: 'job13',
      category: '수확·운반',
      title: '배추 수확 작업',
      farmName: '풍년농장',
      location: '전북 전주시 덕진구',
      date: '11.20',
      time: '6시간',
      price: '28만원',
      distance: 6.9,
      area: 3.0,
      equipment: '수확기',
      description: '배추 수확 작업입니다. 밭에서 직접 수확하여 상자에 담는 작업을 진행합니다.',
      status: 'pending',
    ),

    // 기타 지원 (2개)
    Job(
      id: 'job14',
      category: '기타 지원',
      title: '농기계 점검 및 수리',
      farmName: '미래농장',
      location: '전북 익산시',
      date: '11.15',
      time: '4시간',
      price: '20만원',
      distance: 15.1,
      area: 0.5,
      equipment: '공구세트',
      description: '농기계 정기 점검 및 간단한 수리 작업입니다. 트랙터, 이앙기 등의 점검이 포함됩니다.',
      status: 'pending',
    ),
    Job(
      id: 'job15',
      category: '기타 지원',
      title: '비닐하우스 설치',
      farmName: '온실농원',
      location: '전북 정읍시',
      date: '11.22~11.24',
      time: '약 20시간',
      price: '일급 15만원',
      distance: 27.4,
      area: 1.0,
      equipment: '설치도구',
      description: '비닐하우스 골조 설치 및 비닐 씌우기 작업입니다. 팀 작업으로 진행됩니다.',
      status: 'pending',
    ),
  ];

  /// 카테고리 목록
  static const List<String> categories = [
    '전체',
    '경운·정지',
    '파종·이식',
    '방제·시비',
    '재배·관리',
    '수확·운반',
    '기타 지원',
  ];

  /// 카테고리별 작업 필터링
  static List<Job> getJobsByCategory(String category) {
    if (category == '전체') {
      return dummyJobs;
    }
    return dummyJobs.where((job) => job.category == category).toList();
  }

  /// 정렬 옵션
  static const List<String> sortOptions = [
    '최신순',
    '거리순',
    '단가순',
    '마감 임박',
  ];

  /// 정렬된 작업 목록
  static List<Job> getSortedJobs(List<Job> jobs, String sortOption) {
    final List<Job> sorted = List.from(jobs);

    switch (sortOption) {
      case '거리순':
        sorted.sort((a, b) => a.distance.compareTo(b.distance));
        break;
      case '단가순':
        // 간단히 price 문자열 비교 (실제로는 숫자 파싱 필요)
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case '마감 임박':
        sorted.sort((a, b) => a.date.compareTo(b.date));
        break;
      case '최신순':
      default:
        // 기본 순서 유지
        break;
    }

    return sorted;
  }

  // ==================== 채팅 관련 더미 데이터 ====================

  /// 더미 채팅방 목록 (12개)
  /// role: farm (농가), partner (파트너)
  /// status: pending (대기), in-progress (진행중), completed (완료), canceled (취소)
  static final List<ChatRoom> dummyChatRooms = [
    // pending - 농가 (신청 검토 필요)
    ChatRoom(
      id: 'chat1',
      jobId: 'job1',
      jobTitle: '트랙터 로터리 작업',
      status: 'pending',
      role: 'farm',
      categoryIcon: 'agriculture',
      location: '전북 전주시 완산구',
      workPeriod: '11.14~11.16',
      lastMessage: '신청이 들어왔습니다',
      lastMessageTime: '5분 전',
      unread: true,
      applicantCount: 3,
    ),
    ChatRoom(
      id: 'chat2',
      jobId: 'job7',
      jobTitle: '드론 방제 작업',
      status: 'pending',
      role: 'farm',
      categoryIcon: 'pest_control',
      location: '전북 완주군',
      workPeriod: '11.12~11.13',
      lastMessage: '신청이 들어왔습니다',
      lastMessageTime: '1시간 전',
      unread: true,
      applicantCount: 2,
    ),

    // in-progress - 농가
    ChatRoom(
      id: 'chat3',
      jobId: 'job4',
      jobTitle: '콩 파종 작업',
      status: 'in-progress',
      role: 'farm',
      categoryIcon: 'grass',
      location: '전북 정읍시',
      workPeriod: '11.10~11.12',
      lastMessage: '오늘 작업 시작하겠습니다',
      lastMessageTime: '2시간 전',
      unread: false,
      applicantCount: null,
    ),
    ChatRoom(
      id: 'chat4',
      jobId: 'job11',
      jobTitle: '콤바인 벼 수확',
      status: 'in-progress',
      role: 'farm',
      categoryIcon: 'local_shipping',
      location: '전북 김제시',
      workPeriod: '11.13~11.15',
      lastMessage: '진행 상황 공유드립니다',
      lastMessageTime: '30분 전',
      unread: true,
      applicantCount: null,
    ),

    // completed - 농가
    ChatRoom(
      id: 'chat5',
      jobId: 'job9',
      jobTitle: '제초 작업',
      status: 'completed',
      role: 'farm',
      categoryIcon: 'yard',
      location: '전북 익산시',
      workPeriod: '11.05~11.06',
      lastMessage: '작업 완료했습니다. 감사합니다',
      lastMessageTime: '1일 전',
      unread: false,
      applicantCount: null,
    ),

    // in-progress - 파트너
    ChatRoom(
      id: 'chat6',
      jobId: 'job5',
      jobTitle: '양파 묘 이식',
      status: 'in-progress',
      role: 'partner',
      categoryIcon: 'grass',
      location: '전북 전주시 덕진구',
      workPeriod: '11.11~11.12',
      lastMessage: '내일 오전 8시에 시작하겠습니다',
      lastMessageTime: '3시간 전',
      unread: false,
      applicantCount: null,
    ),
    ChatRoom(
      id: 'chat7',
      jobId: 'job8',
      jobTitle: '과수원 병해충 방제',
      status: 'in-progress',
      role: 'partner',
      categoryIcon: 'pest_control',
      location: '전북 전주시 완산구',
      workPeriod: '11.09~11.11',
      lastMessage: '작업 일지 업로드했습니다',
      lastMessageTime: '1시간 전',
      unread: true,
      applicantCount: null,
    ),

    // completed - 파트너
    ChatRoom(
      id: 'chat8',
      jobId: 'job2',
      jobTitle: '논 정지 작업',
      status: 'completed',
      role: 'partner',
      categoryIcon: 'agriculture',
      location: '전북 익산시 삼기면',
      workPeriod: '11.03~11.04',
      lastMessage: '평가 남겨주셔서 감사합니다',
      lastMessageTime: '2일 전',
      unread: false,
      applicantCount: null,
    ),

    // pending - 파트너 (신청 후 대기)
    ChatRoom(
      id: 'chat9',
      jobId: 'job12',
      jobTitle: '감자 수확 및 운반',
      status: 'pending',
      role: 'partner',
      categoryIcon: 'local_shipping',
      location: '전북 완주군',
      workPeriod: '11.15~11.17',
      lastMessage: '신청 완료했습니다',
      lastMessageTime: '4시간 전',
      unread: false,
      applicantCount: null,
    ),
    ChatRoom(
      id: 'chat10',
      jobId: 'job14',
      jobTitle: '농기계 점검 및 수리',
      status: 'pending',
      role: 'partner',
      categoryIcon: 'construction',
      location: '전북 익산시',
      workPeriod: '11.18~11.19',
      lastMessage: '확인 부탁드립니다',
      lastMessageTime: '6시간 전',
      unread: false,
      applicantCount: null,
    ),

    // canceled - 농가
    ChatRoom(
      id: 'chat11',
      jobId: 'job10',
      jobTitle: '포도 가지치기',
      status: 'canceled',
      role: 'farm',
      categoryIcon: 'yard',
      location: '전북 정읍시',
      workPeriod: '11.07~11.08',
      lastMessage: '죄송합니다. 일정 변경으로 취소합니다',
      lastMessageTime: '3일 전',
      unread: false,
      applicantCount: null,
    ),

    // in-progress - 농가 (안 읽음)
    ChatRoom(
      id: 'chat12',
      jobId: 'job13',
      jobTitle: '배추 수확 작업',
      status: 'in-progress',
      role: 'farm',
      categoryIcon: 'local_shipping',
      location: '전북 전주시 덕진구',
      workPeriod: '11.14~11.15',
      lastMessage: '작업 준비 완료했습니다',
      lastMessageTime: '10분 전',
      unread: true,
      applicantCount: null,
    ),
  ];

  /// 더미 신청 목록 (8개)
  static final List<Application> dummyApplications = [
    // chat1 (트랙터 로터리 작업)
    Application(
      id: 'app1',
      jobId: 'job1',
      partnerId: 'partner1',
      partnerName: '김철수',
      rating: 4.8,
      completedCount: 127,
      distance: 2.3,
      equipment: [
        Equipment(
          name: '트랙터',
          manufacturer: '존디어',
          model: '6M Series',
          year: 2020,
          status: '점검 완료',
          lastWork: '2025.11.01 "경운 작업"',
        ),
        Equipment(
          name: '로터베이터',
          manufacturer: '쿠보타',
          model: 'RT-150',
          year: 2019,
          status: '점검 완료',
          lastWork: '2025.10.25 "정지 작업"',
        ),
      ],
      message: '안녕하세요. 트랙터 작업 경험이 많습니다. 정확하고 빠르게 작업하겠습니다.',
      reviewSnippets: [
        '작업이 꼼꼼하고 정확해요',
        '시간 약속을 잘 지키십니다',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 10, 9, 30),
    ),
    Application(
      id: 'app2',
      jobId: 'job1',
      partnerId: 'partner2',
      partnerName: '이영희',
      rating: 4.6,
      completedCount: 89,
      distance: 5.1,
      equipment: [
        Equipment(
          name: '트랙터',
          manufacturer: 'LS엠트론',
          model: 'R75',
          year: 2021,
          status: '점검 완료',
          lastWork: '2025.10.28 "로터리 작업"',
        ),
      ],
      message: '로터리 작업 전문으로 하고 있습니다.',
      reviewSnippets: [
        '일처리가 빠르고 확실해요',
        '친절하고 믿음직합니다',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 10, 10, 15),
    ),
    Application(
      id: 'app3',
      jobId: 'job1',
      partnerId: 'partner3',
      partnerName: '박민수',
      rating: 4.9,
      completedCount: 203,
      distance: 3.8,
      equipment: [
        Equipment(
          name: '트랙터',
          manufacturer: '존디어',
          model: '5E Series',
          year: 2018,
          status: '점검 완료',
          lastWork: '2025.10.20 "경운 작업"',
        ),
      ],
      message: '20년 경력의 트랙터 전문가입니다. 믿고 맡겨주세요.',
      reviewSnippets: [
        '최고의 전문가입니다',
        '작업 후 정리까지 깔끔하게',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 10, 11, 0),
    ),

    // chat2 (드론 방제 작업)
    Application(
      id: 'app4',
      jobId: 'job7',
      partnerId: 'partner4',
      partnerName: '최드론',
      rating: 4.7,
      completedCount: 156,
      distance: 6.2,
      equipment: [
        Equipment(
          name: '농업용 드론',
          manufacturer: 'DJI',
          model: 'Agras T30',
          year: 2022,
          status: '점검 완료',
          lastWork: '2025.11.05 "방제 작업"',
        ),
      ],
      message: '드론 방제 자격증 보유하고 있습니다. 정밀 방제 가능합니다.',
      reviewSnippets: [
        '드론 실력이 뛰어납니다',
        '효과가 확실해요',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 9, 14, 20),
    ),
    Application(
      id: 'app5',
      jobId: 'job7',
      partnerId: 'partner5',
      partnerName: '정하늘',
      rating: 4.5,
      completedCount: 78,
      distance: 7.8,
      equipment: [
        Equipment(
          name: '농업용 드론',
          manufacturer: 'XAG',
          model: 'P40',
          year: 2021,
          status: '점검 완료',
          lastWork: '2025.11.02 "방제 작업"',
        ),
      ],
      message: '방제 경험 3년차입니다.',
      reviewSnippets: [
        '시간 약속 잘 지킴',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 9, 15, 45),
    ),

    // 기타 신청 (jobId별)
    Application(
      id: 'app6',
      jobId: 'job12',
      partnerId: 'partner6',
      partnerName: '강수확',
      rating: 4.6,
      completedCount: 92,
      distance: 9.5,
      equipment: [
        Equipment(
          name: '굴삭기',
          manufacturer: '현대',
          model: 'HX140',
          year: 2020,
          status: '점검 완료',
          lastWork: '2025.10.18 "수확 작업"',
        ),
      ],
      message: '감자 수확 전문입니다.',
      reviewSnippets: [
        '작업이 빠르고 깔끔합니다',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 8, 10, 30),
    ),
    Application(
      id: 'app7',
      jobId: 'job14',
      partnerId: 'partner7',
      partnerName: '임정비',
      rating: 4.8,
      completedCount: 134,
      distance: 12.3,
      equipment: [
        Equipment(
          name: '정비 공구 세트',
          manufacturer: 'Stanley',
          model: 'Professional',
          year: 2021,
          status: '점검 완료',
          lastWork: '2025.11.01 "정비 작업"',
        ),
      ],
      message: '농기계 수리 자격증 보유, 10년 경력입니다.',
      reviewSnippets: [
        '정비 실력 최고',
        '가격도 합리적이에요',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 7, 16, 20),
    ),
    Application(
      id: 'app8',
      jobId: 'job5',
      partnerId: 'partner8',
      partnerName: '윤이식',
      rating: 4.7,
      completedCount: 110,
      distance: 4.5,
      equipment: [
        Equipment(
          name: '이식기',
          manufacturer: '쿠보타',
          model: 'NSP-8',
          year: 2020,
          status: '점검 완료',
          lastWork: '2025.10.22 "이식 작업"',
        ),
      ],
      message: '양파 이식 경험 많습니다.',
      reviewSnippets: [
        '꼼꼼하고 정확합니다',
      ],
      status: 'pending', // Phase 2: 대기중
      createdAt: DateTime(2025, 11, 6, 13, 50),
    ),
  ];

  /// 더미 메시지 목록 (25개)
  static final List<Message> dummyMessages = [
    // chat3 (콩 파종 작업 - 진행중, 농가)
    Message(
      id: 'msg1',
      chatRoomId: 'chat3',
      senderId: 'partner1',
      senderName: '김철수',
      content: '안녕하세요. 작업에 관심 있어서 신청합니다.',
      timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
      isMine: false,
    ),
    Message(
      id: 'msg2',
      chatRoomId: 'chat3',
      senderId: 'farm1',
      senderName: '푸른들농장',
      content: '안녕하세요. 장비는 어떤 것들을 보유하고 계신가요?',
      timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 2)),
      isMine: true,
    ),
    Message(
      id: 'msg3',
      chatRoomId: 'chat3',
      senderId: 'partner1',
      senderName: '김철수',
      content: '파종기와 트랙터 보유하고 있습니다. 콩 파종 경험도 많습니다.',
      timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 1)),
      isMine: false,
    ),
    Message(
      id: 'msg4',
      chatRoomId: 'chat3',
      senderId: 'system',
      senderName: 'System',
      content: '김철수 님이 선택되었습니다',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 10)),
      isMine: false,
      type: MessageType.system,
    ),
    Message(
      id: 'msg5',
      chatRoomId: 'chat3',
      senderId: 'partner1',
      senderName: '김철수',
      content: '오늘 작업 시작하겠습니다',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isMine: false,
    ),

    // chat4 (콤바인 벼 수확 - 진행중, 농가)
    Message(
      id: 'msg6',
      chatRoomId: 'chat4',
      senderId: 'partner2',
      senderName: '이영희',
      content: '벼 수확 작업 신청합니다',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isMine: false,
    ),
    Message(
      id: 'msg7',
      chatRoomId: 'chat4',
      senderId: 'farm2',
      senderName: '황금들녘',
      content: '콤바인 작업 경험이 얼마나 되시나요?',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isMine: true,
    ),
    Message(
      id: 'msg8',
      chatRoomId: 'chat4',
      senderId: 'partner2',
      senderName: '이영희',
      content: '5년 정도 했습니다. 완료 건수는 89건입니다.',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isMine: false,
    ),
    Message(
      id: 'msg9',
      chatRoomId: 'chat4',
      senderId: 'system',
      senderName: 'System',
      content: '이영희 님이 선택되었습니다',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isMine: false,
      type: MessageType.system,
    ),
    Message(
      id: 'msg10',
      chatRoomId: 'chat4',
      senderId: 'partner2',
      senderName: '이영희',
      content: '진행 상황 공유드립니다',
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      isMine: false,
    ),

    // chat5 (제초 작업 - 완료, 농가)
    Message(
      id: 'msg11',
      chatRoomId: 'chat5',
      senderId: 'partner3',
      senderName: '박민수',
      content: '제초 작업 신청합니다',
      timestamp: DateTime.now().subtract(const Duration(days: 5)),
      isMine: false,
    ),
    Message(
      id: 'msg12',
      chatRoomId: 'chat5',
      senderId: 'system',
      senderName: 'System',
      content: '박민수 님이 선택되었습니다',
      timestamp: DateTime.now().subtract(const Duration(days: 4)),
      isMine: false,
      type: MessageType.system,
    ),
    Message(
      id: 'msg13',
      chatRoomId: 'chat5',
      senderId: 'partner3',
      senderName: '박민수',
      content: '작업 완료했습니다. 감사합니다',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isMine: false,
    ),
    Message(
      id: 'msg14',
      chatRoomId: 'chat5',
      senderId: 'farm3',
      senderName: '자연농장',
      content: '수고하셨습니다. 평가 남겼습니다',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isMine: true,
    ),

    // chat6 (양파 묘 이식 - 진행중, 파트너)
    Message(
      id: 'msg15',
      chatRoomId: 'chat6',
      senderId: 'partner4',
      senderName: '최드론',
      content: '이식 작업 신청합니다',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isMine: true,
    ),
    Message(
      id: 'msg16',
      chatRoomId: 'chat6',
      senderId: 'farm4',
      senderName: '행복농원',
      content: '장비 준비 상태는 어떠신가요?',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isMine: false,
    ),
    Message(
      id: 'msg17',
      chatRoomId: 'chat6',
      senderId: 'partner4',
      senderName: '최드론',
      content: '이식기 점검 완료했습니다',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isMine: true,
    ),
    Message(
      id: 'msg18',
      chatRoomId: 'chat6',
      senderId: 'system',
      senderName: 'System',
      content: '최드론 님이 선택되었습니다',
      timestamp: DateTime.now().subtract(const Duration(hours: 12)),
      isMine: false,
      type: MessageType.system,
    ),
    Message(
      id: 'msg19',
      chatRoomId: 'chat6',
      senderId: 'partner4',
      senderName: '최드론',
      content: '내일 오전 8시에 시작하겠습니다',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      isMine: true,
    ),

    // chat7 (과수원 병해충 방제 - 진행중, 파트너)
    Message(
      id: 'msg20',
      chatRoomId: 'chat7',
      senderId: 'partner5',
      senderName: '정하늘',
      content: '방제 작업 신청합니다',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isMine: true,
    ),
    Message(
      id: 'msg21',
      chatRoomId: 'chat7',
      senderId: 'system',
      senderName: 'System',
      content: '정하늘 님이 선택되었습니다',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isMine: false,
      type: MessageType.system,
    ),
    Message(
      id: 'msg22',
      chatRoomId: 'chat7',
      senderId: 'partner5',
      senderName: '정하늘',
      content: '작업 일지 업로드했습니다',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      isMine: true,
    ),

    // chat12 (배추 수확 작업 - 진행중, 농가, 안읽음)
    Message(
      id: 'msg23',
      chatRoomId: 'chat12',
      senderId: 'partner6',
      senderName: '강수확',
      content: '작업 준비 완료했습니다',
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      isMine: false,
    ),

    // chat9 (감자 수확 - 대기, 파트너)
    Message(
      id: 'msg24',
      chatRoomId: 'chat9',
      senderId: 'partner7',
      senderName: '임정비',
      content: '신청 완료했습니다',
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      isMine: true,
    ),

    // chat10 (농기계 점검 - 대기, 파트너)
    Message(
      id: 'msg25',
      chatRoomId: 'chat10',
      senderId: 'partner8',
      senderName: '윤이식',
      content: '확인 부탁드립니다',
      timestamp: DateTime.now().subtract(const Duration(hours: 6)),
      isMine: true,
    ),
  ];

  /// 역할별 채팅방 필터링
  static List<ChatRoom> getChatRoomsByRole(String? role) {
    if (role == null || role == 'all') {
      return dummyChatRooms;
    }
    return dummyChatRooms.where((room) => room.role == role).toList();
  }

  /// 안 읽음 채팅방 필터링
  static List<ChatRoom> getUnreadChatRooms(List<ChatRoom> rooms) {
    return rooms.where((room) => room.unread).toList();
  }

  /// 채팅방별 메시지 조회
  static List<Message> getMessagesForChatRoom(String chatRoomId) {
    return dummyMessages
        .where((msg) => msg.chatRoomId == chatRoomId)
        .toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  /// 작업별 신청 목록 조회
  static List<Application> getApplicationsForJob(String jobId) {
    return dummyApplications.where((app) => app.jobId == jobId).toList();
  }

  // ==================== 작업 일지 관련 더미 데이터 ====================

  /// 더미 작업 일지 목록
  static final List<WorkLog> dummyWorkLogs = [
    // w2 (과수원 방제 작업 - 진행중, 농가)
    WorkLog(
      id: 'log1',
      workId: 'w2',
      date: '2024-11-05',
      hours: 4.0,
      progressBefore: 0,
      progressAfter: 30,
      content: '1차 방제 작업 완료. 과수원 북쪽 구역 작업 진행했습니다.',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      startTime: DateTime.now().subtract(const Duration(days: 2, hours: 4)),
      endTime: DateTime.now().subtract(const Duration(days: 2)),
    ),
    WorkLog(
      id: 'log2',
      workId: 'w2',
      date: '2024-11-06',
      hours: 4.5,
      progressBefore: 30,
      progressAfter: 55,
      content: '2차 방제 작업 완료. 과수원 남쪽 구역 작업 진행했습니다.',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      startTime: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 1, minutes: 30)),
    ),
    WorkLog(
      id: 'log3',
      workId: 'w2',
      date: '2024-11-07',
      hours: 4.0,
      progressBefore: 55,
      progressAfter: 65,
      content: '3차 방제 작업 완료. 과수원 동쪽 구역 작업 진행했습니다.',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now(),
      startTime: DateTime.now().subtract(const Duration(hours: 4)),
      endTime: DateTime.now(),
    ),

    // w4 (감자 수확 작업 - 진행중, 파트너)
    WorkLog(
      id: 'log4',
      workId: 'w4',
      date: '2024-11-06',
      hours: 5.0,
      progressBefore: 0,
      progressAfter: 25,
      content: '감자 수확 시작. A구역 작업 완료했습니다.',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      startTime: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 1)),
    ),
    WorkLog(
      id: 'log5',
      workId: 'w4',
      date: '2024-11-07',
      hours: 3.0,
      progressBefore: 25,
      progressAfter: 40,
      content: 'B구역 작업 진행. 감자 상태 양호합니다.',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now(),
      startTime: DateTime.now().subtract(const Duration(hours: 3)),
      endTime: DateTime.now(),
    ),

    // w5 (논 써레질 작업 - 검수중, 농가)
    WorkLog(
      id: 'log6',
      workId: 'w5',
      date: '2024-11-03',
      hours: 5.0,
      progressBefore: 0,
      progressAfter: 35,
      content: '논 써레질 1구역 작업 완료',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      startTime: DateTime.now().subtract(const Duration(days: 4, hours: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 4)),
    ),
    WorkLog(
      id: 'log7',
      workId: 'w5',
      date: '2024-11-04',
      hours: 5.0,
      progressBefore: 35,
      progressAfter: 70,
      content: '논 써레질 2구역 작업 완료',
      photos: [],
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      startTime: DateTime.now().subtract(const Duration(days: 3, hours: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 3)),
    ),
    WorkLog(
      id: 'log8',
      workId: 'w5',
      date: '2024-11-05',
      hours: 5.0,
      progressBefore: 70,
      progressAfter: 100,
      content: '논 써레질 최종 구역 작업 완료. 전체 작업 마무리했습니다.',
      photos: [],
      isCompleted: true,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      startTime: DateTime.now().subtract(const Duration(days: 2, hours: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  /// 작업별 일지 목록 조회
  static List<WorkLog> getWorkLogsForWork(String workId) {
    return dummyWorkLogs
        .where((log) => log.workId == workId)
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  /// Work ID로 작업 조회
  static Work getWorkById(String workId) {
    return dummyWorks.firstWhere(
      (work) => work.id == workId,
      orElse: () => dummyWorks.first,
    );
  }

  /// 더미 알림 목록
  static final List<AppNotification> dummyNotifications = [
    // 작업 알림 (2개)
    AppNotification(
      id: 'noti1',
      title: '새로운 작업 요청',
      content: '논 갈이 작업 (전주시 덕진구) - 관심 표시가 등록되었습니다',
      type: NotificationType.job,
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      isRead: false,
      relatedId: 'job1',
    ),
    AppNotification(
      id: 'noti2',
      title: '작업 완료 요청',
      content: '벼 수확 작업이 완료되었습니다. 검수를 진행해주세요',
      type: NotificationType.job,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
      relatedId: 'work2',
    ),
    // 검수 알림 (2개)
    AppNotification(
      id: 'noti3',
      title: '검수 승인',
      content: '고추 정식 작업 검수가 승인되었습니다',
      type: NotificationType.inspection,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: true,
      relatedId: 'work1',
    ),
    AppNotification(
      id: 'noti4',
      title: '검수 요청',
      content: '방제 작업이 완료되어 검수를 요청합니다',
      type: NotificationType.inspection,
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      isRead: true,
      relatedId: 'work3',
    ),
    // 정산 알림 (2개)
    AppNotification(
      id: 'noti5',
      title: '정산 완료',
      content: '논 갈이 작업 대금 350,000원이 입금되었습니다',
      type: NotificationType.payment,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false,
      relatedId: 'work1',
    ),
    AppNotification(
      id: 'noti6',
      title: '정산 예정',
      content: '벼 수확 작업 대금이 3일 후 입금 예정입니다',
      type: NotificationType.payment,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
      relatedId: 'work2',
    ),
    // 시스템 알림 (2개)
    AppNotification(
      id: 'noti7',
      title: '서비스 업데이트',
      content: '새로운 기능이 추가되었습니다. 지금 확인해보세요',
      type: NotificationType.system,
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
    ),
    AppNotification(
      id: 'noti8',
      title: '공지사항',
      content: '12월 정기 점검 안내 - 12월 15일 02:00-06:00',
      type: NotificationType.system,
      timestamp: DateTime.now().subtract(const Duration(days: 5)),
      isRead: true,
    ),
  ];

  /// 읽지 않은 알림 개수 조회
  static int getUnreadNotificationCount() {
    return dummyNotifications.where((noti) => !noti.isRead).length;
  }

  /// 최신 알림순으로 정렬
  static List<AppNotification> getSortedNotifications() {
    final notifications = List<AppNotification>.from(dummyNotifications);
    notifications.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return notifications;
  }
}
