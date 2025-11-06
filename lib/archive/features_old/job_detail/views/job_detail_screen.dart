import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/user.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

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

    // TODO: Get current user ID from Firebase Auth
    // For now, assume 'user1' is the current user
    const String currentUserId = 'user1';

    // Check if current user is the requester
    final bool isRequester = job.requesterId == currentUserId;

    // Get interests for this job
    final interests = DummyData.getInterestsByJobId(jobId);

    // Check if current user has already shown interest
    final currentUserInterest = interests.where(
      (interest) => interest.userId == currentUserId,
    ).firstOrNull;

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

                  // Status Badge + Job Type
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: isRequester
                            ? () => _showStatusChangeBottomSheet(context, job)
                            : null,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Color(job.status.badgeColorValue),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                job.status.displayName,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: job.status == JobStatus.open ||
                                          job.status == JobStatus.negotiating ||
                                          job.status == JobStatus.deleted ||
                                          job.status == JobStatus.cancelled
                                      ? Colors.grey[800]
                                      : Colors.white,
                                ),
                              ),
                              if (isRequester) ...[
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_drop_down,
                                  size: 16,
                                  color: job.status == JobStatus.open ||
                                          job.status == JobStatus.negotiating ||
                                          job.status == JobStatus.deleted ||
                                          job.status == JobStatus.cancelled
                                      ? Colors.grey[800]
                                      : Colors.white,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      Text(
                        '${job.type} · ${job.cropName} (${job.fieldType.displayName})',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
                        context.pushNamed(
                          'user-profile',
                          pathParameters: {'userId': job.requesterId},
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
              child: isRequester
                  ? _buildRequesterButton(context, interests)
                  : _buildPartnerButton(context, currentUserInterest),
            ),
          ),
        ],
      ),
    );
  }

  // Button for requester (job owner)
  Widget _buildRequesterButton(BuildContext context, List<Interest> interests) {
    return ElevatedButton(
      onPressed: () {
        context.pushNamed(
          'received-interests',
          pathParameters: {'jobId': jobId},
        );
      },
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
      ),
      child: Text('받은 관심 보기 (${interests.length})'),
    );
  }

  // Button for partner (interested user)
  Widget _buildPartnerButton(BuildContext context, Interest? currentUserInterest) {
    if (currentUserInterest != null) {
      // Already showed interest - show 2 buttons
      return Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: null, // Disabled (current state)
              icon: const Icon(Icons.favorite),
              label: const Text('관심 표시됨'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 56),
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.grey[600],
                disabledBackgroundColor: Colors.grey[300],
                disabledForegroundColor: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: Cancel interest
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('관심 취소 기능은 Firebase 연동 후 구현됩니다'),
                  ),
                );
              },
              icon: const Icon(Icons.close),
              label: const Text('관심 취소'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 56),
                side: BorderSide(color: Colors.grey[400]!),
              ),
            ),
          ),
        ],
      );
    } else {
      // Not shown interest yet - show 2 buttons
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: null, // Disabled (current state)
              icon: const Icon(Icons.favorite_border),
              label: const Text('관심 없음'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 56),
                side: BorderSide(color: Colors.grey[300]!),
                foregroundColor: Colors.grey[500],
                disabledForegroundColor: Colors.grey[500],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Create Interest record
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('관심 표시 기능은 Firebase 연동 후 구현됩니다'),
                  ),
                );
              },
              icon: const Icon(Icons.favorite),
              label: const Text('관심 표시'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 56),
                backgroundColor: Colors.grey[900],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    }
  }

  // Show status change bottom sheet (requester only)
  void _showStatusChangeBottomSheet(BuildContext context, Job job) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '작업 상태 변경',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            _buildStatusOption(context, job, JobStatus.open),
            _buildStatusOption(context, job, JobStatus.negotiating),
            _buildStatusOption(context, job, JobStatus.matched),
            _buildStatusOption(context, job, JobStatus.inProgress),
            _buildStatusOption(context, job, JobStatus.completed),
            _buildStatusOption(context, job, JobStatus.deleted),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusOption(BuildContext context, Job job, JobStatus status) {
    final bool isCurrent = job.status == status;

    return InkWell(
      onTap: isCurrent
          ? null
          : () {
              Navigator.pop(context);
              _confirmStatusChange(context, status);
            },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(
              isCurrent ? Icons.check_circle : Icons.circle_outlined,
              color: isCurrent ? Colors.grey[900] : Colors.grey[400],
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              status.displayName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                color: isCurrent ? Colors.grey[900] : Colors.grey[700],
              ),
            ),
            if (isCurrent) ...[
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '현재',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _confirmStatusChange(BuildContext context, JobStatus newStatus) {
    String confirmMessage = '';

    switch (newStatus) {
      case JobStatus.deleted:
        confirmMessage = '작업을 삭제하시겠습니까?\n다시 복구할 수 없습니다.';
        break;
      case JobStatus.matched:
        confirmMessage = '작업을 마감하시겠습니까?\n더 이상 새로운 파트너를 받지 않습니다.';
        break;
      case JobStatus.negotiating:
        confirmMessage = '"논의중" 상태로 변경하시겠습니까?\n파트너들에게 활발히 논의 중임을 알립니다.';
        break;
      case JobStatus.inProgress:
        confirmMessage = '작업을 진행중으로 변경하시겠습니까?';
        break;
      case JobStatus.completed:
        confirmMessage = '작업을 완료하시겠습니까?';
        break;
      default:
        confirmMessage = '상태를 ${newStatus.displayName}(으)로 변경하시겠습니까?';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('상태 변경 확인'),
        content: Text(confirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Update job status in Firebase
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('상태가 "${newStatus.displayName}"(으)로 변경되었습니다'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: newStatus == JobStatus.deleted
                  ? Colors.red[700]
                  : Colors.grey[900],
            ),
            child: const Text('변경'),
          ),
        ],
      ),
    );
  }
}
