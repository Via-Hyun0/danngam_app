class User {
  final String uid;
  final String displayName;
  final String? profileImageUrl;
  final String region;

  // 통계
  final double rating;
  final int completedJobsAsRequester;
  final int completedJobsAsProvider;
  final int totalReviews;

  // 파트너스
  final bool hasEquipment;

  final DateTime createdAt;

  User({
    required this.uid,
    required this.displayName,
    this.profileImageUrl,
    required this.region,
    this.rating = 0.0,
    this.completedJobsAsRequester = 0,
    this.completedJobsAsProvider = 0,
    this.totalReviews = 0,
    this.hasEquipment = false,
    required this.createdAt,
  });
}
