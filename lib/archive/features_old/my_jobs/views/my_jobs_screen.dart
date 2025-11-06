import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';
import 'package:danngam_app/features/my_jobs/components/compact_job_card.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:go_router/go_router.dart';

class MyJobsScreen extends StatefulWidget {
  const MyJobsScreen({super.key});

  @override
  State<MyJobsScreen> createState() => _MyJobsScreenState();
}

class _MyJobsScreenState extends State<MyJobsScreen> {
  String _selectedFilter = '전체';

  @override
  Widget build(BuildContext context) {
    // 현재 사용자가 등록한 작업 (더미로 'user3'의 작업)
    final currentUserId = 'user3';

    // 섹션 1: 등록한 작업 (착수 전)
    final postedJobs = DummyData.jobs
        .where((job) => job.requesterId == currentUserId &&
                       (job.status == JobStatus.open ||
                        job.status == JobStatus.negotiating))
        .toList();

    final displayPostedJobs = postedJobs.take(5).toList();

    // 섹션 2: 착수된 작업 (matched, inProgress, completed)
    var allStartedJobs = DummyData.jobs
        .where((job) => job.requesterId == currentUserId &&
                       (job.status == JobStatus.matched ||
                        job.status == JobStatus.inProgress ||
                        job.status == JobStatus.completed))
        .toList();

    // 필터 적용
    if (_selectedFilter != '전체') {
      allStartedJobs = allStartedJobs.where((job) {
        switch (_selectedFilter) {
          case '착수대기':
            return job.status == JobStatus.matched;
          case '진행중':
            return job.status == JobStatus.inProgress;
          case '완료':
            return job.status == JobStatus.completed;
          default:
            return true;
        }
      }).toList();
    }

    final displayStartedJobs = allStartedJobs.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('농가'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 섹션 1: 등록한 작업
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '등록한 작업',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (postedJobs.isNotEmpty && postedJobs.length >= 5)
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('등록한 작업 전체 목록 (미구현)')),
                        );
                      },
                      child: Row(
                        children: [
                          Text(
                            '더보기',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right,
                            size: 18,
                            color: Colors.grey[700],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            if (displayPostedJobs.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.assignment_outlined, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 12),
                      Text(
                        '등록한 작업이 없습니다',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              SizedBox(
                height: 210,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: displayPostedJobs.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: 310,
                      child: Padding(
                        padding: EdgeInsets.only(right: index < displayPostedJobs.length - 1 ? 12 : 0),
                        child: JobCard(job: displayPostedJobs[index]),
                      ),
                    );
                  },
                ),
              ),

            // Divider
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Divider(
                height: 1,
                thickness: 8,
                color: Colors.grey[200],
              ),
            ),

            // 섹션 2: 착수된 작업
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '착수된 작업',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (allStartedJobs.isNotEmpty && allStartedJobs.length > 5)
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('착수된 작업 전체 목록 (미구현)')),
                        );
                      },
                      child: Row(
                        children: [
                          Text(
                            '더보기',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right,
                            size: 18,
                            color: Colors.grey[700],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            // 필터 칩
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['전체', '착수대기', '진행중', '완료'].map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                        backgroundColor: Colors.white,
                        selectedColor: Colors.grey[800],
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[700],
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                        side: BorderSide(
                          color: isSelected ? Colors.grey[800]! : Colors.grey[400]!,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            if (displayStartedJobs.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.work_outline, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 12),
                      Text(
                        '착수된 작업이 없습니다',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: displayStartedJobs.length,
                itemBuilder: (context, index) => CompactJobCard(job: displayStartedJobs[index]),
              ),
          ],
        ),
      ),
    );
  }
}
