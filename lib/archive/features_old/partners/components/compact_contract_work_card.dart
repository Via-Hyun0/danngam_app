import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

class CompactContractWorkCard extends StatelessWidget {
  final Job job;

  const CompactContractWorkCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('M/d');

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () {
          context.pushNamed('contract-work-detail', pathParameters: {'jobId': job.jobId});
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상태 Badge (우측 정렬)
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: _getStatusColor(job.status),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    _getStatusText(job.status),
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),

              // 작업 유형
              Text(
                job.type,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),

              // 작물 + 경작지
              Row(
                children: [
                  Flexible(
                    child: Text(
                      job.cropName,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      job.fieldType.displayName,
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // 작업 일정 (시작일만)
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined, size: 11, color: Colors.grey[600]),
                  const SizedBox(width: 3),
                  Text(
                    dateFormat.format(job.schedule.startDate),
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // 위치
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 11, color: Colors.grey[600]),
                  const SizedBox(width: 3),
                  Expanded(
                    child: Text(
                      job.location.address,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[700],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 액션 버튼 (진행중인 경우만)
              if (job.status == JobStatus.inProgress) ...[
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      context.pushNamed('work-log-create', pathParameters: {'jobId': job.jobId});
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      side: BorderSide(color: Colors.grey[400]!),
                      minimumSize: const Size(0, 28),
                    ),
                    child: const Text('일지 작성', style: TextStyle(fontSize: 11)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(JobStatus status) {
    switch (status) {
      case JobStatus.matched:
        return Colors.grey[700]!;
      case JobStatus.inProgress:
        return Colors.grey[800]!;
      case JobStatus.completed:
        return Colors.grey[600]!;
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
