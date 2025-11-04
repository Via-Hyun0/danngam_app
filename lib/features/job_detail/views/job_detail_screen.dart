import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';

class JobDetailScreen extends StatelessWidget {
  final String jobId;

  const JobDetailScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    // Find job from dummy data
    final job = DummyData.jobs.firstWhere(
      (j) => j.jobId == jobId,
      orElse: () => DummyData.jobs[0],
    );

    // Get requester info
    final requester = DummyData.getUserById(job.requesterId);

    final currencyFormat = NumberFormat('#,###');
    final fullDateFormat = DateFormat('yyyy년 M월 d일');

    return Scaffold(
      appBar: AppBar(
        title: const Text('작업 상세'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Show menu (share, report)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('메뉴 기능 (공유/신고)')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Budget + Job Type + Interest
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${currencyFormat.format(job.budget)}원${job.paymentType == PaymentType.hourly ? '/시간' : '/일'}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.favorite_border, size: 18, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            '${job.interestCount}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${job.type} · ${job.cropName} (${job.fieldType.displayName})',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 2. Location & Schedule (Direct layout with icons)
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 18, color: Colors.grey[700]),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          job.location.address,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (job.area != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.crop_square, size: 18, color: Colors.grey[700]),
                        const SizedBox(width: 8),
                        Text(
                          '${job.area!.toStringAsFixed(0)}평',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[800],
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 18, color: Colors.grey[700]),
                      const SizedBox(width: 8),
                      Text(
                        '${fullDateFormat.format(job.schedule.startDate)} ~ ${fullDateFormat.format(job.schedule.endDate)}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                  if (job.schedule.startTime != null && job.schedule.endTime != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 18, color: Colors.grey[700]),
                        const SizedBox(width: 8),
                        Text(
                          '${job.schedule.startTime} ~ ${job.schedule.endTime}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[800],
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Divider(height: 1, color: Colors.grey[300]),
                  const SizedBox(height: 16),

                  // 3. Description
                  Text(
                    '작업 설명',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    job.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[800],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 4. Requirements
                  if (job.requirements.isNotEmpty) ...[
                    Text(
                      '필수 요청사항',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: job.requirements.map((req) =>
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            req,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                      ).toList(),
                    ),
                    const SizedBox(height: 16),
                  ],

                  Divider(height: 1, color: Colors.grey[300]),
                  const SizedBox(height: 16),

                  // 5. Requester Info (CARD - no rating for requesters)
                  Text(
                    '작업 요청자',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: InkWell(
                      onTap: () {
                        // TODO: Navigate to user profile
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('사용자 프로필 화면으로 이동')),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.grey[300],
                              child: Icon(Icons.person, color: Colors.grey[600], size: 28),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    requester.displayName,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    requester.region,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.chevron_right, color: Colors.grey[600]),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 80), // Space for bottom buttons
                ],
              ),
            ),
          ),

          // Bottom Action Buttons
          SafeArea(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey[300]!, width: 1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Toggle interest
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('관심 표시 (채팅방 생성)')),
                        );
                      },
                      icon: const Icon(Icons.favorite_border),
                      label: const Text('관심 표시'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 56),
                        side: BorderSide(color: Colors.grey[400]!),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Navigate to chat room
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('채팅 화면으로 이동')),
                        );
                      },
                      icon: const Icon(Icons.chat_bubble_outline),
                      label: const Text('채팅하기'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 56),
                        backgroundColor: Colors.grey[900],
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
