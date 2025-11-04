# 단감 (Danngam) 프로젝트 가이드

## 프로젝트 개요
농가와 농기계 작업 전문가를 연결하는 양방향 매칭 플랫폼

---

## 아키텍처

### 패턴
- **MVVM (Model-View-ViewModel)** 패턴
- **Feature-first** 구조
- **Riverpod** 상태 관리 (without code generation)

### 폴더 구조

```
lib/
├── core/                       # 전역 리소스
│   ├── theme/                  # 테마 설정 (Grayscale)
│   ├── constants/              # 정적 데이터 (지역 목록, 닉네임 등)
│   ├── utils/                  # 유틸리티 함수 (헬퍼 함수, 변환 함수 등)
│   └── widgets/                # 전역 위젯 (root_tab 등)
│
├── features/                   # Feature별 모듈
│   └── feature_name/
│       ├── views/              # 화면, 다이얼로그, Bottom Sheet
│       │   ├── *_screen.dart
│       │   ├── dialogs/        # 다이얼로그 서브폴더
│       │   │   └── *_dialog.dart
│       │   └── *_bottom_sheet.dart
│       ├── components/         # 재사용 컴포넌트
│       │   └── *_widget.dart
│       ├── view_models/        # 비즈니스 로직 (Riverpod)
│       └── models/             # Feature 전용 모델
│
├── shared/                     # 공유 리소스
│   └── models/                 # 전역 데이터 모델 (User, Job, Equipment 등)
│
└── routes/                     # 라우팅 설정 (go_router)
```

### constants/ vs utils/ 구분

| 구분 | 용도 | 예시 |
|------|------|------|
| **constants/** | 정적 데이터, 상수 목록 | `regions.dart` (지역 목록)<br>`random_nick.dart` (닉네임 단어 목록) |
| **utils/** | 헬퍼 함수, 변환 함수 | `logger.dart` (로깅 유틸)<br>`date_formatter.dart` (날짜 포맷) |

**핵심 차이**:
- `constants/`: 데이터 그 자체 (List, Map 등)
- `utils/`: 데이터를 처리하는 함수

---

## 파일 네이밍 규칙

### UI 컴포넌트 타입별 Suffix

| Suffix | 용도 | Flutter API | 예시 |
|--------|------|------------|------|
| `*_screen.dart` | 전체 화면 | Scaffold | `home_screen.dart`<br>`login_screen.dart` |
| `*_dialog.dart` | 다이얼로그/모달 | showDialog | `work_start_dialog.dart`<br>`confirm_dialog.dart` |
| `*_bottom_sheet.dart` | Bottom Sheet | showModalBottomSheet | `filter_bottom_sheet.dart`<br>`quotation_form_bottom_sheet.dart` |
| `*_widget.dart` | 재사용 컴포넌트 | Widget | `job_card_widget.dart`<br>`user_avatar_widget.dart` |

### 왜 이렇게?
- Flutter에서 모든 객체가 Widget이므로 `widgets/` 폴더명은 혼란스러움
- `components/` 폴더를 사용하여 재사용 UI 조각을 명확히 구분
- **파일명만 봐도 UI 타입을 즉시 파악 가능**

### 실제 예시

```
features/
  home/
    views/
      home_screen.dart              ← 전체 화면 (Scaffold)
      filter_bottom_sheet.dart      ← Bottom Sheet
    components/
      job_card_widget.dart          ← 재사용 컴포넌트

  chats/
    views/
      chats_screen.dart             ← 채팅 목록 화면
      chat_room_screen.dart         ← 채팅 상세 화면
      quotation_form_bottom_sheet.dart  ← 견적서 작성 Bottom Sheet
      quotation_detail_dialog.dart  ← 견적서 상세 Dialog
    components/
      message_bubble_widget.dart    ← 채팅 말풍선 컴포넌트
```

---

## core vs features 차이

| 구분 | 위치 | 용도 |
|------|------|------|
| **전역 위젯** | `lib/core/widgets/` | 앱 전체에서 사용 (root_tab, loading_indicator 등) |
| **Feature 컴포넌트** | `lib/features/*/components/` | 특정 feature에서만 사용 |

---

## 테마 규칙

### Material Design 3 Grayscale 테마
- **완전한 Grayscale (흑백)** 테마
- ❌ **컬러 사용 금지**
- ❌ **이모지 사용 금지**
- ✅ **Material Icons만 사용**

### 컬러 팔레트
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

---

## 상태 관리

### Riverpod (without code generation)
- View Model은 `StateNotifier`, `ChangeNotifier`, 또는 단순 `Provider` 사용
- **코드 생성 사용 안 함** (riverpod_generator 미사용)

### 예시
```dart
// view_models/home_view_model.dart
final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((ref) {
  return HomeViewModel();
});

class HomeViewModel extends StateNotifier<HomeState> {
  HomeViewModel() : super(HomeState.initial());

  void loadJobs() {
    // 로직
  }
}

// views/home_screen.dart
class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);
    // UI 구현
  }
}
```

---

## 코드 스타일

| 항목 | 규칙 | 예시 |
|------|------|------|
| **Class명** | PascalCase | `HomeScreen`, `JobCardWidget` |
| **파일명** | snake_case | `home_screen.dart`, `job_card_widget.dart` |
| **변수/함수명** | camelCase | `loadJobs()`, `userName` |
| **상수** | lowerCamelCase | `defaultPadding`, `maxItemCount` |

---

## 데이터 모델

### 공유 모델 위치
모든 features에서 공유하는 모델은 `lib/shared/models/`에 위치

```
lib/shared/models/
├── user.dart              # 사용자
├── job.dart               # 작업
├── equipment.dart         # 장비
├── chat_room.dart         # 채팅방
├── message.dart           # 메시지
├── quotation.dart         # 견적서
├── work_log.dart          # 작업 일지
├── review.dart            # 리뷰
└── interest.dart          # 관심 표시
```

### Feature 전용 모델
특정 feature에서만 사용하는 모델은 `lib/features/*/models/`에 위치

---

## 와이어프레임 개발 원칙

### 현재 Phase: Low-fidelity Wireframe
1. **상태 관리 없어도 됨** - 로컬 state로 충분
2. **Firebase 연결 없음** - 더미 데이터 사용
3. **동작 우선** - 버튼 눌렀을 때 화면 전환되는지가 중요
4. **미니멀 UI** - Grayscale, 아이콘만 사용

### 나중에 Firebase 연결 시
- 더미 데이터를 모델 구조로 정의했으므로 대체 용이
- `lib/core/utils/dummy_data.dart` → Firebase 쿼리로 교체

---

## 주요 Features

### 완성된 화면 (5개)
1. `home_screen` - 작업 찾기 (지도/리스트 토글, 필터)
2. `my_jobs_screen` - 내 작업 (등록한 작업 / 관심 표시한 작업)
3. `chats_screen` - 채팅 목록
4. `my_screen` - MY 페이지 (프로필, 평판, 장비)
5. `job_create_screen` - 작업 등록 (5단계 Stepper)

### 남은 주요 화면
- Auth: 스플래시, 로그인, 프로필 설정
- Job Detail: 작업 상세, 받은 관심 목록
- Chat Detail: 채팅 상세, 견적서 작성/상세
- User Profile: 타인 프로필 조회 (⭐ 중요)
- Work Progress: 착수, 진행 상황, 일지, 완료
- Review: 평가 작성

---

## 참고 문서
- **PRD**: `docs/PRD.md` - 제품 요구사항 상세
- **정보 구조**: PRD 섹션 4 참고

---

## 개발 가이드라인

1. **파일명 규칙 엄수** - screen, dialog, bottom_sheet, widget suffix 명확히
2. **Grayscale 테마 유지** - 절대 컬러 사용 금지
3. **더미 데이터 활용** - `lib/core/utils/dummy_data.dart` 참고
4. **Feature 단위 개발** - 하나의 feature를 완전히 마무리하고 다음으로
5. **와이어프레임 수준** - 과도한 애니메이션/디테일 불필요

---

**Last Updated**: 2025-11-04
