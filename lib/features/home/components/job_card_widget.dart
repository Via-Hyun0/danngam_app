import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:intl/intl.dart';

class JobCard extends StatelessWidget {
  final Job job;

  const JobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat('#,###');
    final dateFormat = DateFormat('MM/dd');

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          // TODO: Navigate to job detail
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('작업 상세 화면으로 이동')),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Budget + Interest (22px + 13px)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${currencyFormat.format(job.budget)}원${job.paymentType == PaymentType.hourly ? '/시간' : '/일'}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.favorite_border, size: 20, color: Colors.grey[600]),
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
              const SizedBox(height: 10),

              // 2. Job Type + Crop (16px)
              Text(
                '${job.type} · ${job.cropName} (${job.fieldType.displayName})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),

              // 3. Location + Area (14px)
              Text(
                '${job.location.address}${job.area != null ? ' · ${job.area!.toStringAsFixed(0)}평' : ''}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),

              // 4. Date + Time (14px)
              Text(
                '${dateFormat.format(job.schedule.startDate)} ~ ${dateFormat.format(job.schedule.endDate)}'
                '${job.schedule.startTime != null && job.schedule.endTime != null ? ' · ${job.schedule.startTime}~${job.schedule.endTime}' : ''}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),

              // 5. Requirements Tags (12px, conditional)
              if (job.requirements.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ...job.requirements.take(2).map((req) =>
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          req,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[800],
                          ),
                        ),
                      ),
                    ),
                    if (job.requirements.length > 2)
                      Text(
                        '+${job.requirements.length - 2}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
