import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:go_router/go_router.dart';

class MyJobsScreen extends StatelessWidget {
  const MyJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('내 작업'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '등록한 작업'),
              Tab(text: '관심 표시'),
              Tab(text: '진행중'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _MyPostedJobsTab(),
            _MyInterestedJobsTab(),
            _MyInProgressJobsTab(),
          ],
        ),
      ),
    );
  }
}

class _MyPostedJobsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 현재 사용자가 등록한 작업 (더미로 'user3'의 작업)
    final myJobs = DummyData.jobs.where((job) => job.requesterId == 'user3').toList();

    if (myJobs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment_outlined, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              '등록한 작업이 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('작업 등록 화면으로 이동')),
                );
              },
              child: const Text('작업 등록하기'),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 진행 상태 필터
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: const Text('전체'),
                selected: true,
                onSelected: (value) {},
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('대기중'),
                selected: false,
                onSelected: (value) {},
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('매칭됨'),
                selected: false,
                onSelected: (value) {},
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('진행중'),
                selected: false,
                onSelected: (value) {},
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('완료'),
                selected: false,
                onSelected: (value) {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...myJobs.map((job) => JobCard(job: job)),
      ],
    );
  }
}

class _MyInterestedJobsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 현재 사용자 ID (더미로 'user3')
    const currentUserId = 'user3';

    // 현재 사용자가 관심 표시한 작업들
    final myInterests = DummyData.getInterestsByUserId(currentUserId);

    if (myInterests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              '관심 표시한 작업이 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: myInterests.length,
      itemBuilder: (context, index) {
        final interest = myInterests[index];
        final job = DummyData.jobs.firstWhere((j) => j.jobId == interest.jobId);

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              JobCard(job: job),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: _buildInterestActions(context, interest),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInterestActions(BuildContext context, Interest interest) {
    if (interest.status == InterestStatus.pending) {
      // 대기중: 농가가 아직 채팅을 시작하지 않음
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(Icons.schedule, size: 18, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '농가의 응답을 기다리고 있습니다',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('관심 취소 기능은 추후 구현됩니다')),
                );
              },
              child: Text(
                '취소',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      );
    } else {
      // accepted: 채팅방이 생성됨
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            if (interest.chatRoomId != null) {
              context.pushNamed('chat-room', pathParameters: {
                'roomId': interest.chatRoomId!,
              });
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('채팅방 정보를 찾을 수 없습니다')),
              );
            }
          },
          icon: const Icon(Icons.chat_bubble_outline),
          label: const Text('채팅 보기'),
        ),
      );
    }
  }
}

class _MyInProgressJobsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 현재 사용자 ID (더미로 'user3')
    const currentUserId = 'user3';

    // 진행중인 작업: 내가 농가이거나 파트너스인 작업
    final inProgressJobs = DummyData.jobs.where((job) {
      final isRequester = job.requesterId == currentUserId;
      final isProvider = job.confirmedProviderId == currentUserId;
      final isInProgress = job.status == JobStatus.inProgress;

      return (isRequester || isProvider) && isInProgress;
    }).toList();

    if (inProgressJobs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              '진행중인 작업이 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '작업이 시작되면 여기에 표시됩니다',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: inProgressJobs.length,
      itemBuilder: (context, index) {
        final job = inProgressJobs[index];
        final isRequester = job.requesterId == currentUserId;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              JobCard(job: job),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 역할 표시
                    Row(
                      children: [
                        Icon(
                          isRequester ? Icons.person_outline : Icons.engineering,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isRequester ? '농가' : '파트너스',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // 작업 일지 버튼
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('작업 일지 조회 화면으로 이동')),
                              );
                            },
                            icon: const Icon(Icons.history),
                            label: const Text('일지 보기'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('작업 일지 작성 화면으로 이동')),
                              );
                            },
                            icon: const Icon(Icons.edit_note),
                            label: const Text('일지 작성'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
