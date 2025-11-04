import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';

class MyJobsScreen extends StatelessWidget {
  const MyJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('내 작업'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '내가 등록한 작업'),
              Tab(text: '관심 표시한 작업'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _MyPostedJobsTab(),
            _MyInterestedJobsTab(),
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
    // 현재 사용자가 관심 표시한 작업 (더미로 첫 2개)
    final interestedJobs = DummyData.jobs.take(2).toList();

    if (interestedJobs.isEmpty) {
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
      itemCount: interestedJobs.length,
      itemBuilder: (context, index) {
        final job = interestedJobs[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              JobCard(job: job),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('채팅 화면으로 이동')),
                          );
                        },
                        child: const Text('채팅하기'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('견적서 작성 화면으로 이동')),
                          );
                        },
                        child: const Text('견적서 보내기'),
                      ),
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
