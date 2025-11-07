# Wireframe 리팩토링 계획

## 문서 정보
- **작성일**: 2025-11-06
- **기준 문서**: DEV_REQUIREMENTS.md (Low-fidelity Wireframe)
- **최종 목표**: PRD_V2.md (HTML 시안)

---

## 현재 상태 분석

### 기존 프로젝트 구조
```
기존 features (이전 기획 기반):
- home/ (작업 찾기 - 작물 중심)
- my_jobs/ (내가 등록한 작업)
- partners/ (파트너스 - 관심/진행)
- job_create/ (6단계 등록)
- chats/ (기본 채팅)

→ 70% 재작업 필요
```

### 새 기획 요구사항 (DEV_REQUIREMENTS.md)
```
새 features (카테고리 중심):
- home/ (작업 찾기 - 6개 카테고리)
- partners/ (작업 탭 - 진행중/완료, 농가/파트너)
- job_create/ (7단계 등록 - Step 3 장비 선택 추가)
- chats/ (신청 검토 카드, 빠른 답장)

→ 구조 완전히 다름
```

### 재사용 가능 (30%)
- ✅ `core/theme/` - Grayscale 테마 그대로
- ✅ `core/router/` - go_router 구조 유지
- ✅ `core/utils/`, `core/constants/`
- ✅ `core/widgets/` - root_tab 등 일부

---

## 브랜치 전략

```
main (안정 버전)
  │
  ├─ backup/before-refactor (리팩토링 전 백업) ← 참고용
  │
  └─ refactor/wireframe-phase1 (작업 브랜치) ← 여기서 작업
       │
       └─ (완료 후) main으로 merge
```

---

## Phase별 작업 계획

### Phase 0: 준비 ✅
- [x] HTML 시안 4개 추가
- [x] DEV_REQUIREMENTS.md 작성
- [x] PRD_V2.md 작성
- [x] REFACTORING_PLAN.md 작성
- [x] CLAUDE.md 업데이트
- [x] 문서 커밋
- [x] 백업 브랜치 생성 (`backup/before-refactor`)
- [x] 리팩토링 브랜치 생성 (`refactor/wireframe-phase1`)

### Phase 1: 기존 코드 백업 및 구조 재편성 ✅
```bash
# 백업 폴더 생성
mkdir -p lib/archive

# 기존 features와 models 백업
mv lib/features lib/archive/features_old
mv lib/shared/models lib/archive/models_old

# 새 폴더 생성
mkdir -p lib/features
mkdir -p lib/shared/models
```

**작업 항목**:
- [x] `lib/archive/` 폴더 생성
- [x] 기존 `lib/features/` → `lib/archive/features_old/` 이동
- [x] 기존 `lib/shared/models/` → `lib/archive/models_old/` 이동
- [x] 새 `lib/features/`, `lib/shared/models/` 생성
- [x] 커밋: "Refactor: Archive old features and models"

### Phase 2: 데이터 모델 재정의 (DEV_REQUIREMENTS.md 기준) ✅

#### 2-1. 공유 모델 (`lib/shared/models/`)
- [x] **job.dart** - 작업 공고
  ```dart
  {
    id, category, title, farmName, location,
    date, time, price, distance, status
  }
  ```
  - 카테고리: 경운·정지, 파종·이식, 방제·시비, 재배·관리, 수확·운반, 기타 지원

- [x] **work.dart** - 계약 작업
  ```dart
  {
    id, jobId, role, status, title, location,
    dateRange, partnerName, hourlyRate,
    totalHours, progress, logCount, totalCost
  }
  ```
  - role: farm, partner
  - status: today, scheduled, in-progress, inspection, completed

- [x] **work_log.dart** - 작업 일지
  ```dart
  {
    id, workId, date, hours,
    progressBefore, progressAfter, content,
    photos, isCompleted, createdAt
  }
  ```

- [x] **chat_room.dart** - 채팅방
  ```dart
  {
    id, jobId, jobTitle, status, role,
    categoryIcon, location, lastMessage,
    lastMessageTime, unread, applicantCount
  }
  ```

- [x] **application.dart** - 신청 (기존 Interest 대체)
  ```dart
  {
    id, jobId, partnerId, partnerName,
    rating, completedCount, distance,
    equipment, message, reviews
  }
  ```

- [x] **equipment.dart** - 장비
  ```dart
  {
    name, manufacturer, model, year
  }
  ```

- [x] **message.dart** - 메시지 (추가)
- [x] **user.dart** - 사용자 (추가)

#### 2-2. 더미 데이터 (`lib/core/utils/dummy_data.dart`)
- [x] `dummyJobs` - 15개 작업 (6개 카테고리)
- [x] `dummyWorks` - 진행중/완료 작업
- [x] `dummyChatRooms` - 채팅 목록
- [x] `dummyApplications` - 신청 목록
- [x] `dummyCurrentUser` - 현재 사용자

**커밋**: "Refactor: Add data models based on DEV_REQUIREMENTS.md"

### Phase 3: 핵심 화면 재구현 (우선순위 순) ✅

#### 3-1. 홈 화면 - 리스트 뷰 (1시간) ✅
```
lib/features/home/
├── views/
│   └── home_screen.dart
└── components/
    ├── job_card_widget.dart
    └── compact_job_card_widget.dart
```

**작업 항목**:
- [x] `home_screen.dart` 구현
  - 카테고리 탭 (6개)
  - 뷰 전환 (리스트/지도)
  - 정렬 드롭다운
  - 작업 리스트
- [x] `job_card_widget.dart` (리스트 뷰용)
  - 카테고리 라벨, 제목, 농장명, 단가
  - 위치, 날짜, 시간
  - 거리 배지
- [x] `compact_job_card_widget.dart` (지도 뷰용) - Phase 4-2에서 구현 완료
  - 간소화된 정보

**커밋**: "Feature: Implement home screen (list view only)"

#### 3-2. 작업 등록 - 7단계 (2시간) ✅
```
lib/features/job_create/
└── views/
    └── job_create_screen.dart
```

**작업 항목**:
- [x] Step 1: 작업 종류 (제목 + 6개 카테고리)
- [x] Step 2: 위치 선택
- [x] Step 3: 장비 선택 (탭별 리스트, 최대 2개) ← 새로 추가
- [x] Step 4: 일정 선택 (showDatePicker 사용)
- [x] Step 5: 규모 및 단가 (3가지 기준: 면적/시간/건당)
- [x] Step 6: 추가 정보
- [x] Step 7: 요약 (수정 링크 포함)
- [x] 진행률 바
- [x] 실시간 총액 계산

**커밋**: "Feature: Implement 7-step job registration"

#### 3-3. 작업 탭 (2시간) ✅
```
lib/features/partners/
├── views/
│   ├── partners_screen.dart
│   ├── dialogs/
│   │   └── work_start_dialog.dart
│   └── work_log_bottom_sheet.dart
└── components/
    └── work_card_widget.dart
```

**작업 항목**:
- [x] `partners_screen.dart` 구현
  - 탭: 진행중 / 완료
  - 필터: 전체 / 농가 / 파트너
  - 알림 배너 (오늘 작업)
  - 작업 리스트
- [x] `work_start_dialog.dart` (파트너 - Today 상태)
  - 작업 정보
  - 체크리스트 (3개)
  - 안내 메시지
- [x] `work_log_bottom_sheet.dart` (파트너 - 진행중)
  - 작업 날짜, 시간, 진행률
  - 작업 내용 (음성 인식 버튼만, 기능은 나중에)
  - 현장 사진 (플레이스홀더)
  - 완료 체크
- [ ] `work_detail_bottom_sheet.dart` (농가) - Phase 4-1에서 구현
  - 작업 정보, 통계
  - 작업 기록 목록
- [x] `work_card_widget.dart`
  - 역할 배지, 상태 배지
  - 작업 제목, 메타 정보
  - 액션 버튼 (역할별)

**커밋**: "Feature: Implement work management screen"

### Phase 4: 부가 화면

#### 4-1. 채팅 리스트 및 채팅방
```
lib/features/chats/
├── views/
│   ├── chats_screen.dart
│   └── chat_room_screen.dart
└── components/
    ├── chat_list_item_widget.dart
    ├── application_card_widget.dart
    └── message_bubble_widget.dart
```

**작업 항목**:
- [ ] `chats_screen.dart`
  - 탭: 전체 / 농가 / 파트너
  - 안 읽음 토글
  - 채팅 리스트
- [ ] `chat_room_screen.dart`
  - 헤더 (작업명, 상태)
  - 신청 카드 (대기 중 상태)
  - 메시지 영역
  - 빠른 답장
  - 입력 영역
- [ ] `application_card_widget.dart` (신청 검토)
  - 프로필, 장비, 메시지, 리뷰
  - 액션 버튼 (거절/선택)

**커밋**: "Feature: Implement chat screens with application review"

#### 4-2. 홈 화면 - 지도 뷰 ✅
```
lib/features/home/
└── components/
    ├── compact_job_card_widget.dart
    └── map_view_widget.dart
```

**작업 항목**:
- [x] `compact_job_card_widget.dart` (지도 뷰용 간소화 카드)
- [x] `map_view_widget.dart`
  - 더미 지도 (회색 배경 + 아이콘)
  - DraggableScrollableSheet
  - 핸들 바, 헤더
  - 작업 카드 리스트 (간소화)
- [x] `home_screen.dart` 수정 (지도 뷰 통합)

**커밋**: "Feature: Add map view with draggable panel"

#### 4-3. MY 화면 (시안 없음 - 최소 기능 구현) ✅
```
lib/features/my/
└── views/
    └── my_screen.dart

lib/shared/models/
└── user.dart (신규)
```

**작업 항목**:
- [x] User 모델 생성 (id, name, role, rating, completedCount, joinedAt)
- [x] 더미 현재 사용자 추가 (dummyCurrentUser)
- [x] my_screen.dart 재작성
  - 프로필 섹션 (아이콘, 이름, 역할 배지, 가입일)
  - 통계 섹션 (완료 건수, 평점, 리뷰 수)
  - 메뉴 리스트 (프로필 수정, 장비 관리, 알림 설정, 로그아웃)
  - 역할별 조건부 메뉴 (장비 관리는 파트너만)

**커밋**: "Feature: Implement MY page (Wireframe level)"

---

## Wireframe 제약사항 체크리스트

### ❌ 절대 금지
- [ ] 컬러 사용 (주황색 #FF774A 포함)
- [ ] 이모지 사용 (🌾🚜👨‍🌾 등)
- [ ] Riverpod 상태 관리
- [ ] Firebase 연결
- [ ] 과도한 애니메이션
- [ ] 커스텀 UI (HTML 시안의 복잡한 UI)

### ✅ 반드시 사용
- [ ] Grayscale (흑백) - `AppTheme.greyXXX`
- [ ] Material Icons - `Icons.xxx`
- [ ] 로컬 state (`StatefulWidget`, `setState`)
- [ ] 더미 데이터 (`lib/core/utils/dummy_data.dart`)
- [ ] Flutter 기본 위젯
- [ ] Flutter 기본 애니메이션

---

## HTML 시안 vs Flutter 구현 차이

| HTML 시안 | Flutter 구현 (Wireframe) |
|-----------|-------------------------|
| 커스텀 달력 UI | `showDatePicker` (Material) |
| 커스텀 드롭다운 | `DropdownButton` 또는 `BottomSheet` |
| 드래그 패널 | `DraggableScrollableSheet` |
| 음성 인식 | 버튼만 구현 (기능은 SnackBar) |
| 실제 지도 | 더미 이미지 (회색 배경 + 아이콘) |

---

## 진행 상황 추적

### 완료된 Phase
- Phase 0: ✅✅✅✅✅✅✅✅ 100% (8/8) ← 완료!
- Phase 1: ✅✅✅✅✅ 100% (5/5) ← 완료!
- Phase 2: ✅✅✅✅✅✅ 100% (6/6) ← 완료!
- Phase 3: ✅✅✅ 100% (3/3) ← 완료!
- Phase 4: ✅✅✅ 100% (3/3) ← 완료!

**전체 진행률**: 44% (11/25)

**Phase 3 완료 내역**:
- ✅ 홈 화면 (리스트 뷰)
- ✅ 작업 등록 7단계
- ✅ 작업 관리 화면 (진행중/완료, 필터, 다이얼로그, 작업 일지)

**Phase 4-1 완료 내역** (2025-11-07):
- ✅ Message 모델 생성
- ✅ 채팅 더미 데이터 (ChatRooms 12개, Applications 8개, Messages 25개)
- ✅ 3개 컴포넌트 (ChatListItem, MessageBubble, ApplicationCard)
- ✅ 채팅 리스트 화면 (탭, 필터, 빈 상태)
- ✅ 채팅방 화면 (신청 검토, 메시지, 빠른 답장, 입력)
- ✅ 라우터 연결 및 네비게이션

**Phase 4-2 완료 내역** (2025-11-07):
- ✅ CompactJobCardWidget 생성 (지도 뷰용 간소화 카드)
- ✅ MapViewWidget 생성 (DraggableScrollableSheet 포함)
  - 더미 지도 (회색 배경 + Material Icons 마커 8개)
  - 드래그 가능한 패널 (초기 30%, 최소 20%, 최대 70%)
  - 핸들 바, 헤더 (작업 개수)
  - 가로 스크롤 작업 카드 리스트
- ✅ HomeScreen 지도 뷰 통합 (뷰 전환 완전 동작)

**Phase 4-3 완료 내역** (2025-11-07):
- ✅ User 모델 생성 (신규)
- ✅ 더미 현재 사용자 추가 (dummyCurrentUser)
- ✅ MY 화면 재작성 (Wireframe 수준)
  - 프로필 섹션 (아이콘, 이름, 역할 배지, 가입일)
  - 통계 섹션 (완료 건수, 평점, 리뷰 수)
  - 메뉴 리스트 (프로필 수정, 장비 관리, 알림 설정, 로그아웃)
  - 역할별 조건부 메뉴 표시

---

## 주의사항

### 1. Grayscale 엄수
```dart
// ❌ 절대 금지
Container(color: Color(0xFFFF774A))
Text('🌾', style: TextStyle(fontSize: 32))

// ✅ 사용
Container(color: AppTheme.grey900)
Icon(Icons.agriculture, size: 32, color: AppTheme.grey700)
```

### 2. Flutter 기본 위젯 활용
- `showDatePicker` (달력)
- `DropdownButton` 또는 `showModalBottomSheet` (드롭다운)
- `DraggableScrollableSheet` (드래그 패널)
- `TextField`, `Checkbox`, `Slider` 등

### 3. 상태 관리 최소화
- Riverpod 사용 금지
- `StatefulWidget` + `setState`만 사용
- 더미 데이터 사용 (`lib/core/utils/dummy_data.dart`)

### 4. 음성 인식 / 지도
- 음성 인식: 버튼만 구현, 클릭 시 SnackBar로 "추후 구현 예정" 표시
- 지도: 더미 이미지 (회색 배경 + Material Icons 마커)

---

## 다음 단계

### 지금 바로
1. CLAUDE.md 업데이트
2. 문서 커밋
3. 백업 브랜치 생성
4. 리팩토링 브랜치 생성

### 오늘 목표
- Phase 1 완료 (백업 및 구조 재편성)
- Phase 2 완료 (데이터 모델 재정의)
- Phase 3-1 완료 (홈 화면)

### 내일 목표
- Phase 3-2, 3-3 완료 (작업 등록, 작업 탭)
- Phase 4-1 시작 (채팅)

---

**문서 끝**
