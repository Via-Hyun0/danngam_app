import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

class ContractWorkCard extends StatelessWidget {
  final Job job;

  const ContractWorkCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat('#,###');
    final dateFormat = DateFormat('M월 d일');

    // Get requester name
    final requester = DummyData.getUserById(job.requesterId);
    final requesterName = requester.displayName;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () {
          context.pushNamed('contract-work-detail', pathParameters: {'jobId': job.jobId});
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Status Badge + 농가 정보
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 상태 Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: _getStatusColor(job.status),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      _getStatusText(job.status),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // 농가 정보
                  Row(
                    children: [
                      Icon(Icons.person_outline, size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 3),
                      Text(
                        requesterName,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 2. 작업 유형
              Text(
                job.type,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),

              // 3. 작물 + 경작지
              Row(
                children: [
                  Text(
                    job.cropName,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      job.fieldType.displayName,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 4. 작업 일정 + 위치 (한 줄씩)
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined, size: 13, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${dateFormat.format(job.schedule.startDate)} ~ ${dateFormat.format(job.schedule.endDate)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // 5. 위치
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 13, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      job.location.address,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              // Separator Line
              const SizedBox(height: 8),
              Divider(height: 1, color: Colors.grey[300]),
              const SizedBox(height: 8),

              // 6. 견적 금액 + 버튼
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '견적 금액',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${currencyFormat.format(job.budget)}원',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  // 액션 버튼
                  if (job.status == JobStatus.inProgress)
                    OutlinedButton.icon(
                      onPressed: () {
                        context.pushNamed('work-log-create', pathParameters: {'jobId': job.jobId});
                      },
                      icon: const Icon(Icons.edit_note, size: 14),
                      label: const Text('일지 작성', style: TextStyle(fontSize: 12)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        side: BorderSide(color: Colors.grey[400]!),
                        minimumSize: const Size(0, 32),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(JobStatus status) {
    switch (status) {
      case JobStatus.matched:
        return Colors.grey[700]!; // 착수 대기
      case JobStatus.inProgress:
        return Colors.grey[800]!; // 진행중
      case JobStatus.completed:
        return Colors.grey[600]!; // 완료
      default:
        return Colors.grey[500]!;
    }
  }

  String _getStatusText(JobStatus status) {
    switch (status) {
      case JobStatus.matched:
        return '착수대기';
      case JobStatus.inProgress:
        return '진행중';
      case JobStatus.completed:
        return '완료';
      default:
        return '대기';
    }
  }
}
