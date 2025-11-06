import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/shared/models/interest.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';
import 'package:danngam_app/features/partners/components/compact_contract_work_card.dart';
import 'package:go_router/go_router.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> {
  String _selectedFilter = '전체';

  @override
  Widget build(BuildContext context) {
    // 현재 사용자 ID (파트너스)
    final currentUserId = DummyData.currentUser.uid;

    // 섹션 1: 관심 작업 (Interest accepted + chatRoomId != null)
    final myInterests = DummyData.interests
        .where((i) => i.userId == currentUserId &&
                     i.status == InterestStatus.accepted &&
                     i.chatRoomId != null)
        .toList();

    final interestJobs = myInterests
        .map((interest) => DummyData.jobs.firstWhere((job) => job.jobId == interest.jobId))
        .take(5)
        .toList();

    // 섹션 2: 진행 작업 (견적 승인됨 = matched, 진행중 = inProgress, 완료 = completed)
    var allContractWorks = DummyData.jobs
        .where((job) => job.status == JobStatus.matched ||
                       job.status == JobStatus.inProgress ||
                       job.status == JobStatus.completed)
        .toList();

    // 필터 적용
    if (_selectedFilter != '전체') {
      allContractWorks = allContractWorks.where((job) {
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

    final contractWorks = allContractWorks.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('파트너스'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 섹션 1: 관심 작업
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '관심 작업',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (myInterests.isNotEmpty && interestJobs.length >= 5)
                    TextButton(
                      onPressed: () {
                        context.pushNamed('interest-jobs-list');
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

            if (interestJobs.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.favorite_border, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 12),
                      Text(
                        '관심 표시한 작업이 없습니다',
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
                  itemCount: interestJobs.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: 310,
                      child: Padding(
                        padding: EdgeInsets.only(right: index < interestJobs.length - 1 ? 12 : 0),
                        child: JobCard(job: interestJobs[index]),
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

            // 섹션 2: 진행 작업
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '진행 작업',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (allContractWorks.isNotEmpty && allContractWorks.length > 5)
                    TextButton(
                      onPressed: () {
                        context.pushNamed('contract-works-list');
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

            if (contractWorks.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.work_outline, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 12),
                      Text(
                        '진행중인 작업이 없습니다',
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
                itemCount: contractWorks.length,
                itemBuilder: (context, index) => CompactContractWorkCard(job: contractWorks[index]),
              ),
          ],
        ),
      ),
    );
  }
}
