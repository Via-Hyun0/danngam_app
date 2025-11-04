# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

# 단감 (Danngam) 프로젝트 가이드

## 프로젝트 개요
농가와 농기계 작업 전문가를 연결하는 양방향 매칭 플랫폼

---

## 개발 환경 및 커맨드

### 앱 실행
```bash
# 개발 모드 실행 (디바이스/시뮬레이터)
flutter run

# 특정 디바이스 지정
flutter run -d <device-id>

# 디바이스 목록 확인
flutter devices

# Hot reload: r 키 입력
# Hot restart: R 키 입력
```

### 빌드
```bash
# Android APK 빌드
flutter build apk

# iOS 빌드 (macOS에서만)
flutter build ios

# Release 모드 빌드
flutter build apk --release
flutter build ios --release
```

### 코드 생성
```bash
# freezed, json_serializable 코드 생성
# (현재는 사용 안 하지만 pubspec.yaml에 포함됨)
flutter pub run build_runner build

# watch 모드 (파일 변경 시 자동 생성)
flutter pub run build_runner watch

# 기존 생성 파일 삭제 후 재생성
flutter pub run build_runner build --delete-conflicting-outputs
```

### Lint & 분석
```bash
# 코드 분석 (analysis_options.yaml 기준)
flutter analyze

# 포맷팅
flutter format lib/

# 특정 파일 포맷팅
flutter format lib/main.dart
```

### 테스트
```bash
# 모든 테스트 실행
flutter test

# 특정 테스트 파일 실행
flutter test test/widget_test.dart

# 통합 테스트
flutter test integration_test/
```

### 패키지 관리
```bash
# 의존성 설치
flutter pub get

# 의존성 업데이트
flutter pub upgrade

# pub cache 정리
flutter pub cache repair
```

### Firebase 설정
- **중요**: 현재 Firebase는 pubspec.yaml에 추가되어 있으나 초기화 코드는 아직 없음
- Firebase 프로젝트 생성 후 다음 명령으로 설정:
```bash
# FlutterFire CLI 설치
dart pub global activate flutterfire_cli

# Firebase 프로젝트 설정
flutterfire configure
```
- 생성되는 `lib/firebase_options.dart` 파일을 `main.dart`에서 import 후 초기화 필요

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
│   ├── router/                 # 라우팅 설정 (go_router의 app_router.dart)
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
│       ├── components/         # 재사용 컴포넌트 (선택사항)
│       │   └── *_widget.dart
│       ├── view_models/        # 비즈니스 로직 (Riverpod)
│       └── models/             # Feature 전용 모델
│
└── shared/                     # 공유 리소스
    └── models/                 # 전역 데이터 모델 (User, Job, Equipment 등)
```

**참고**:
- 라우팅은 `lib/core/router/app_router.dart`에서 go_router로 관리
- `lib/routes/` 폴더는 비어있음 (레거시)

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

## 라우팅 (go_router)

### 라우터 설정
- **위치**: `lib/core/router/app_router.dart`
- **패키지**: `go_router` ^14.6.2
- **초기 경로**: `/` (스플래시 화면)

### 라우트 추가 방법
```dart
// lib/core/router/app_router.dart에 추가
GoRoute(
  path: '/feature-name',
  name: 'feature-name',
  builder: (context, state) => const FeatureScreen(),
),
```

### 네비게이션 사용
```dart
// Named route로 이동
context.goNamed('home');

// Path로 이동
context.go('/login');

// Push (스택에 추가)
context.pushNamed('job-create');

// Pop (뒤로 가기)
context.pop();

// 파라미터 전달
context.pushNamed('job-detail', pathParameters: {'id': jobId});
```

### 현재 등록된 주요 라우트
- `/` - 스플래시 (자동 로그인 체크)
- `/login` - 로그인
- `/signup` - 회원가입
- `/profile-setup` - 프로필 설정
- `/home` - 메인 화면 (RootTab - 4개 탭)
- `/job-create` - 작업 등록
- `/equipment-registration` - 장비 등록
- `/equipment-registration-complete` - 장비 등록 완료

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

### Job 모델 구조 (최근 업데이트)

**PaymentType enum**:
- `hourly` - 시급
- `daily` - 일급

**JobSchedule**:
- `startDate`, `endDate` - 작업 기간
- `startTime`, `endTime` (String?) - 작업 시작/종료 시간 (예: "09:00", "18:00")

**Job**:
- 기본: `jobId`, `requesterId`
- **작물 정보**: `cropId` (String), `cropName` (String), `fieldType` (FieldType - 논/밭/과수) ⭐ 신규
- 작업: `type`, `location`, `schedule`
- **금액**: `budget` (int), `paymentType` (시급/일급)
- **작업 정보**: `description` (String), `area` (double? - 평수), `requirements` (List<String> - 필수 요청사항)
- 상태: `status`, `confirmedProviderId`, `agreedAmount`
- 진행: `startedAt`, `completedAt`
- 통계: `interestCount`, `chatCount`

**작물 관련 모델 (2025-11-04 추가)**:
- `CropCategory` enum: 식량작물, 채소류, 과실류
- `FieldType` enum: 논(paddy), 밭(field), 과수원(orchard)
- `Crop` class: id, name, category, fieldType
- **20개 작물 등록**: 식량작물 5개 / 채소류 10개 / 과실류 5개
- **경작지별 작업**: 논 5개 / 밭 7개 / 과수원 5개

**신규 필드 (2025-11-04)**:
- `cropId`, `cropName`, `fieldType` - 작물 선택 시 자동 설정
- `area` (double?) - 작업 평수 (예: 5000.0)
- `requirements` (List<String>) - 필수 요청사항 태그 (예: ["친환경 방제", "당일 작업"])
- `paymentType` (PaymentType) - 시급/일급 구분
- `startTime`, `endTime` (String?) - 작업 시작/종료 시간 in JobSchedule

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
5. `job_create_screen` - 작업 등록 (6단계 Stepper)
   - Step 0: **작물 선택** + **논/밭 구분** ⭐ 신규
     - 식량작물/채소류/과실류 → 세부 작물 선택
     - 과실류 → 과수원 자동 설정 (수정 불가)
     - 식량작물/채소류 → 논/밭 선택 가능 (예: 논콩)
   - Step 1: 작업 유형 (선택된 경작지에 따라 동적 필터링)
   - Step 2: 위치
   - Step 3: 일정 (날짜 + 시간)
   - Step 4: 작업 조건 (평수, 필수 요청사항 태그, 설명)
   - Step 5: 희망 금액 (시급/일급 선택) + 입력 정보 확인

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

## 현재 구현된 Features

### 완성된 기능
- **Auth**: 스플래시, 로그인, 회원가입, 프로필 설정
- **Home**: 작업 찾기 (지도/리스트 토글, 필터)
- **My Jobs**: 내 작업 관리 (등록/관심 표시)
- **Chats**: 채팅 목록
- **My**: 마이페이지 (프로필, 평판, 장비)
- **Job Create**: 작업 등록 (6단계 - 작물 선택 추가)
- **Equipment**: 장비 등록

### 구현 예정 (PRD 참조)
- Job Detail, Chat Detail, User Profile, Work Progress, Review

---

**Last Updated**: 2025-11-04 (작물 관리 시스템 추가: Crop 모델, 20개 작물 데이터, Job 모델에 작물 필드 추가, job_create_screen 6단계로 확장 - 작물 선택 Step 0 신규 추가, 경작지별 작업 동적 필터링)
