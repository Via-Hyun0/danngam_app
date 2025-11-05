import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/equipment.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:go_router/go_router.dart';

class InterestCard extends StatelessWidget {
  final Interest interest;
  final VoidCallback? onChatPressed;

  const InterestCard({
    super.key,
    required this.interest,
    this.onChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    final user = DummyData.getUserById(interest.userId);
    final userEquipment = DummyData.getEquipmentByOwnerId(interest.userId);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: User Info
            Row(
              children: [
                // Avatar
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person,
                    size: 28,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(width: 12),

                // Name & Rating
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.displayName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.grey[700], size: 14),
                          const SizedBox(width: 2),
                          Text(
                            user.rating.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '(리뷰 ${user.totalReviews})',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '경력 ${user.completedJobsAsProvider}건',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Status Badge
                if (interest.status == InterestStatus.accepted)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '채팅중',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            // Equipment
            if (userEquipment.isNotEmpty)
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: userEquipment.take(3).map((eq) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      eq.type.displayName,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[800],
                      ),
                    ),
                  );
                }).toList(),
              ),

            const SizedBox(height: 12),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      context.pushNamed(
                        'user-profile',
                        pathParameters: {'userId': interest.userId},
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('프로필 보기'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: interest.status == InterestStatus.accepted
                        ? () {
                            // Navigate to existing chat
                            if (interest.chatRoomId != null) {
                              context.pushNamed(
                                'chat-room',
                                pathParameters: {'chatRoomId': interest.chatRoomId!},
                              );
                            }
                          }
                        : onChatPressed,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      interest.status == InterestStatus.accepted ? '채팅 보기' : '채팅하기',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
