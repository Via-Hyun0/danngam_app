import 'package:danngam_app/shared/models/job.dart';

/// 더미 데이터
/// Wireframe 단계에서 사용
class DummyData {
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
}
