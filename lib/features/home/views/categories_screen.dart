import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// CategoriesScreen (전체 카테고리 화면)
/// 농작업 카테고리를 세로 탭 형태로 보여주는 화면
class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  int _selectedCategoryIndex = 0;

  // 더미 카테고리 데이터
  final List<Map<String, dynamic>> _categories = [
    {
      'id': 'dry',
      'icon': Icons.wb_sunny,
      'label': '건조',
      'subcategories': ['곡물 건조', '고추 건조', '과실 건조', '기타 건조'],
    },
    {
      'id': 'ground',
      'icon': Icons.agriculture,
      'label': '지상작업',
      'subcategories': ['경운/정지', '이앙', '파종', '시비/살포', '예취', '수확'],
    },
    {
      'id': 'harvest',
      'icon': Icons.grass,
      'label': '수확',
      'subcategories': ['벼 수확', '보리 수확', '콩 수확', '옥수수 수확', '감자 수확'],
    },
    {
      'id': 'spray',
      'icon': Icons.flight,
      'label': '항공방제',
      'subcategories': ['드론 방제', '헬기 방제', '병해충 방제', '제초 작업'],
    },
    {
      'id': 'transport',
      'icon': Icons.local_shipping,
      'label': '운반',
      'subcategories': ['농산물 운반', '자재 운반', '장비 운반'],
    },
    {
      'id': 'etc',
      'icon': Icons.more_horiz,
      'label': '기타',
      'subcategories': ['제초 작업', '배수 작업', '밭 갈이', '비닐 피복'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final selectedCategory = _categories[_selectedCategoryIndex];

    return Scaffold(
      backgroundColor: AppTheme.grey100,
      appBar: AppBar(
        title: const Text('전체 카테고리'),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppTheme.grey300,
            height: 1,
          ),
        ),
      ),
      body: Row(
        children: [
          // 좌측: 상위 카테고리 탭
          _buildCategoryTabs(),

          // 우측: 하위 카테고리 리스트
          Expanded(
            child: _buildSubcategoryList(selectedCategory),
          ),
        ],
      ),
    );
  }

  /// 좌측 카테고리 탭
  Widget _buildCategoryTabs() {
    return Container(
      width: 100,
      color: AppTheme.white,
      child: ListView.builder(
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = index == _selectedCategoryIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryIndex = index;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.grey100 : AppTheme.white,
                border: Border(
                  left: BorderSide(
                    color: isSelected ? AppTheme.grey900 : Colors.transparent,
                    width: 3,
                  ),
                  bottom: BorderSide(
                    color: AppTheme.grey200,
                    width: 1,
                  ),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    category['icon'] as IconData,
                    size: 28,
                    color: isSelected ? AppTheme.grey900 : AppTheme.grey600,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category['label'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// 우측 하위 카테고리 리스트
  Widget _buildSubcategoryList(Map<String, dynamic> category) {
    final subcategories = category['subcategories'] as List<String>;

    return Container(
      color: AppTheme.grey100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Container(
            color: AppTheme.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  category['icon'] as IconData,
                  size: 24,
                  color: AppTheme.grey900,
                ),
                const SizedBox(width: 12),
                Text(
                  category['label'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.grey900,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 1),

          // 하위 카테고리 리스트
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: subcategories.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final subcategory = subcategories[index];

                return GestureDetector(
                  onTap: () {
                    // TODO: 하위 카테고리별 서비스 목록 화면으로 이동
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$subcategory 선택됨'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.grey300,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            subcategory,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.grey900,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: AppTheme.grey600,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}