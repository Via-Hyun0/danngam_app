# 단감 (Danngam) - Flutter 개발 요구사항 정의서

## 문서 정보
- **버전**: 1.0
- **작성일**: 2025-11-06
- **기반 문서**: PRD_V2.md
- **프로젝트 단계**: Low-fidelity Wireframe

---

# 1. 개요

## 1.1 프로젝트 단계

### Low-fidelity Wireframe
```
목적: 화면 구조, 정보 배치, 기능 흐름 검증
특징:
  - Grayscale만 사용 (컬러 없음)
  - Material Icons만 사용 (이모지 금지)
  - 더미 데이터 사용 (Firebase 연결 없음)
  - 로컬 state만 사용 (Riverpod 미사용)
  - 기본 위젯 활용 (커스텀 최소화)
```

## 1.2 기반 문서

- **PRD_V2.md**: HTML 시안 분석 결과
- **CLAUDE.md**: 프로젝트 기본 가이드
- **STATE_MANAGEMENT.md**: 상태 관리 설계 (나중에 참고)

## 1.3 제약사항

### ❌ 금지
- 컬러 사용 (주황색 #FF774A 포함)
- 이모지 사용 (🌾🚜👨‍🌾 등)
- Riverpod 상태 관리
- Firebase 연결
- 과도한 애니메이션
- 커스텀 UI (HTML 시안의 복잡한 UI)

### ✅ 허용
- Grayscale (흑백)
- Material Icons
- 로컬 state (StatefulWidget, setState)
- 더미 데이터
- 기본 애니메이션 (Flutter 기본 제공)
- Flutter 기본 위젯

---

# 2. Wireframe 제약사항

## 2.1 컬러 규칙

### Grayscale Palette (CLAUDE.md 기준)
```dart
// lib/core/theme/app_theme.dart

static const Color black = Color(0xFF000000);
static const Color grey900 = Color(0xFF212121);
static const Color grey800 = Color(0xFF424242);
static const Color grey700 = Color(0xFF616161);
static const Color grey600 = Color(0xFF757575);
static const Color grey500 = Color(0xFF9E9E9E);
static const Color grey400 = Color(0xFFBDBDBD);
static const Color grey300 = Color(0xFFE0E0E0);
static const Color grey200 = Color(0xFFEEEEEE);
static const Color grey100 = Color(0xFFF5F5F5);
static const Color white = Color(0xFFFFFFFF);
```

### 컬러 매핑 (HTML 시안 → Flutter Wireframe)

| HTML 시안 | 용도 | Wireframe 대체 |
|-----------|------|----------------|
| #FF774A (주황) | Primary, 강조 | grey900 |
| #4CAF50 (녹색) | 진행 중 상태 | grey700 |
| #1976D2 (파란) | 검수 요청 상태 | grey700 |
| #FF3B30 (빨강) | 알림, 배지 | grey900 |
| 카테고리별 컬러 | 라벨 배경 | grey200 |

### 사용 예시
```dart
// ❌ HTML 시안 (컬러)
Container(
  color: Color(0xFFFF774A),
  child: Text('선택', style: TextStyle(color: Colors.white)),
)

// ✅ Wireframe (Grayscale)
Container(
  color: AppTheme.grey900,
  child: Text('선택', style: TextStyle(color: AppTheme.white)),
)
```

## 2.2 아이콘 규칙

### 이모지 → Material Icons 매핑

| HTML 시안 이모지 | 용도 | Material Icon |
|----------------|------|---------------|
| 🌾 | 경운·정지 | `Icons.agriculture` |
| 🌱 | 파종·이식 | `Icons.eco` |
| ☁️ | 방제·시비 | `Icons.cloud` |
| 🍅 | 재배·관리 | `Icons.spa` |
| 🚜 | 수확·운반 | `Icons.local_shipping` |
| 🧰 | 기타 지원 | `Icons.build` |
| 📍 | 위치 | `Icons.location_on` |
| 📅 | 날짜 | `Icons.calendar_today` |
| ⏰ | 시간 | `Icons.access_time` |
| 💰 | 금액 | `Icons.attach_money` |
| 👨‍🌾 | 농가 | `Icons.person` |
| 🌾 | 파트너 | `Icons.work` |
| 🏠 | 홈 | `Icons.home` |
| ➕ | 등록 | `Icons.add` |
| 💬 | 채팅 | `Icons.chat` |
| 📋 | 작업 | `Icons.assignment` |
| 👤 | MY | `Icons.person_outline` |
| 🔍 | 검색 | `Icons.search` |
| 🔔 | 알림 | `Icons.notifications` |
| ◉ | 현재 위치 | `Icons.my_location` |
| ⊕ | 지도 선택 | `Icons.add_location` |
| 🎤 | 음성 인식 | `Icons.mic` |
| 📷 | 사진 첨부 | `Icons.camera_alt` |
| 📎 | 파일 첨부 | `Icons.attach_file` |

### 사용 예시
```dart
// ❌ HTML 시안 (이모지)
Text('🌾', style: TextStyle(fontSize: 32))

// ✅ Wireframe (Material Icon)
Icon(Icons.agriculture, size: 32, color: AppTheme.grey700)
```

---

# 3. HTML 시안 vs Flutter 구현 차이점

## 3.1 달력 (Calendar)

### HTML 시안
- 커스텀 달력 UI
- 그리드 레이아웃 (7열)
- 범위 선택 (시작/종료/중간)
- 색상: 선택 날짜 주황색

### Flutter 구현
```dart
// showDatePicker 사용 (Material Design)
final DateTime? startDate = await showDatePicker(
  context: context,
  initialDate: DateTime.now(),
  firstDate: DateTime.now(),
  lastDate: DateTime.now().add(Duration(days: 365)),
);

final DateTime? endDate = await showDatePicker(
  context: context,
  initialDate: startDate ?? DateTime.now(),
  firstDate: startDate ?? DateTime.now(),
  lastDate: DateTime.now().add(Duration(days: 365)),
);
```

**차이점**:
- Flutter 기본 DatePicker는 단일 날짜 선택
- 범위 선택: 시작/종료 2번 호출
- 색상: Grayscale로 자동 적용

## 3.2 드롭다운 (Dropdown)

### HTML 시안
- 커스텀 드롭다운 메뉴
- absolute 위치
- 애니메이션

### Flutter 구현
```dart
// Option 1: DropdownButton
DropdownButton<String>(
  value: selectedValue,
  items: [
    DropdownMenuItem(value: 'distance', child: Text('거리순')),
    DropdownMenuItem(value: 'price', child: Text('단가순')),
    DropdownMenuItem(value: 'latest', child: Text('최신순')),
  ],
  onChanged: (value) => setState(() => selectedValue = value),
)

// Option 2: BottomSheet (모바일 친화적)
showModalBottomSheet(
  context: context,
  builder: (context) => ListView(
    children: [
      ListTile(title: Text('거리순'), onTap: () {}),
      ListTile(title: Text('단가순'), onTap: () {}),
      ListTile(title: Text('최신순'), onTap: () {}),
    ],
  ),
)
```

**권장**: BottomSheet (모바일 UX)

## 3.3 드래그 패널 (Draggable Panel)

### HTML 시안
- 지도 하단 드래그 패널
- collapsed / expanded 상태
- CSS transform

### Flutter 구현
```dart
DraggableScrollableSheet(
  initialChildSize: 0.3,  // collapsed
  minChildSize: 0.3,
  maxChildSize: 0.9,      // expanded
  builder: (context, scrollController) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: ListView(
        controller: scrollController,
        children: [
          // 핸들 바
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.grey400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // 작업 카드 리스트
          ...jobCards,
        ],
      ),
    );
  },
)
```

## 3.4 음성 인식 (Voice Recognition)

### HTML 시안
- Web Speech API
- 실시간 음성 → 텍스트 변환
- pulse 애니메이션

### Flutter 구현 (Wireframe 단계)
```dart
// 버튼만 구현, 기능은 비활성화
IconButton(
  icon: Icon(Icons.mic, color: AppTheme.grey600),
  onPressed: () {
    // TODO: 음성 인식 기능 (나중에 구현)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('음성 인식 기능은 추후 구현 예정입니다')),
    );
  },
)
```

**참고**: 실제 구현 시 `speech_to_text` 패키지 사용

## 3.5 지도 (Map)

### HTML 시안
- 커스텀 지도 UI
- 절대 위치 마커 (mapX, mapY)
- CSS transform

### Flutter 구현 (Wireframe 단계)

#### Option 1: 더미 이미지 (권장)
```dart
Stack(
  children: [
    // 배경 (회색)
    Container(color: AppTheme.grey200),

    // 더미 마커들
    Positioned(
      left: 100,
      top: 150,
      child: Icon(Icons.location_on, color: AppTheme.grey900, size: 40),
    ),

    // 현재 위치
    Center(
      child: Icon(Icons.my_location, color: AppTheme.grey700, size: 24),
    ),
  ],
)
```

#### Option 2: google_maps_flutter (나중에)
```dart
GoogleMap(
  initialCameraPosition: CameraPosition(
    target: LatLng(35.8242, 127.1479),
    zoom: 13,
  ),
  markers: markers,
)
```

**Wireframe**: Option 1 사용 (더미 이미지)

---

# 4. 화면별 구현 요구사항

## 4.1 홈 화면 (작업 찾기)

### 파일 위치
- `lib/features/home/views/home_screen.dart`

### 위젯 구조
```dart
Scaffold(
  appBar: AppBarWithLocation(
    location: '전북 전주시',
    onLocationTap: () => _showLocationPicker(context),
    actions: [
      IconButton(icon: Icon(Icons.search), onPressed: () {}),
      IconButton(
        icon: Stack(
          children: [
            Icon(Icons.notifications),
            // 배지 (조건부)
            if (hasNotification)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppTheme.grey900,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
        onPressed: () {},
      ),
    ],
  ),
  body: Column(
    children: [
      // 카테고리 탭 (횡스크롤)
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: categories.map((cat) => CategoryChip(
            label: cat,
            isSelected: selectedCategory == cat,
            onTap: () => setState(() => selectedCategory = cat),
          )).toList(),
        ),
      ),

      // 뷰 전환 + 정렬 바
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 뷰 토글
            Container(
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.list),
                    color: viewMode == ViewMode.list ? AppTheme.grey900 : AppTheme.grey500,
                    onPressed: () => setState(() => viewMode = ViewMode.list),
                  ),
                  IconButton(
                    icon: Icon(Icons.map),
                    color: viewMode == ViewMode.map ? AppTheme.grey900 : AppTheme.grey500,
                    onPressed: () => setState(() => viewMode = ViewMode.map),
                  ),
                ],
              ),
            ),

            // 정렬 드롭다운
            TextButton(
              onPressed: _showSortBottomSheet,
              child: Row(
                children: [
                  Text(sortLabel),
                  Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ],
        ),
      ),

      // 뷰 영역
      Expanded(
        child: viewMode == ViewMode.list
            ? JobListView(jobs: filteredJobs)
            : JobMapView(jobs: filteredJobs),
      ),
    ],
  ),
  bottomNavigationBar: RootTab(currentIndex: 0),
)
```

### 더미 데이터
```dart
// lib/core/utils/dummy_data.dart

final List<Job> dummyJobs = [
  Job(
    id: 'job1',
    category: '수확·운반',
    title: '벼 수확 대행',
    farmName: '행복농장',
    location: '전북 익산시 삼기면',
    date: '11.13~11.15',
    time: '약 8시간',
    price: '35만원',
    distance: 12.5,
    status: 'pending',
  ),
  // ... 총 15개
];
```

### 필터링 로직
```dart
List<Job> get filteredJobs {
  return dummyJobs.where((job) {
    // 카테고리 필터
    if (selectedCategory != null && selectedCategory != '전체') {
      if (job.category != selectedCategory) return false;
    }
    return true;
  }).toList()
    ..sort((a, b) {
      // 정렬
      switch (sortBy) {
        case 'distance':
          return a.distance.compareTo(b.distance);
        case 'price':
          return double.parse(a.price.replaceAll('만원', ''))
              .compareTo(double.parse(b.price.replaceAll('만원', '')));
        case 'latest':
          return b.id.compareTo(a.id);
        default:
          return 0;
      }
    });
}
```

### JobCard 위젯
```dart
// lib/features/home/components/job_card_widget.dart

class JobCard extends StatelessWidget {
  final Job job;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: () => context.push('/job/${job.id}'),
        child: Padding(
          padding: EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 카테고리 라벨 (Grayscale)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.grey200,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      job.category,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),

                  // 단가
                  Text(
                    job.price,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.grey900,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 6),

              // 작업 제목
              Text(
                job.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),

              SizedBox(height: 4),

              // 농장명
              Text(
                job.farmName,
                style: TextStyle(fontSize: 13, color: AppTheme.grey600),
              ),

              SizedBox(height: 10),

              Divider(height: 1, color: AppTheme.grey200),

              SizedBox(height: 10),

              // 메타 정보
              Row(
                children: [
                  Icon(Icons.location_on, size: 14, color: AppTheme.grey600),
                  SizedBox(width: 4),
                  Text(job.location, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),

                  SizedBox(width: 12),

                  Icon(Icons.calendar_today, size: 14, color: AppTheme.grey600),
                  SizedBox(width: 4),
                  Text(job.date, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),

                  SizedBox(width: 12),

                  Icon(Icons.access_time, size: 14, color: AppTheme.grey600),
                  SizedBox(width: 4),
                  Text(job.time, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),
                ],
              ),

              SizedBox(height: 8),

              // 거리 배지
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.grey300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${job.distance}km',
                  style: TextStyle(fontSize: 12, color: AppTheme.grey700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 지도 뷰 (더미)
```dart
// lib/features/home/components/job_map_view.dart

class JobMapView extends StatelessWidget {
  final List<Job> jobs;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 배경 (회색)
        Container(color: AppTheme.grey200),

        // 더미 마커들 (랜덤 위치)
        ...jobs.take(5).map((job) => Positioned(
          left: Random().nextDouble() * 300,
          top: Random().nextDouble() * 400,
          child: Icon(Icons.location_on, color: AppTheme.grey900, size: 40),
        )),

        // 현재 위치
        Center(
          child: Icon(Icons.my_location, color: AppTheme.grey700, size: 24),
        ),

        // 우측 상단: 내 위치 새로고침
        Positioned(
          top: 16,
          right: 16,
          child: FloatingActionButton(
            mini: true,
            backgroundColor: AppTheme.white,
            onPressed: () {},
            child: Icon(Icons.my_location, color: AppTheme.grey900),
          ),
        ),

        // 하단 드래그 패널
        DraggableScrollableSheet(
          initialChildSize: 0.3,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: ListView(
                controller: scrollController,
                children: [
                  // 핸들 바
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: AppTheme.grey400,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),

                  // 헤더
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '내 주변 작업 ${jobs.length}건',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                  ),

                  SizedBox(height: 8),

                  // 작업 카드 (간소화)
                  ...jobs.map((job) => CompactJobCard(job: job)),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
```

---

## 4.2 작업 탭

### 파일 위치
- `lib/features/partners/views/partners_screen.dart`
- `lib/features/partners/views/dialogs/work_start_dialog.dart`
- `lib/features/partners/views/work_log_bottom_sheet.dart`
- `lib/features/partners/views/work_detail_bottom_sheet.dart`

### 위젯 구조
```dart
Scaffold(
  appBar: AppBar(
    title: Text('작업'),
    bottom: TabBar(
      controller: _tabController,
      tabs: [
        Tab(text: '진행 중'),
        Tab(text: '완료'),
      ],
    ),
  ),
  body: Column(
    children: [
      // 필터 탭
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            FilterChip(
              label: Text('전체'),
              selected: filter == 'all',
              onSelected: (selected) => setState(() => filter = 'all'),
            ),
            SizedBox(width: 8),
            FilterChip(
              label: Text('농가'),
              selected: filter == 'farm',
              onSelected: (selected) => setState(() => filter = 'farm'),
            ),
            SizedBox(width: 8),
            FilterChip(
              label: Text('파트너'),
              selected: filter == 'partner',
              onSelected: (selected) => setState(() => filter = 'partner'),
            ),
          ],
        ),
      ),

      // 알림 배너
      if (_hasTodayWork())
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.notifications, color: AppTheme.grey700),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '오늘의 작업',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    Text(
                      '오늘 총 2건의 작업이 예정되어 있습니다',
                      style: TextStyle(fontSize: 12, color: AppTheme.grey700),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppTheme.grey600),
            ],
          ),
        ),

      SizedBox(height: 16),

      // 작업 리스트
      Expanded(
        child: TabBarView(
          controller: _tabController,
          children: [
            WorkListView(works: inProgressWorks, filter: filter),
            WorkListView(works: completedWorks, filter: filter),
          ],
        ),
      ),
    ],
  ),
  bottomNavigationBar: RootTab(currentIndex: 3),
)
```

### 작업 카드 (WorkCard)
```dart
class WorkCard extends StatelessWidget {
  final Work work;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 역할 배지
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: work.role == 'farm' ? AppTheme.grey200 : AppTheme.grey100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    work.role == 'farm' ? '농가' : '파트너',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey700,
                    ),
                  ),
                ),

                // 상태 배지
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(work.status),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _getStatusLabel(work.status),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8),

            // 작업 제목
            Row(
              children: [
                Icon(
                  work.role == 'farm' ? Icons.agriculture : Icons.work,
                  size: 20,
                  color: AppTheme.grey700,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    work.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            // 메타 정보
            Row(
              children: [
                Icon(Icons.location_on, size: 14, color: AppTheme.grey600),
                SizedBox(width: 4),
                Text(work.location, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 14, color: AppTheme.grey600),
                SizedBox(width: 4),
                Text(work.dateRange, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.person, size: 14, color: AppTheme.grey600),
                SizedBox(width: 4),
                Text(work.partnerName, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),
              ],
            ),

            SizedBox(height: 12),
            Divider(height: 1, color: AppTheme.grey200),
            SizedBox(height: 12),

            // 액션 버튼
            Row(
              children: _buildActionButtons(context, work),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActionButtons(BuildContext context, Work work) {
    if (work.role == 'farm') {
      return [
        Expanded(
          child: OutlinedButton(
            onPressed: () => _showWorkDetail(context, work),
            child: Text('작업 기록 보기'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.grey900,
              side: BorderSide(color: AppTheme.grey300),
            ),
          ),
        ),
      ];
    } else {
      // 파트너
      if (work.status == 'today') {
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: () => _showWorkStartDialog(context, work),
              child: Text('작업 시작하기'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey900,
                foregroundColor: AppTheme.white,
              ),
            ),
          ),
        ];
      } else if (work.status == 'in-progress') {
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: () => _showWorkLogSheet(context, work),
              child: Text('작업 기록하기'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey900,
                foregroundColor: AppTheme.white,
              ),
            ),
          ),
        ];
      } else if (work.status == 'inspection') {
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: null,
              child: Text('검수 중'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.grey200,
                foregroundColor: AppTheme.grey600,
              ),
            ),
          ),
        ];
      }
    }
    return [];
  }
}
```

### 작업 시작 다이얼로그
```dart
// lib/features/partners/views/dialogs/work_start_dialog.dart

class WorkStartDialog extends StatefulWidget {
  final Work work;

  @override
  _WorkStartDialogState createState() => _WorkStartDialogState();
}

class _WorkStartDialogState extends State<WorkStartDialog> {
  final List<bool> checklist = [false, false, false];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('작업 시작'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('작업 정보', style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 8),
            _buildInfoRow(Icons.location_on, widget.work.location),
            _buildInfoRow(Icons.calendar_today, widget.work.dateRange),
            _buildInfoRow(Icons.person, '의뢰인: ${widget.work.partnerName}'),
            _buildInfoRow(Icons.attach_money, '시급: ${widget.work.hourlyRate}만원/시간'),

            SizedBox(height: 16),

            Text('작업 전 체크리스트', style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 8),
            CheckboxListTile(
              title: Text('작업 위치 및 범위 확인', style: TextStyle(fontSize: 14)),
              value: checklist[0],
              onChanged: (value) => setState(() => checklist[0] = value!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            CheckboxListTile(
              title: Text('장비 및 도구 점검 완료', style: TextStyle(fontSize: 14)),
              value: checklist[1],
              onChanged: (value) => setState(() => checklist[1] = value!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            CheckboxListTile(
              title: Text('안전 수칙 숙지', style: TextStyle(fontSize: 14)),
              value: checklist[2],
              onChanged: (value) => setState(() => checklist[2] = value!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),

            SizedBox(height: 16),

            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, size: 18, color: AppTheme.grey700),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '안내\n- 작업 일지를 꼼꼼히 기록\n- 현장 사진 첨부 권장\n- 작업 완료 후 검수 요청',
                      style: TextStyle(fontSize: 13, color: AppTheme.grey700),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('취소'),
        ),
        ElevatedButton(
          onPressed: checklist.every((c) => c)
              ? () {
                  Navigator.pop(context);
                  // TODO: 작업 상태 변경 (today → in-progress)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('작업이 시작되었습니다')),
                  );
                }
              : null,
          child: Text('시작하기'),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.grey600),
          SizedBox(width: 8),
          Text(text, style: TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
```

### 작업 일지 Bottom Sheet
```dart
// lib/features/partners/views/work_log_bottom_sheet.dart

class WorkLogBottomSheet extends StatefulWidget {
  final Work work;

  @override
  _WorkLogBottomSheetState createState() => _WorkLogBottomSheetState();
}

class _WorkLogBottomSheetState extends State<WorkLogBottomSheet> {
  DateTime selectedDate = DateTime.now();
  int hours = 0;
  int minutes = 0;
  double progress = 0;
  TextEditingController contentController = TextEditingController();
  bool isCompleted = false;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // 헤더
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppTheme.grey200)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '작업 일지 기록',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.grey900,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // 내용
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: EdgeInsets.all(20),
                  children: [
                    // 작업 요약
                    Text('작업 요약', style: TextStyle(fontWeight: FontWeight.w700)),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.grey100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          _buildSummaryRow('위치', widget.work.location),
                          _buildSummaryRow('진행률', '${widget.work.progress}%'),
                          _buildSummaryRow('시급', '${widget.work.hourlyRate}만원 × ${widget.work.totalHours}시간'),
                          _buildSummaryRow('예상 총액', '${widget.work.totalCost}만원'),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    // 작업 날짜
                    Text('작업 날짜', style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime.now().subtract(Duration(days: 30)),
                          lastDate: DateTime.now(),
                        );
                        if (date != null) {
                          setState(() => selectedDate = date);
                        }
                      },
                      child: InputDecorator(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                        child: Text('${selectedDate.year}.${selectedDate.month.toString().padLeft(2, '0')}.${selectedDate.day.toString().padLeft(2, '0')}'),
                      ),
                    ),

                    SizedBox(height: 20),

                    // 오늘 작업 시간
                    Text('오늘 작업 시간', style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              labelText: '시간',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) => hours = int.tryParse(value) ?? 0,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              labelText: '분',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) => minutes = int.tryParse(value) ?? 0,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    // 작업 진행률
                    Text('작업 진행률', style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: progress,
                            min: 0,
                            max: 100,
                            divisions: 20,
                            label: '${progress.toInt()}%',
                            onChanged: (value) => setState(() => progress = value),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text('${progress.toInt()}%', style: TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),

                    SizedBox(height: 20),

                    // 작업 내용
                    Text('작업 내용', style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    TextField(
                      controller: contentController,
                      decoration: InputDecoration(
                        hintText: '작업 내용을 입력하세요',
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.mic, color: AppTheme.grey600),
                          onPressed: () {
                            // TODO: 음성 인식 (나중에)
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('음성 인식 기능은 추후 구현 예정입니다')),
                            );
                          },
                        ),
                      ),
                      maxLines: 5,
                    ),

                    SizedBox(height: 20),

                    // 현장 사진 첨부
                    Text('현장 사진 첨부', style: TextStyle(fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        _buildPhotoPlaceholder(),
                        SizedBox(width: 12),
                        _buildPhotoPlaceholder(),
                        SizedBox(width: 12),
                        _buildPhotoPlaceholder(),
                      ],
                    ),

                    SizedBox(height: 20),

                    // 완료 체크
                    CheckboxListTile(
                      title: Text('오늘 작업을 완료로 표시'),
                      value: isCompleted,
                      onChanged: (value) {
                        setState(() {
                          isCompleted = value!;
                          if (isCompleted) {
                            progress = 100;
                          }
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),

                    SizedBox(height: 20),

                    // 저장 버튼
                    ElevatedButton(
                      onPressed: () {
                        // TODO: 저장 로직
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('작업 일지가 저장되었습니다')),
                        );
                      },
                      child: Text('저장하기'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.grey900,
                        foregroundColor: AppTheme.white,
                        minimumSize: Size(double.infinity, 48),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: AppTheme.grey700)),
          Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildPhotoPlaceholder() {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.grey300, width: 2, style: BorderStyle.values[1]), // dashed
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.camera_alt, size: 32, color: AppTheme.grey400),
    );
  }
}
```

---

## 4.3 작업 등록 (7단계)

### 파일 위치
- `lib/features/job_create/views/job_create_screen.dart`

### 상태 관리
```dart
class _JobCreateScreenState extends State<JobCreateScreen> {
  int currentStep = 0;
  final int totalSteps = 7;

  // Step 1
  String jobName = '';
  String category = '';

  // Step 2
  String location = '';

  // Step 3
  List<String> selectedMachines = [];

  // Step 4
  DateTime? startDate;
  DateTime? endDate;
  bool flexibleSchedule = false;

  // Step 5
  String priceType = 'area'; // area, time, job
  double? area;
  double? hours;
  double price = 0;
  String? duration;

  // Step 6
  String? description;
  List<String> equipment = [];
  List<String> preferences = [];
  List<String> provisions = [];
  int photoCount = 0;

  // ...
}
```

### 위젯 구조
```dart
Scaffold(
  appBar: AppBar(
    leading: IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: currentStep > 0 ? _previousStep : () => Navigator.pop(context),
    ),
    title: Row(
      children: [
        Expanded(
          child: LinearProgressIndicator(
            value: (currentStep + 1) / totalSteps,
            backgroundColor: AppTheme.grey200,
            valueColor: AlwaysStoppedAnimation(AppTheme.grey900),
          ),
        ),
        SizedBox(width: 12),
        Text('${currentStep + 1}/$totalSteps', style: TextStyle(fontSize: 13)),
      ],
    ),
  ),
  body: Column(
    children: [
      Expanded(
        child: _buildStepContent(),
      ),

      // 하단 버튼
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: _canProceed() ? _nextStep : null,
          child: Text(currentStep == totalSteps - 1 ? '등록 완료' : '다음'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.grey900,
            foregroundColor: AppTheme.white,
            minimumSize: Size(double.infinity, 48),
          ),
        ),
      ),
    ],
  ),
)
```

### Step 1: 작업 종류
```dart
Widget _buildStep1() {
  return SingleChildScrollView(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '의뢰할 작업의 종류를\n선택해주세요',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),

        SizedBox(height: 32),

        TextField(
          decoration: InputDecoration(
            hintText: '예: 콤바인 벼 수확 작업 / 과수원 방제 작업',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) => setState(() => jobName = value),
        ),

        SizedBox(height: 16),

        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            _buildCategoryCard('경운·정지 작업', Icons.agriculture, '로터베이터, 도저 작업 등'),
            _buildCategoryCard('파종·이식 작업', Icons.eco, '이앙, 정식 등'),
            _buildCategoryCard('방제·시비 작업', Icons.cloud, '드론 방제, 비료 살포 등'),
            _buildCategoryCard('재배·관리 작업', Icons.spa, '제초, 전정 등'),
            _buildCategoryCard('수확·운반 작업', Icons.local_shipping, '콤바인, 감자 수확 등'),
            _buildCategoryCard('기타 지원 작업', Icons.build, '장비 점검, 운반 지원 등'),
          ],
        ),
      ],
    ),
  );
}

Widget _buildCategoryCard(String title, IconData icon, String caption) {
  final isSelected = category == title;
  return InkWell(
    onTap: () => setState(() => category = title),
    child: Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(16),
        color: isSelected ? AppTheme.grey100 : AppTheme.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: AppTheme.grey700),
          SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppTheme.grey900,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4),
          Text(
            caption,
            style: TextStyle(fontSize: 12, color: AppTheme.grey600),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
```

### Step 4: 일정 선택 (showDatePicker 사용)
```dart
Widget _buildStep4() {
  return SingleChildScrollView(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '작업 일정은\n언제인가요?',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),

        SizedBox(height: 32),

        // 시작 날짜
        InkWell(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365)),
            );
            if (date != null) {
              setState(() => startDate = date);
            }
          },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: '시작 날짜',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.calendar_today),
            ),
            child: Text(
              startDate != null
                  ? '${startDate!.year}.${startDate!.month.toString().padLeft(2, '0')}.${startDate!.day.toString().padLeft(2, '0')}'
                  : '날짜 선택',
            ),
          ),
        ),

        SizedBox(height: 16),

        // 종료 날짜
        InkWell(
          onTap: startDate != null
              ? () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: startDate!,
                    firstDate: startDate!,
                    lastDate: startDate!.add(Duration(days: 30)),
                  );
                  if (date != null) {
                    setState(() => endDate = date);
                  }
                }
              : null,
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: '종료 날짜',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.calendar_today),
            ),
            child: Text(
              endDate != null
                  ? '${endDate!.year}.${endDate!.month.toString().padLeft(2, '0')}.${endDate!.day.toString().padLeft(2, '0')}'
                  : '날짜 선택',
            ),
          ),
        ),

        SizedBox(height: 16),

        // 유연한 일정
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              CheckboxListTile(
                title: Text('날씨나 일정에 따라 조정 가능'),
                subtitle: Text('대행자와 일정을 유연하게 조율할 수 있습니다'),
                value: flexibleSchedule,
                onChanged: (value) => setState(() => flexibleSchedule = value!),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
        ),

        SizedBox(height: 16),

        // 선택 요약
        if (startDate != null && endDate != null)
          Text(
            '선택: ${startDate!.month}월 ${startDate!.day}일 - ${endDate!.month}월 ${endDate!.day}일',
            style: TextStyle(fontSize: 14, color: AppTheme.grey700),
          ),
      ],
    ),
  );
}
```

### Step 5: 단가 입력 (실시간 계산)
```dart
Widget _buildStep5() {
  return SingleChildScrollView(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '작업 규모와\n단가 기준을 입력해주세요',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),

        SizedBox(height: 32),

        Text('단가 기준 선택', style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 8),

        // 단가 기준 탭
        Container(
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.all(4),
          child: Row(
            children: [
              Expanded(
                child: _buildPriceTypeTab('area', '면적 단가\n(ha당)'),
              ),
              Expanded(
                child: _buildPriceTypeTab('time', '시간 단가\n(시간당)'),
              ),
              Expanded(
                child: _buildPriceTypeTab('job', '건당 단가'),
              ),
            ],
          ),
        ),

        SizedBox(height: 24),

        // 입력 필드 (priceType에 따라 동적 변경)
        if (priceType == 'area') ...[
          TextField(
            decoration: InputDecoration(
              labelText: '작업 면적',
              suffixText: 'ha',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => area = double.tryParse(value)),
          ),
          SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              labelText: '면적당 단가',
              suffixText: '만원 / ha',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => price = double.tryParse(value) ?? 0),
          ),
          SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              labelText: '예상 작업 시간',
              hintText: '예: 약 4시간',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() => duration = value),
          ),
        ] else if (priceType == 'time') ...[
          TextField(
            decoration: InputDecoration(
              labelText: '예상 작업 시간',
              suffixText: '시간',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => hours = double.tryParse(value)),
          ),
          SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              labelText: '시간당 단가',
              suffixText: '만원 / 시간',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => price = double.tryParse(value) ?? 0),
          ),
        ] else if (priceType == 'job') ...[
          TextField(
            decoration: InputDecoration(
              labelText: '건당 단가',
              suffixText: '만원 / 건',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => price = double.tryParse(value) ?? 0),
          ),
        ],

        SizedBox(height: 24),

        // 안내
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.grey200),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, size: 18, color: AppTheme.grey700),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  '입력한 기준(면적·시간·건당)에 따라 총 예상 금액이 계산됩니다.',
                  style: TextStyle(fontSize: 13, color: AppTheme.grey700),
                ),
              ),
            ],
          ),
        ),

        // 총 예상 금액 (실시간 계산)
        if (_calculateTotalAmount() > 0) ...[
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.grey100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.grey300, width: 2),
            ),
            child: Center(
              child: Text(
                '총 예상 금액: ${_calculateTotalAmount().toStringAsFixed(1)}만원',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey900,
                ),
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

Widget _buildPriceTypeTab(String type, String label) {
  final isSelected = priceType == type;
  return InkWell(
    onTap: () => setState(() => priceType = type),
    child: Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.white : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        boxShadow: isSelected
            ? [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]
            : [],
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppTheme.grey900 : AppTheme.grey700,
        ),
      ),
    ),
  );
}

double _calculateTotalAmount() {
  if (priceType == 'area' && area != null && price > 0) {
    return area! * price;
  } else if (priceType == 'time' && hours != null && price > 0) {
    return hours! * price;
  } else if (priceType == 'job' && price > 0) {
    return price;
  }
  return 0;
}
```

### Step 7: 요약
```dart
Widget _buildStep7() {
  return SingleChildScrollView(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '등록 내용을\n확인해주세요',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppTheme.grey900,
          ),
        ),

        SizedBox(height: 24),

        // 기본 정보
        _buildSummaryCard(
          '기본 정보',
          [
            ['작업명', jobName],
            ['카테고리', category],
          ],
          onEdit: () => setState(() => currentStep = 0),
        ),

        // 위치 및 일정
        _buildSummaryCard(
          '위치 및 일정',
          [
            ['작업 위치', location],
            ['필요 기계', selectedMachines.join(', ')],
            ['작업 기간', '${startDate!.month}.${startDate!.day} - ${endDate!.month}.${endDate!.day}'],
            ['일정 조정', flexibleSchedule ? '유연함' : '고정'],
          ],
          onEdit: () => setState(() => currentStep = 1),
        ),

        // 규모 및 단가
        _buildSummaryCard(
          '규모 및 단가',
          [
            ['단가 기준', _getPriceTypeLabel()],
            if (priceType == 'area') ...[
              ['작업 면적', '$area ha'],
              ['면적당 단가', '$price만원 / ha'],
            ] else if (priceType == 'time') ...[
              ['예상 작업 시간', '$hours시간'],
              ['시간당 단가', '$price만원 / 시간'],
            ] else if (priceType == 'job') ...[
              ['건당 단가', '$price만원 / 건'],
            ],
            ['총 예상 금액', '${_calculateTotalAmount().toStringAsFixed(1)}만원'],
          ],
          onEdit: () => setState(() => currentStep = 4),
          highlightLast: true,
        ),

        // 추가 정보
        if (provisions.isNotEmpty || photoCount > 0)
          _buildSummaryCard(
            '추가 정보',
            [
              if (provisions.isNotEmpty) ['제공 항목', provisions.join(', ')],
              if (photoCount > 0) ['첨부 사진', '$photoCount장'],
            ],
            onEdit: () => setState(() => currentStep = 5),
          ),
      ],
    ),
  );
}

Widget _buildSummaryCard(String title, List<List<String>> rows, {VoidCallback? onEdit, bool highlightLast = false}) {
  return Container(
    margin: EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: AppTheme.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppTheme.grey200),
    ),
    child: Column(
      children: [
        // 헤더
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppTheme.grey200)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.grey700,
                ),
              ),
              if (onEdit != null)
                TextButton(
                  onPressed: onEdit,
                  child: Row(
                    children: [
                      Text('수정', style: TextStyle(color: AppTheme.grey900)),
                      SizedBox(width: 4),
                      Icon(Icons.edit, size: 16, color: AppTheme.grey900),
                    ],
                  ),
                ),
            ],
          ),
        ),

        // 행
        ...rows.asMap().entries.map((entry) {
          final index = entry.key;
          final row = entry.value;
          final isLast = highlightLast && index == rows.length - 1;

          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: index < rows.length - 1
                  ? Border(bottom: BorderSide(color: AppTheme.grey100))
                  : null,
              color: isLast ? AppTheme.grey100 : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  row[0],
                  style: TextStyle(
                    fontSize: 14,
                    color: isLast ? AppTheme.grey900 : AppTheme.grey700,
                    fontWeight: isLast ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
                Expanded(
                  child: Text(
                    row[1],
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: isLast ? 18 : 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.grey900,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    ),
  );
}
```

---

## 4.4 채팅

### 파일 위치
- `lib/features/chats/views/chats_screen.dart`
- `lib/features/chats/views/chat_room_screen.dart`

### 채팅 리스트
```dart
Scaffold(
  appBar: AppBar(
    title: Text('채팅'),
    actions: [
      IconButton(icon: Icon(Icons.search), onPressed: () {}),
      IconButton(icon: Icon(Icons.filter_list), onPressed: () {}),
    ],
  ),
  body: Column(
    children: [
      // 상단 탭
      TabBar(
        controller: _tabController,
        tabs: [
          Tab(text: '전체'),
          Tab(text: '농가'),
          Tab(text: '파트너'),
        ],
      ),

      // 안 읽음 토글
      Padding(
        padding: EdgeInsets.all(8),
        child: Row(
          children: [
            Checkbox(
              value: showUnreadOnly,
              onChanged: (value) => setState(() => showUnreadOnly = value!),
            ),
            Text('안 읽은 채팅만 보기'),
          ],
        ),
      ),

      // 채팅 리스트
      Expanded(
        child: ListView.builder(
          itemCount: filteredChats.length,
          itemBuilder: (context, index) {
            final chat = filteredChats[index];
            return ChatListItem(
              chat: chat,
              onTap: () => context.push('/chats/${chat.id}'),
            );
          },
        ),
      ),
    ],
  ),
  bottomNavigationBar: RootTab(currentIndex: 2),
)
```

### ChatListItem
```dart
class ChatListItem extends StatelessWidget {
  final ChatRoom chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppTheme.grey100)),
        ),
        child: Row(
          children: [
            // 아이콘
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppTheme.grey100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      _getCategoryIcon(chat.categoryIcon),
                      size: 26,
                      color: AppTheme.grey700,
                    ),
                  ),

                  // 역할 배지
                  Positioned(
                    bottom: -4,
                    right: -4,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppTheme.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.white, width: 2),
                      ),
                      child: Icon(
                        chat.role == 'farm' ? Icons.person : Icons.work,
                        size: 11,
                        color: AppTheme.grey700,
                      ),
                    ),
                  ),

                  // 안읽음 표시
                  if (chat.unread)
                    Positioned(
                      top: -2,
                      right: -2,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppTheme.grey900,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            SizedBox(width: 14),

            // 내용
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              chat.jobTitle,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: chat.unread ? FontWeight.w700 : FontWeight.w600,
                                color: AppTheme.grey900,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              chat.location,
                              style: TextStyle(fontSize: 12, color: AppTheme.grey500),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 8),

                      Text(
                        chat.lastMessageTime,
                        style: TextStyle(fontSize: 12, color: AppTheme.grey400),
                      ),
                    ],
                  ),

                  SizedBox(height: 6),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          style: TextStyle(fontSize: 13, color: AppTheme.grey500),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      SizedBox(width: 8),

                      // 상태 라벨
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getStatusColor(chat.status),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _getStatusLabel(chat.status),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.grey900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### 채팅방 화면 (간소화)
```dart
// Wireframe: 메시지 UI만 구현, 신청 카드는 나중에
Scaffold(
  appBar: AppBar(
    leading: IconButton(icon: Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(chatRoom.jobTitle, style: TextStyle(fontSize: 16)),
        Text(
          '${_getStatusLabel(chatRoom.status)} · 신청자 ${chatRoom.applicantCount}명',
          style: TextStyle(fontSize: 12, color: AppTheme.grey600),
        ),
      ],
    ),
    actions: [
      IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
    ],
  ),
  body: Column(
    children: [
      // 메시지 리스트
      Expanded(
        child: ListView.builder(
          padding: EdgeInsets.all(20),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];
            return MessageBubble(message: message);
          },
        ),
      ),

      // 빠른 답장 (조건부)
      if (showQuickReplies)
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.grey100,
            border: Border(top: BorderSide(color: AppTheme.grey200)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('빠른 답장', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              SizedBox(height: 8),
              ...quickReplies.map((reply) => TextButton(
                onPressed: () => _sendQuickReply(reply),
                child: Text(reply, style: TextStyle(fontSize: 13)),
                style: TextButton.styleFrom(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                ),
              )),
            ],
          ),
        ),

      // 입력 영역
      Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.white,
          border: Border(top: BorderSide(color: AppTheme.grey200)),
        ),
        child: Row(
          children: [
            IconButton(icon: Icon(Icons.attach_file), onPressed: () {}),
            IconButton(icon: Icon(Icons.location_on), onPressed: () {}),

            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: '메시지를 입력하세요...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 1,
              ),
            ),

            SizedBox(width: 8),

            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.grey900,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_upward, color: AppTheme.white, size: 16),
            ),
          ],
        ),
      ),
    ],
  ),
)
```

---

# 5. 공통 컴포넌트

## 5.1 RootTab (하단 네비게이션)

```dart
// lib/core/widgets/root_tab.dart

class RootTab extends StatelessWidget {
  final int currentIndex;

  const RootTab({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppTheme.grey900,
      unselectedItemColor: AppTheme.grey500,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: '홈',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add),
          label: '등록',
        ),
        BottomNavigationBarItem(
          icon: Stack(
            children: [
              Icon(Icons.chat),
              // 배지 (조건부)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppTheme.grey900,
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    '3',
                    style: TextStyle(fontSize: 10, color: AppTheme.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          label: '채팅',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment),
          label: '작업',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'MY',
        ),
      ],
      onTap: (index) {
        // 라우팅 로직
        switch (index) {
          case 0:
            context.go('/home');
            break;
          case 1:
            context.push('/job-create');
            break;
          case 2:
            context.go('/chats');
            break;
          case 3:
            context.go('/partners');
            break;
          case 4:
            context.go('/my');
            break;
        }
      },
    );
  }
}
```

## 5.2 CategoryChip

```dart
// lib/core/widgets/category_chip.dart

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.grey900 : AppTheme.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.grey900 : AppTheme.grey300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? AppTheme.white : AppTheme.grey700,
          ),
        ),
      ),
    );
  }
}
```

---

# 6. 데이터 모델 (더미)

## 6.1 Job

```dart
// lib/shared/models/job.dart

class Job {
  final String id;
  final String category;
  final String title;
  final String farmName;
  final String location;
  final String date;
  final String time;
  final String price;
  final double distance;
  final String status;

  Job({
    required this.id,
    required this.category,
    required this.title,
    required this.farmName,
    required this.location,
    required this.date,
    required this.time,
    required this.price,
    required this.distance,
    this.status = 'pending',
  });
}
```

## 6.2 Work

```dart
// lib/shared/models/work.dart

class Work {
  final String id;
  final String jobId;
  final String role; // farm, partner
  final String status; // today, scheduled, in-progress, inspection, completed
  final String title;
  final String location;
  final String dateRange;
  final String partnerName;
  final int hourlyRate;
  final double totalHours;
  final int progress;
  final int logCount;
  final int totalCost;

  Work({
    required this.id,
    required this.jobId,
    required this.role,
    required this.status,
    required this.title,
    required this.location,
    required this.dateRange,
    required this.partnerName,
    required this.hourlyRate,
    this.totalHours = 0,
    this.progress = 0,
    this.logCount = 0,
    this.totalCost = 0,
  });
}
```

## 6.3 ChatRoom

```dart
// lib/shared/models/chat_room.dart

class ChatRoom {
  final String id;
  final String jobId;
  final String jobTitle;
  final String status; // pending, in-progress, completed
  final String role; // farm, partner
  final String categoryIcon;
  final String location;
  final String lastMessage;
  final String lastMessageTime;
  final bool unread;
  final int? applicantCount;

  ChatRoom({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.status,
    required this.role,
    required this.categoryIcon,
    required this.location,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unread = false,
    this.applicantCount,
  });
}
```

---

# 7. 우선순위

## Phase 1: 핵심 화면 (Grayscale Wireframe)
1. ✅ **홈 화면 - 리스트 뷰**
   - 위치 선택
   - 카테고리 필터
   - 정렬
   - 작업 카드 리스트
2. ✅ **작업 등록 (7단계)**
   - Step 1~7 구현
   - 진행률 바
   - showDatePicker
   - 실시간 총액 계산
3. ✅ **작업 탭 - 진행 중**
   - 작업 리스트
   - 작업 시작 다이얼로그
   - 작업 일지 Bottom Sheet

## Phase 2: 부가 화면
4. ⏳ **채팅 - 리스트**
   - 채팅 목록
   - 필터링
   - 메시지 미리보기
5. ⏳ **홈 화면 - 지도 뷰**
   - 더미 지도
   - 드래그 패널

## Phase 3: 세부 기능
6. ⏳ **채팅방**
   - 메시지 UI
   - 신청 카드 (나중에)
7. ⏳ **작업 탭 - 완료**
   - 완료 작업 리스트
   - 작업 상세
8. ⏳ **MY 화면**

---

# 8. 구현 시 주의사항

## 8.1 Grayscale 엄수
- ❌ 절대 컬러 사용 금지 (주황색 #FF774A 포함)
- ✅ AppTheme.greyXXX만 사용
- ✅ 모든 강조는 회색 농도로 표현

## 8.2 이모지 금지
- ❌ HTML 시안의 이모지 사용 금지
- ✅ Material Icons 사용
- ✅ 매핑표 참고

## 8.3 Flutter 기본 위젯 활용
- showDatePicker (달력)
- DropdownButton 또는 BottomSheet (드롭다운)
- DraggableScrollableSheet (드래그 패널)
- TextField, Checkbox, Slider 등

## 8.4 상태 관리 최소화
- Riverpod 사용 금지
- StatefulWidget + setState만 사용
- 더미 데이터 사용 (Firebase 연결 없음)

## 8.5 애니메이션 기본만
- Flutter 기본 애니메이션 사용
- 과도한 커스텀 애니메이션 금지
- LinearProgressIndicator, CircularProgressIndicator 등

## 8.6 음성 인식 / 지도
- 음성 인식: 버튼만 구현, 기능은 SnackBar로 대체
- 지도: 더미 이미지 (회색 배경 + 아이콘)

---

**문서 끝**
