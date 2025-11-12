/// 사용자 모델
/// Wireframe 단계: 최소 정보만 포함
class User {
  final String id;
  final String name;
  final String role; // 'farm' or 'partner'
  final double rating;
  final int completedCount;
  final DateTime joinedAt;

  const User({
    required this.id,
    required this.name,
    required this.role,
    required this.rating,
    required this.completedCount,
    required this.joinedAt,
  });

  /// 역할 라벨 (한글)
  String get roleLabel {
    switch (role) {
      case 'farm':
        return '농가';
      case 'partner':
        return '파트너';
      default:
        return '사용자';
    }
  }
}
