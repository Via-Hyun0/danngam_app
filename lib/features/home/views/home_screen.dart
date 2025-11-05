import 'package:flutter/material.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';
import 'package:danngam_app/features/home/components/compact_job_card_widget.dart';

enum HomeViewType { map, list }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeViewType _viewType = HomeViewType.list;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('작업 찾기'),
        actions: [
          IconButton(
            icon: Icon(_viewType == HomeViewType.map
                ? Icons.list
                : Icons.map_outlined),
            onPressed: () {
              setState(() {
                _viewType = _viewType == HomeViewType.map
                    ? HomeViewType.list
                    : HomeViewType.map;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              _showFilterBottomSheet();
            },
          ),
        ],
      ),
      body: _viewType == HomeViewType.map
          ? _buildMapView()
          : _buildListView(),
    );
  }

  Widget _buildMapView() {
    return Stack(
      children: [
        Container(
          color: Colors.grey[300],
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_outlined, size: 64, color: Colors.grey[600]),
                const SizedBox(height: 16),
                Text(
                  '지도 뷰',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        DraggableScrollableSheet(
          initialChildSize: 0.3,
          minChildSize: 0.1,
          maxChildSize: 0.7,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      itemCount: DummyData.jobs.length,
                      itemBuilder: (context, index) {
                        return CompactJobCard(job: DummyData.jobs[index]);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: DummyData.jobs.length,
      itemBuilder: (context, index) {
        return JobCard(job: DummyData.jobs[index]);
      },
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '필터',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                '작업 종류',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('경운'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                  FilterChip(
                    label: const Text('이앙'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                  FilterChip(
                    label: const Text('방제'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                  FilterChip(
                    label: const Text('수확'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                '거리',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('5km 이내'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                  FilterChip(
                    label: const Text('10km 이내'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                  FilterChip(
                    label: const Text('20km 이내'),
                    selected: false,
                    onSelected: (value) {},
                  ),
                  FilterChip(
                    label: const Text('전체'),
                    selected: true,
                    onSelected: (value) {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('초기화'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('적용'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
