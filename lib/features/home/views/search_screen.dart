import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:danngam_app/shared/models/job.dart';
import 'package:danngam_app/core/utils/dummy_data.dart';
import 'package:danngam_app/core/theme/app_theme.dart';
import 'package:danngam_app/features/home/components/job_card_widget.dart';

/// 검색 전체 화면
/// HTML 참고: docs/html/danngam-app-홈.html 라인 2556-2598
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  List<Job> _searchResults = [];
  String _selectedSort = '거리순';
  bool _isSearching = false;

  // 인기 검색어 더미 데이터
  final List<String> _popularKeywords = [
    '트랙터',
    '수확',
    '파종',
    '콤바인',
    '방제',
    '전주',
    '익산',
    '정읍',
  ];

  @override
  void initState() {
    super.initState();
    // 화면 진입 시 자동으로 검색창에 포커스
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

  /// 검색 실행
  void _performSearch(String keyword) {
    if (keyword.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    final lowerKeyword = keyword.toLowerCase();

    // DummyData.dummyJobs에서 검색 (title, category, farmName, location 포함)
    final results = DummyData.dummyJobs.where((job) {
      return job.title.toLowerCase().contains(lowerKeyword) ||
          job.category.toLowerCase().contains(lowerKeyword) ||
          job.farmName.toLowerCase().contains(lowerKeyword) ||
          job.location.toLowerCase().contains(lowerKeyword);
    }).toList();

    setState(() {
      _searchResults = _sortResults(results);
      _isSearching = true;
    });
  }

  /// 검색 결과 정렬
  List<Job> _sortResults(List<Job> results) {
    final sorted = List<Job>.from(results);

    switch (_selectedSort) {
      case '거리순':
        sorted.sort((a, b) => a.distance.compareTo(b.distance));
        break;
      case '단가순':
        // 간단한 가격 비교 (실제로는 숫자 파싱 필요)
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case '최신순':
        // ID 역순 (최신 = 높은 ID)
        sorted.sort((a, b) => b.id.compareTo(a.id));
        break;
    }

    return sorted;
  }

  /// 정렬 변경
  void _changeSort(String sort) {
    setState(() {
      _selectedSort = sort;
      _searchResults = _sortResults(_searchResults);
    });
  }

  /// 인기 검색어 클릭
  void _onPopularKeywordTap(String keyword) {
    _searchController.text = keyword;
    _performSearch(keyword);
  }

  /// 음성 검색 버튼 클릭
  void _onVoiceSearchTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('음성 검색은 추후 구현 예정'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  /// 지도에서 보기 버튼 클릭
  void _onMapViewTap() {
    // 홈 화면으로 이동 (지도 뷰로 전환은 선택사항)
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: AppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.grey900),
          onPressed: () => context.pop(),
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              const Icon(Icons.search, size: 20, color: AppTheme.grey600),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  style: const TextStyle(fontSize: 15, color: AppTheme.black),
                  decoration: const InputDecoration(
                    hintText: '작업명, 농가, 파트너를 검색해보세요',
                    hintStyle: TextStyle(fontSize: 15, color: AppTheme.grey600),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                  textInputAction: TextInputAction.search,
                  onChanged: _performSearch,
                  onSubmitted: _performSearch,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.mic, size: 20, color: AppTheme.grey600),
                onPressed: _onVoiceSearchTap,
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // 검색 전: 인기 검색어 섹션
          if (!_isSearching) _buildPopularKeywords(),

          // 검색 중/후: 필터 바
          if (_isSearching) _buildFilterBar(),

          // 검색 결과 리스트
          Expanded(
            child: _isSearching ? _buildSearchResults() : const SizedBox(),
          ),

          // 하단: "지도에서 보기" 버튼
          if (_isSearching && _searchResults.isNotEmpty) _buildMapViewButton(),
        ],
      ),
    );
  }

  /// 인기 검색어 섹션
  Widget _buildPopularKeywords() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '인기 검색어',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.grey900,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _popularKeywords.map((keyword) {
              return GestureDetector(
                onTap: () => _onPopularKeywordTap(keyword),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.grey200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    keyword,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.grey700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// 필터 바 (정렬)
  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(
          bottom: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: Row(
        children: [
          _buildFilterButton('거리순'),
          const SizedBox(width: 8),
          _buildFilterButton('단가순'),
          const SizedBox(width: 8),
          _buildFilterButton('최신순'),
          const Spacer(),
          Text(
            '${_searchResults.length}개 결과',
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.grey600,
            ),
          ),
        ],
      ),
    );
  }

  /// 필터 버튼
  Widget _buildFilterButton(String label) {
    final isSelected = _selectedSort == label;
    return GestureDetector(
      onTap: () => _changeSort(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.grey900 : AppTheme.grey200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? AppTheme.white : AppTheme.grey700,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  /// 검색 결과 리스트
  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: AppTheme.grey400,
            ),
            const SizedBox(height: 16),
            const Text(
              '검색 결과가 없습니다',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.grey600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '다른 키워드로 검색해보세요',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.grey500,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final job = _searchResults[index];
        return JobCardWidget(
          job: job,
          onTap: () {
            context.pushNamed('job-detail', pathParameters: {'jobId': job.id});
          },
        );
      },
    );
  }

  /// "지도에서 보기" 버튼
  Widget _buildMapViewButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.grey300, width: 1),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          onPressed: _onMapViewTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.grey900,
            foregroundColor: AppTheme.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.map, size: 20),
              SizedBox(width: 8),
              Text(
                '지도에서 보기',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
