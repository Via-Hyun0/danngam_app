import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/core/providers/dummy_data_provider.dart';
import 'package:danngam_app/shared/models/service.dart';
import 'package:danngam_app/features/home/components/service_card_widget.dart';
import 'package:danngam_app/features/home/components/service_card_compact_widget.dart';
import 'package:danngam_app/features/home/components/service_card_grid_widget.dart';

/// HomeScreen (홈 화면)
/// 예약형 플랫폼의 메인 화면 - 섹션 혼합형 레이아웃
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allServices = ref.watch(servicesProvider);
    final selectedType = ref.watch(selectedServiceTypeProvider);

    // 필터링된 서비스
    final filteredServices = selectedType == null
        ? allServices
        : allServices.where((s) => s.type == selectedType).toList();

    // 타입별 분류
    final dryServices =
        allServices.where((s) => s.type == ServiceType.dry).toList();
    final groundServices =
        allServices.where((s) => s.type == ServiceType.ground).toList();

    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        title: const Text('서비스 찾기'),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppTheme.grey300,
            height: 1,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              context.push('/service-create');
            },
            tooltip: '서비스 등록',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 검색창
            _buildSearchBar(context),

            const SizedBox(height: 8),

            // 메인 배너
            _buildMainBanner(context),

            const SizedBox(height: 8),

            // 카테고리 그리드 (서비스 타입 선택)
            _buildCategoryGrid(context, ref, selectedType),

            const SizedBox(height: 8),

            // 프로모션 배너
            _buildPromoBanner(context),

            const SizedBox(height: 16),

            // 섹션 1: 가까운 건조 서비스 (가로 스크롤)
            if (dryServices.isNotEmpty && selectedType != ServiceType.ground)
              _buildHorizontalSection(
                context,
                ref,
                title: '가까운 건조 서비스',
                subtitle: '거리순',
                services: dryServices.take(5).toList(),
              ),

            // 섹션 2: 추천 지상 작업 (2열 그리드)
            if (groundServices.isNotEmpty &&
                selectedType != ServiceType.dry) ...[
              const SizedBox(height: 16),
              _buildGridSection(
                context,
                ref,
                title: '추천 지상 작업',
                services: groundServices.take(4).toList(),
              ),
            ],

            // 섹션 3: 전체 서비스 (리스트)
            const SizedBox(height: 16),
            _buildListSection(
              context,
              ref,
              title: selectedType == null
                  ? '전체 서비스'
                  : '${selectedType.displayName} 서비스',
              services: filteredServices,
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// 검색창
  Widget _buildSearchBar(BuildContext context) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () {
          context.push('/search');
        },
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppTheme.grey300,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(
                Icons.search,
                size: 20,
                color: AppTheme.grey600,
              ),
              const SizedBox(width: 12),
              Text(
                '서비스를 검색해보세요',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.grey600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 메인 배너
  Widget _buildMainBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 240,
      color: AppTheme.grey300,
      child: Stack(
        children: [
          // 배너 이미지 영역 (더미)
          Center(
            child: Icon(
              Icons.campaign,
              size: 64,
              color: AppTheme.grey600,
            ),
          ),
          // 페이지 인디케이터
          Positioned(
            bottom: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '1 / 3',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 카테고리 그리드 (서비스 타입 선택)
  Widget _buildCategoryGrid(
    BuildContext context,
    WidgetRef ref,
    ServiceType? selectedType,
  ) {
    final categories = [
      {'icon': Icons.wb_sunny, 'label': '건조', 'type': ServiceType.dry},
      {'icon': Icons.agriculture, 'label': '지상작업', 'type': ServiceType.ground},
      {'icon': Icons.grass, 'label': '수확', 'type': ServiceType.ground}, // 임시로 ground 타입
      {'icon': Icons.flight, 'label': '항공방제', 'type': ServiceType.dry}, // 임시로 dry 타입
      {'icon': Icons.apps, 'label': '전체', 'type': 'all'},
    ];

    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category['type'] == selectedType ||
              (category['label'] == '전체' && selectedType == null);

          return GestureDetector(
            onTap: () {
              if (category['type'] == 'all') {
                // 전체 카테고리 화면으로 이동
                context.push('/categories');
              } else if (category['label'] == '전체') {
                ref.read(selectedServiceTypeProvider.notifier).state = null;
              } else if (category['type'] != null) {
                ref.read(selectedServiceTypeProvider.notifier).state =
                    category['type'] as ServiceType?;
              }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 원형 아이콘
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.grey900 : AppTheme.grey100,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.grey300,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    category['icon'] as IconData,
                    size: 24,
                    color: isSelected ? AppTheme.white : AppTheme.grey700,
                  ),
                ),
                const SizedBox(height: 8),
                // 라벨
                Text(
                  category['label'] as String,
                  style: TextStyle(
                    fontSize: 11,
                    color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// 프로모션 배너
  Widget _buildPromoBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 80,
      decoration: BoxDecoration(
        color: AppTheme.grey200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '신규 회원 특별 혜택',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '첫 예약 10% 할인',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.grey600,
                    ),
                  ),
                ],
              ),
            ),
            // 아이콘
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.grey400,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.card_giftcard,
                size: 32,
                color: AppTheme.grey700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 가로 스크롤 섹션
  Widget _buildHorizontalSection(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    String? subtitle,
    required List<Service> services,
  }) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.grey600,
                        ),
                      ),
                    ],
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    // TODO: 전체보기 화면으로 이동
                  },
                  child: Row(
                    children: [
                      Text(
                        '더보기',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey600,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: AppTheme.grey600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 가로 스크롤 리스트
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: services.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return ServiceCardCompactWidget(service: services[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 그리드 섹션
  Widget _buildGridSection(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required List<Service> services,
  }) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    // TODO: 전체보기
                  },
                  child: Row(
                    children: [
                      Text(
                        '더보기',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.grey600,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: AppTheme.grey600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 2열 그리드
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75, // 비율 기반 (가로:세로 = 3:4)
              ),
              itemCount: services.length,
              itemBuilder: (context, index) {
                return ServiceCardGridWidget(service: services[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 리스트 섹션
  Widget _buildListSection(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required List<Service> services,
  }) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.grey900,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 리스트
          services.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: services.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return ServiceCardWidget(service: services[index]);
                  },
                ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: AppTheme.grey400,
            ),
            const SizedBox(height: 16),
            Text(
              '서비스가 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.grey600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
