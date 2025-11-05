import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/partners/components/contract_work_card.dart';
import 'package:danngam_app/shared/models/job.dart';

enum ContractWorkFilter { all, waiting, inProgress, completed }

extension ContractWorkFilterExtension on ContractWorkFilter {
  String get displayName {
    switch (this) {
      case ContractWorkFilter.all:
        return '전체';
      case ContractWorkFilter.waiting:
        return '착수대기';
      case ContractWorkFilter.inProgress:
        return '진행중';
      case ContractWorkFilter.completed:
        return '완료';
    }
  }
}

class ContractWorksListScreen extends StatefulWidget {
  const ContractWorksListScreen({super.key});

  @override
  State<ContractWorksListScreen> createState() => _ContractWorksListScreenState();
}

class _ContractWorksListScreenState extends State<ContractWorksListScreen> {
  ContractWorkFilter _selectedFilter = ContractWorkFilter.all;

  @override
  Widget build(BuildContext context) {
    // 진행 작업 (견적 승인됨 = matched, 진행중 = inProgress, 완료 = completed)
    var contractWorks = DummyData.jobs
        .where((job) => job.status == JobStatus.matched ||
                       job.status == JobStatus.inProgress ||
                       job.status == JobStatus.completed)
        .toList();

    // 필터 적용
    if (_selectedFilter == ContractWorkFilter.waiting) {
      contractWorks = contractWorks.where((job) => job.status == JobStatus.matched).toList();
    } else if (_selectedFilter == ContractWorkFilter.inProgress) {
      contractWorks = contractWorks.where((job) => job.status == JobStatus.inProgress).toList();
    } else if (_selectedFilter == ContractWorkFilter.completed) {
      contractWorks = contractWorks.where((job) => job.status == JobStatus.completed).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('진행 작업'),
      ),
      body: Column(
        children: [
          // 필터 칩
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: ContractWorkFilter.values.map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(filter.displayName),
                    selected: isSelected,
                    onSelected: (value) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // 작업 목록
          Expanded(
            child: contractWorks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.work_outline, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          '진행중인 작업이 없습니다',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: contractWorks.length,
                    itemBuilder: (context, index) {
                      return ContractWorkCard(job: contractWorks[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
