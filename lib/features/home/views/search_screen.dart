import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/core/theme/app_theme.dart';

/// SearchScreen (검색 화면)
/// 서비스 검색 기능을 제공하는 화면
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  // 더미 데이터
  final List<String> _recentSearches = ['건조 서비스', '트랙터 작업', '수확'];
  final List<String> _popularSearches = [
    '건조',
    '트랙터',
    '콤바인',
    '이앙',
    '방제',
    '수확',
    '경운',
    '퇴비 살포',
  ];

  @override
  void initState() {
    super.initState();
    // 화면 진입 시 자동으로 포커스
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: TextField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          decoration: InputDecoration(
            hintText: '서비스를 검색해보세요',
            hintStyle: TextStyle(
              fontSize: 15,
              color: AppTheme.grey600,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_searchController.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.clear, size: 20),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                IconButton(
                  icon: const Icon(Icons.search, size: 20),
                  onPressed: () {
                    _performSearch(_searchController.text);
                  },
                  padding: const EdgeInsets.all(8),
                ),
              ],
            ),
          ),
          style: const TextStyle(
            fontSize: 15,
            color: AppTheme.black,
          ),
          onSubmitted: (value) {
            // TODO: 검색 실행
            _performSearch(value);
          },
          onChanged: (value) {
            setState(() {}); // clear 버튼 표시/숨김을 위해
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 최근 검색어
            if (_recentSearches.isNotEmpty) ...[
              const SizedBox(height: 24),
              _buildSectionHeader(
                title: '최근 검색',
                onClear: () {
                  setState(() {
                    _recentSearches.clear();
                  });
                },
              ),
              const SizedBox(height: 12),
              _buildRecentSearches(),
            ],

            // 인기 검색어
            const SizedBox(height: 32),
            _buildSectionHeader(title: '인기 검색어'),
            const SizedBox(height: 12),
            _buildPopularSearches(),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// 섹션 헤더
  Widget _buildSectionHeader({
    required String title,
    VoidCallback? onClear,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.grey900,
            ),
          ),
          if (onClear != null)
            GestureDetector(
              onTap: onClear,
              child: Text(
                '전체 삭제',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.grey600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// 최근 검색어 리스트
  Widget _buildRecentSearches() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _recentSearches.length > 3 ? 3 : _recentSearches.length,
      itemBuilder: (context, index) {
        final search = _recentSearches[index];
        return InkWell(
          onTap: () {
            _performSearch(search);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.history,
                  size: 20,
                  color: AppTheme.grey600,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    search,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.close,
                    size: 18,
                    color: AppTheme.grey600,
                  ),
                  onPressed: () {
                    setState(() {
                      _recentSearches.removeAt(index);
                    });
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 인기 검색어 리스트
  Widget _buildPopularSearches() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _popularSearches.length,
      itemBuilder: (context, index) {
        final search = _popularSearches[index];
        return InkWell(
          onTap: () {
            _performSearch(search);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                // 순위
                SizedBox(
                  width: 24,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: index < 3 ? AppTheme.grey900 : AppTheme.grey600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    search,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppTheme.grey900,
                      fontWeight: index < 3 ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
                Icon(
                  Icons.trending_up,
                  size: 18,
                  color: AppTheme.grey500,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// 검색 실행
  void _performSearch(String query) {
    if (query.trim().isEmpty) return;

    // TODO: 실제 검색 로직 구현
    // 1. 검색 결과 화면으로 이동
    // 2. 최근 검색어에 추가

    // 임시: 검색어 출력
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('검색: $query'),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}
