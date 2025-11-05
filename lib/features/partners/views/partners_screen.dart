import 'package:flutter/material.dart';
import 'package:danngam_app/features/partners/views/partners_working_jobs_tab.dart';

class PartnersScreen extends StatelessWidget {
  const PartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('파트너스'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '수행작업'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PartnersWorkingJobsTab(),
          ],
        ),
      ),
    );
  }
}
