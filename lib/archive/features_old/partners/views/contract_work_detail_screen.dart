import 'package:flutter/material.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/quotation.dart';
import 'package:danngam_app/shared/models/work_log.dart';
import 'package:danngam_app/shared/models/crop.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

class ContractWorkDetailScreen extends StatelessWidget {
  final String jobId;

  const ContractWorkDetailScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    // Find job
    final job = DummyData.jobs.firstWhere(
      (j) => j.jobId == jobId,
      orElse: () => DummyData.jobs[0],
    );

    // Get requester info
    final requester = DummyData.getUserById(job.requesterId);

    // TODO: Get approved quotation from Firebase
    // For now, use first quotation as dummy
    final quotation = DummyData.quotations.where((q) => q.jobId == jobId).firstOrNull;

    // Get work logs from DummyData
    final workLogs = DummyData.getWorkLogsByJobId(jobId);

    // Calculate total progress
    final double totalProgress = workLogs.isEmpty
        ? 0.0
        : workLogs.map((log) => log.progressRate).reduce((a, b) => a + b) / workLogs.length;

    // TODO: Get chatRoomId
    final chatRoomId = 'chat1'; // Dummy

    // 현재 사용자 역할 판단
    // TODO: Get current user ID from auth provider
    final currentUserId = 'user3'; // Dummy
    final isProvider = job.confirmedProviderId == currentUserId;
    final isFarmer = job.requesterId == currentUserId;

    final currencyFormat = NumberFormat('#,###');
    final dateFormat = DateFormat('yyyy년 M월 d일');

    return Scaffold(
      appBar: AppBar(
        title: const Text('계약 작업 상세'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('메뉴 (공유/신고)')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. 견적서 내역 섹션
                  Container(
                    width: double.infinity,
                    color: Colors.grey[100],
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.description, size: 20, color: Colors.grey[700]),
                            const SizedBox(width: 8),
                            const Text(
                              '견적서 내역',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // 견적 금액
                        Text(
                          '견적 금액',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          quotation != null
                            ? '${currencyFormat.format(quotation.proposedAmount)}원'
                            : '${currencyFormat.format(job.budget)}원',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // 작업 일정
                        Row(
                          children: [
                            Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 8),
                            Text(
                              '${dateFormat.format(job.schedule.startDate)} ~ ${dateFormat.format(job.schedule.endDate)}',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // 작업 계획
                        if (quotation != null) ...[
                          Text(
                            '작업 계획',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            quotation.workPlan,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[800],
                              height: 1.5,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 2. 원본 작업 정보 섹션
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, size: 20, color: Colors.grey[700]),
                            const SizedBox(width: 8),
                            const Text(
                              '작업 요청 정보',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // 작업 유형
                        _buildInfoRow('작업 유형', job.type),
                        _buildInfoRow('작물', '${job.cropName} (${job.fieldType.displayName})'),
                        _buildInfoRow('면적', '${job.area}평'),
                        _buildInfoRow('위치', job.location.address),

                        if (job.requirements.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            '요구사항',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: job.requirements.map((req) =>
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(4),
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
                        ],

                        const SizedBox(height: 16),

                        // 농가 정보
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.grey[300],
                                child: Icon(Icons.person, color: Colors.grey[600]),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      requester.displayName,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      requester.region,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 70,
                                child: OutlinedButton(
                                  onPressed: () {
                                    context.pushNamed(
                                      'user-profile',
                                      pathParameters: {'userId': requester.uid},
                                    );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    side: BorderSide(color: Colors.grey[400]!),
                                  ),
                                  child: const Text('프로필'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Divider(height: 1, thickness: 8, color: Colors.grey[200]),

                  // 3. 작업 진행률 섹션
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.trending_up, size: 20, color: Colors.grey[700]),
                            const SizedBox(width: 8),
                            const Text(
                              '작업 진행률',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: totalProgress / 100,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[800]!),
                                minHeight: 8,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '${totalProgress.toStringAsFixed(0)}%',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Divider(height: 1, thickness: 1, color: Colors.grey[200]),

                  // 4. 작업 일지 섹션 (파트너스만)
                  if (isProvider) Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.event_note, size: 20, color: Colors.grey[700]),
                                const SizedBox(width: 8),
                                const Text(
                                  '작업 일지',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            TextButton.icon(
                              onPressed: () {
                                context.pushNamed('work-log-create', pathParameters: {'jobId': jobId});
                              },
                              icon: const Icon(Icons.add, size: 18),
                              label: const Text('작성'),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        if (workLogs.isEmpty)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Text(
                                '작성된 일지가 없습니다',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ),
                          )
                        else
                          ...workLogs.map((log) => _buildWorkLogItem(log)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. 하단 액션 버튼 (역할별 분기)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: isProvider
                  ? _buildProviderButtons(context, totalProgress, chatRoomId, jobId)
                  : _buildFarmerButtons(context, job, chatRoomId),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[900],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkLogItem(WorkLog log) {
    final dateFormat = DateFormat('M월 d일 HH:mm');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateFormat.format(log.createdAt),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '진행률 ${log.progressRate}%',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            log.content,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[900],
              height: 1.4,
            ),
          ),
          if (log.imageUrls.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.image, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '사진 ${log.imageUrls.length}장',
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
    );
  }

  // 파트너스 하단 버튼
  Widget _buildProviderButtons(BuildContext context, double totalProgress, String chatRoomId, String jobId) {
    if (totalProgress >= 100) {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                context.pushNamed('chat-room', pathParameters: {'roomId': chatRoomId});
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('채팅하기'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey[400]!),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('작업 완료 처리 화면으로 이동')),
                );
              },
              icon: const Icon(Icons.check_circle),
              label: const Text('작업 완료'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    } else {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                context.pushNamed('chat-room', pathParameters: {'roomId': chatRoomId});
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('채팅하기'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey[400]!),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                context.pushNamed('work-log-create', pathParameters: {'jobId': jobId});
              },
              icon: const Icon(Icons.edit_note),
              label: const Text('일지 작성'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    }
  }

  // 농가 하단 버튼
  Widget _buildFarmerButtons(BuildContext context, Job job, String chatRoomId) {
    if (job.status == JobStatus.completed) {
      // 작업 완료: 후기 작성
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                context.pushNamed('chat-room', pathParameters: {'roomId': chatRoomId});
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('채팅하기'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey[400]!),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                context.pushNamed(
                  'review-create',
                  pathParameters: {
                    'workId': job.jobId,
                    'revieweeId': job.confirmedProviderId ?? '',
                  },
                );
              },
              icon: const Icon(Icons.star_border),
              label: const Text('후기 작성'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    } else if (job.status == JobStatus.inProgress) {
      // 진행중: 진행 확인
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                context.pushNamed('chat-room', pathParameters: {'roomId': chatRoomId});
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('채팅하기'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey[400]!),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('작업 진행 현황을 확인하세요')),
                );
              },
              icon: const Icon(Icons.trending_up),
              label: const Text('진행 확인'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    } else {
      // matched (착수대기)
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                context.pushNamed('chat-room', pathParameters: {'roomId': chatRoomId});
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('채팅하기'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey[400]!),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: null,
              icon: const Icon(Icons.hourglass_empty),
              label: const Text('착수 대기중'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.grey[400],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      );
    }
  }
}
