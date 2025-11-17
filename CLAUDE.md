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

### 현재: 와이어프레임 단계 (Riverpod 미사용)
- 로컬 state로 충분 (`StatefulWidget`, `setState`)
- 더미 데이터 사용 (`lib/core/utils/dummy_data.dart`)

### 향후: Riverpod 도입 예정
- **패키지**: `riverpod` (without code generation)
- **설계 문서**: `docs/STATE_MANAGEMENT.md` ⭐ 필독
  - Job/Contract/WorkLog 3단계 분리 설계
  - 견적서 버전 관리 플로우
  - Provider 설계 가이드

### ⚠️ 중요: 임시 상태 구조
현재 `JobStatus` enum은 와이어프레임용 임시 구조입니다.
Riverpod 도입 시 다음과 같이 분리됩니다:

| 임시 (현재) | 최종 (Riverpod 도입 시) | 책임 |
|------------|----------------------|------|
| `JobStatus.open` | `JobPostingStatus.open` | 공고 모집중 |
| `JobStatus.negotiating` | `ContractStatus.negotiating` | 계약 협의중 |
| `JobStatus.matched` | `ContractStatus.farmerConfirmed` | 계약 완료 |
| `JobStatus.inProgress` | `WorkStatus.inProgress` | 작업 진행중 |
| `JobStatus.completed` | `WorkStatus.completed` | 작업 완료 |

**참고**: `docs/STATE_MANAGEMENT.md`에 상세 설계 및 마이그레이션 가이드 포함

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
- `/job/:jobId` - 작업 상세
- `/job/:jobId/interests` - 받은 관심 목록
- `/user/:userId` - 타인 프로필 조회
- `/equipment-registration` - 장비 등록
- `/equipment-registration-complete` - 장비 등록 완료
- `/chats/:roomId` - 채팅방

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

### 주요 모델 구조

**Job (작업 공고)**:
- 작물 정보: `cropId`, `cropName`, `fieldType` (논/밭/과수)
- 금액: `budget`, `paymentType` (시급/일급)
- 작업 조건: `area` (평수), `requirements` (태그)
- 상태: `status` (임시, Riverpod 도입 시 분리 예정)

**Interest (관심 표시)** - 2단계 플로우:
- `status`: pending (대기) → accepted (채팅 생성)
- `chatRoomId`: nullable (농가 수락 전까지 null)
- **플로우**: 파트너 관심 표시 → 농가 확인 → 채팅하기 클릭 → 채팅방 생성

**Crop (작물)**:
- 20개 작물 등록 (식량 5 / 채소 10 / 과실 5)
- `FieldType` enum: 논, 밭, 과수원
- 경작지별 작업 유형 (논 5개 / 밭 7개 / 과수원 5개)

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

### 완성된 화면 (14개)
1. `my_jobs_screen` - 작업 (등록한 작업 관리) - 하단 탭 "홈"에 표시
2. `home_screen` - 작업 찾기 (전체 작업 지도/리스트, CompactJobCard/JobCard) - 하단 탭 "작업"에 표시
3. `partners_screen` - 파트너스 (2섹션: 관심 작업 + 진행 작업) - 하단 탭 "파트너스"
4. `interest_jobs_list_screen` - 관심 작업 전체 목록
5. `contract_works_list_screen` - 진행 작업 전체 목록 (필터: 전체/착수대기/진행중/완료)
6. `contract_work_detail_screen` - 계약 작업 상세 (견적서 + 원본 작업 정보 + 작업 일지)
7. `chats_screen` - 채팅 목록
8. `chat_room_screen` - 채팅 상세 (견적서 작성/상세, floating job info)
9. `my_screen` - MY 페이지
10. `job_create_screen` - 작업 등록 (6단계: 작물→유형→위치→일정→조건→금액)
11. `job_detail_screen` - 작업 상세 (역할별 UI)
12. `received_interests_screen` - 받은 관심 목록
13. `user_profile_screen` - 타인 프로필 조회
14. `equipment_registration_screen` - 장비 등록

### 남은 주요 화면
- Auth: 스플래시, 로그인, 프로필 설정
- Work Progress: 작업 시작, 일지 작성 폼, 완료 처리
- Review: 평가 작성

---

## 참고 문서

### ⭐ 필독 (작업 시작 전)
- **REFACTORING_PLAN.md**: 현재 리팩토링 진행 상황 및 Phase별 작업 계획
- **DEV_REQUIREMENTS.md**: Wireframe 단계 개발 명세 (현재 목표)

### 참고용
- **PRD_V2.md**: HTML 시안 분석 (최종 목표, 지금은 참고만)
- **PRD.md**: 이전 제품 요구사항 (레거시)
- **STATE_MANAGEMENT.md**: 상태 관리 설계 (나중에 참고)

---

## 현재 프로젝트 단계

### Low-fidelity Wireframe ← 지금 여기!

**목표**:
- 화면 구조, 정보 배치, 기능 흐름 검증
- Grayscale만 사용 (컬러 없음)
- Material Icons만 사용 (이모지 금지)
- 더미 데이터 사용 (Firebase 연결 없음)
- 로컬 state만 사용 (Riverpod 미사용)

**기준 문서**: `docs/DEV_REQUIREMENTS.md`

### 브랜치 전략
```
main (안정 버전)
  │
  ├─ backup/before-refactor (리팩토링 전 백업) ← 참고용
  │
  └─ refactor/wireframe-phase1 (작업 브랜치) ← 여기서 작업
```

### 진행 상황
- Phase 0: 문서 작성 중
- Phase 1: 예정 (features 백업 및 구조 재편성)
- Phase 2: 예정 (데이터 모델 재정의)
- Phase 3: 예정 (핵심 화면 재구현)

**상세 진행 상황**: `docs/REFACTORING_PLAN.md` 참조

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
- Auth, Home, My Jobs, Chats, My, Equipment
- Job Create (6단계), Job Detail (역할별 UI)
- Interest System (2단계), User Profile

### 구현 예정 (PRD 참조)
- Chat Detail, Work Progress, Review

---

**Last Updated**: 2025-11-05 (상태 관리 설계 문서 추가: docs/STATE_MANAGEMENT.md, Job/Contract/WorkLog 3단계 분리 설계)
- Enhanced Performance (Optional MCPs)
For 2-3x faster execution and 30-50% fewer tokens, optionally install MCP servers:

 Optional MCP servers for enhanced performance (via airis-mcp-gateway):
# - Serena: Code understanding (2-3x faster)
# - Sequential: Token-efficient reasoning (30-50% fewer tokens)
# - Tavily: Web search for Deep Research
# - Context7: Official documentation lookup
# - Mindbase: Semantic search across all conversations (optional enhancement)

# Note: Error learning available via built-in ReflexionMemory (no installation required)
# Mindbase provides semantic search enhancement (requires "recommended" profile)
# Install MCP servers: https://github.com/agiletec-inc/airis-mcp-gateway
# See docs/mcp/mcp-integration-policy.md for details

superclaude에서 추천하는 mcp인데 설치를 하고싶어