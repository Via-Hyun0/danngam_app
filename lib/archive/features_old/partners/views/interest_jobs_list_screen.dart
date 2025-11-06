import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';

class InterestJobsListScreen extends StatelessWidget {
  const InterestJobsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 현재 사용자 ID (파트너스)
    final currentUserId = DummyData.currentUser.uid;

    // 관심 작업 (Interest accepted + chatRoomId != null)
    final myInterests = DummyData.interests
        .where((i) => i.userId == currentUserId &&
                     i.status == InterestStatus.accepted &&
                     i.chatRoomId != null)
        .toList();

    final interestJobs = myInterests
        .map((interest) => DummyData.jobs.firstWhere((job) => job.jobId == interest.jobId))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('관심 작업'),
      ),
      body: interestJobs.isEmpty
          ? Center(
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
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: interestJobs.length,
              itemBuilder: (context, index) {
                return JobCard(job: interestJobs[index]);
              },
            ),
    );
  }
}
