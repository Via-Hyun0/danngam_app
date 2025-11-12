/// 리뷰 (평가) 모델
/// Wireframe 단계: 작업 완료 후 평가 정보
class Review {
  final String id;
  final String workId; // 작업 ID
  final String reviewerId; // 평가자 ID
  final String revieweeId; // 피평가자 ID
  final int rating; // 별점 (1-5)
  final String comment; // 한 줄 평가
  final List<String> tags; // 선택한 태그들
  final DateTime createdAt;

  const Review({
    required this.id,
    required this.workId,
    required this.reviewerId,
    required this.revieweeId,
    required this.rating,
    required this.comment,
    this.tags = const [],
    required this.createdAt,
  });
}
