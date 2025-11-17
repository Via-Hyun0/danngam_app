# Project Index: Danngam (단감)

**Generated**: 2025-11-12
**Platform**: Flutter (Dart)
**Version**: 1.0.0+1
**Current Branch**: `refactor/reservation-platform`

---

## 📋 Project Overview

**단감 (Danngam)** - 농업 서비스 예약 플랫폼

### Architecture Transformation
- **FROM** (archive_v1): 공고형 플랫폼 (Job posting → Application → Work)
- **TO** (current): 예약형 플랫폼 (Service → Timeslot → Reservation)

### Service Types
1. **Dry (건조)**: 농산물 건조 대행 (컨테이너 단위, IoT 모니터링)
2. **Ground (지상 작업)**: 농기계 작업 대행 (트랙터, 콤바인 등)

---

## 📁 Project Structure

```
danngam_app/
├── lib/
│   ├── main.dart                    # Entry point
│   ├── core/                        # Core utilities (theme, constants, router)
│   ├── features/                    # Feature modules (auth, my, chats, user_profile)
│   ├── shared/models/               # Data models (10 models)
│   ├── archive/                     # Old codebase (phase 0)
│   └── archive_v1/                  # Wireframe codebase (phase 1-4)
│
├── docs/                            # Documentation
├── test/                            # Unit tests
├── ios/, android/, web/             # Platform-specific code
└── pubspec.yaml                     # Dependencies
```

---

## 🚀 Entry Points

- **Main**: `lib/main.dart` - App initialization, MaterialApp setup
- **Router**: `lib/core/router/app_router.dart` - GoRouter configuration
- **Root UI**: `lib/core/widgets/root_tab.dart` - Bottom navigation (4 tabs)

---

## 📦 Core Modules

### 1. **Core** (`lib/core/`)
- **Theme**: `app_theme.dart` - Grayscale Material Design 3
- **Constants**:
  - `regions.dart` - 시/도/군/구 데이터
  - `equipment_types.dart` - 농기계 분류 (11종)
  - `random_nick.dart` - 랜덤 닉네임 생성
- **Utils**: `logger.dart` - 로깅 유틸리티
- **Widgets**: `root_tab.dart` - 하단 탭 (홈/예약/채팅/MY)

### 2. **Features** (`lib/features/`)

#### Active Features (예약형 플랫폼)
- **auth/** (5 files) - 인증, 회원가입, 프로필 설정
- **my/** (8 files) - MY 페이지, 설정, 장비 관리
- **chats/** (7 files) - 채팅 목록, 채팅방
- **user_profile/** (1 file) - 타인 프로필 조회

#### Pending Features (Phase 5 구현 예정)
- **home/** - 서비스 리스트, 예약 생성
- **service_create/** - 서비스 등록
- **reservations/** - 예약 관리, IoT 모니터링

### 3. **Shared Models** (`lib/shared/models/`)

#### Active Models (10개)
| Model | Purpose | Key Fields |
|-------|---------|------------|
| `user.dart` | 사용자 | id, name, role (client/provider), rating |
| `equipment.dart` | 농기계 | name, manufacturer, model, year |
| `service.dart` | 서비스 | type (dry/ground), providerId, price |
| `reservation.dart` | 예약 | serviceId, status, IoT data (Dry) |
| `timeslot.dart` | 예약 시간대 | date, status (available/booked/blocked) |
| `service_record.dart` | 서비스 기록 | temperature, humidity, progress |
| `chat_room.dart` | 채팅방 | reservationId, clientId, providerId |
| `message.dart` | 메시지 | senderId, content, timestamp |
| `notification.dart` | 알림 | type, title, message |
| `review.dart` | 리뷰 | rating, tags, comment |

### 4. **Archive** (`lib/archive_v1/`)
- **features_wireframe/**: 공고형 플랫폼 코드 (31 files)
- **models_wireframe/**: 구 데이터 모델 (job, application, work, work_log)

---

## 🔧 Configuration

- **pubspec.yaml**:
  - Flutter SDK: ^3.9.2
  - State: flutter_riverpod ^2.6.1 (현재 미사용, Phase 3+ 도입 예정)
  - Firebase: core, auth, firestore, messaging
  - Maps: google_maps_flutter, geoflutterfire_plus
  - Router: go_router ^14.6.2

- **analysis_options.yaml**: Flutter lints 설정

---

## 📚 Documentation

| File | Topic |
|------|-------|
| `CLAUDE.md` | 프로젝트 가이드 (아키텍처, 네이밍, 테마) |
| `docs/PRD_V2.md` | HTML 시안 기반 제품 요구사항 |
| `docs/DEV_REQUIREMENTS.md` | Wireframe 개발 명세 |
| `docs/STATE_MANAGEMENT.md` | Riverpod 상태 관리 설계 |
| `docs/REFACTORING_PLAN.md` | 리팩토링 계획 (Phase 0-4) |
| `docs/USER_FLOW_REVIEW.md` | 사용자 플로우 리뷰 |

---

## 🧪 Test Coverage

- **Unit tests**: 1 file (`test/widget_test.dart`)
- **Integration tests**: 0 files
- **Status**: Wireframe 단계, 테스트 미구현

---

## 🔗 Key Dependencies

| Dependency | Version | Purpose |
|------------|---------|---------|
| flutter_riverpod | 2.6.1 | 상태 관리 (Phase 3+) |
| firebase_core | 3.15.2 | Firebase 초기화 |
| cloud_firestore | 5.6.12 | NoSQL DB |
| go_router | 14.6.2 | 선언적 라우팅 |
| google_maps_flutter | 2.9.0 | 지도 UI |
| geoflutterfire_plus | 0.0.3 | 위치 기반 쿼리 |

---

## 📝 Quick Start

### Setup
```bash
# 1. 의존성 설치
flutter pub get

# 2. iOS CocoaPods 설치 (macOS)
cd ios && pod install && cd ..

# 3. Firebase 설정 (선택)
flutterfire configure
```

### Run
```bash
# 디바이스 확인
flutter devices

# 앱 실행
flutter run

# Hot reload: r
# Hot restart: R
```

### Build
```bash
# Android APK
flutter build apk --release

# iOS (macOS only)
flutter build ios --release
```

---

## 🏗️ Migration Status (Phase 0-4 완료)

### ✅ Completed
- Phase 0: 브랜치 백업 (`backup/wireframe-phase1`)
- Phase 1: Archive 이동 (`lib/archive_v1/`)
- Phase 2: Core 정리 (root_tab 4탭화)
- Phase 3: 재사용 features 복사 (auth, my, chats, user_profile)
- Phase 4: 데이터 모델 재작성 (5개 신규 모델)

### 🔜 Pending (Phase 5-8)
- Phase 5: 새 features 작성 (home, service_create, reservations)
- Phase 6: 더미 데이터 작성
- Phase 7: 라우터 업데이트
- Phase 8: 테스트 및 문서화

---

## 🎯 Key Concepts

### MVVM Pattern
```
View (Screen/Dialog/BottomSheet)
  ↓
ViewModel (Riverpod Notifier, Phase 3+)
  ↓
Model (Shared models)
```

### Feature-First Structure
```
features/
  feature_name/
    views/          # UI (screens, dialogs, bottom sheets)
    components/     # Reusable widgets
    view_models/    # Business logic (Phase 3+)
    models/         # Feature-specific models
```

### File Naming Convention
| Suffix | Type | Example |
|--------|------|---------|
| `*_screen.dart` | Full screen | `home_screen.dart` |
| `*_dialog.dart` | Dialog | `logout_confirmation_dialog.dart` |
| `*_bottom_sheet.dart` | Bottom sheet | `equipment_detail_bottom_sheet.dart` |
| `*_widget.dart` | Component | `service_card_widget.dart` |

---

## 🔍 Code Search Tips

### Find entry points
```bash
lib/main.dart                  # App start
lib/core/router/app_router.dart  # Routes
```

### Find models
```bash
lib/shared/models/*.dart       # All data models
```

### Find archived code
```bash
lib/archive_v1/features_wireframe/  # Old features
lib/archive_v1/models_wireframe/    # Old models
```

### Find active features
```bash
lib/features/auth/             # Authentication
lib/features/my/               # MY page
lib/features/chats/            # Chat
lib/features/user_profile/     # Profile
```

---

**Last Updated**: 2025-11-12 (Phase 0-4 완료, Phase 5-8 대기중)