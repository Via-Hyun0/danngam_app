class Review {
  final String reviewId;
  final String jobId;
  final String chatRoomId;
  final String reviewerId;
  final String revieweeId;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  Review({
    required this.reviewId,
    required this.jobId,
    required this.chatRoomId,
    required this.reviewerId,
    required this.revieweeId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });
}
