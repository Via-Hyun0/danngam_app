# 단감 앱 유저 플로우 검토 보고서

**작성일**: 2025-11-11
**검토 범위**: 신청-수락-계약 플로우, 작업 상태 전환, 역할 분기, 누락된 플로우
**코드 버전**: refactor/wireframe-phase1 브랜치

---

## 목차

1. [개요](#1-개요)
2. [신청-수락-계약 플로우 분석](#2-신청-수락-계약-플로우-분석)
3. [작업 상태 전환 로직 분석](#3-작업-상태-전환-로직-분석)
4. [역할 분기 로직 분석](#4-역할-분기-로직-분석)
5. [누락된 플로우](#5-누락된-플로우)
6. [플로우 다이어그램](#6-플로우-다이어그램)
7. [발견된 이슈 종합](#7-발견된-이슈-종합)
8. [Firebase 연동 전 필수 수정 사항](#8-firebase-연동-전-필수-수정-사항)

---

## 1. 개요

### 1.1 검토 목적

현재 단감 앱의 와이어프레임 단계 구현을 기반으로 유저 플로우의 완전성과 일관성을 검증합니다. Firebase 연동 전에 반드시 수정해야 할 **치명적인 결함**을 발견하고 개선 방안을 제시합니다.

### 1.2 검토 방법

- **코드 기반 분석**: 실제 구현된 코드를 직접 분석
- **플로우 추적**: 파트너 신청 → 농가 수락 → 작업 생성의 전체 플로우 추적
- **상태 전환 검증**: Job, Application, Work, ChatRoom 간 상태 동기화 검증
- **역할 권한 검증**: 농가/파트너 역할별 UI 분기 및 접근 제어 확인

### 1.3 주요 발견 사항 요약

**🚨 CRITICAL 이슈 (5개)**:
1. Work 객체 생성 로직 완전 누락
2. Application 모델에 status 필드 없음
3. Job-Application-Work 간 상태 동기화 로직 없음
4. 다른 신청자 자동 거절 로직 없음
5. 역할 기반 라우트 접근 제어 없음

**⚠️ MAJOR 이슈 (3개)**:
1. 장비 등록 플로우 미완성
2. 리뷰/평가 플로우 누락
3. 견적서 기능 완전 누락

**💡 MINOR 이슈 (4개)**:
1. 일부 TODO 주석만 있고 구현 없음
2. ChatRoom status 변경 로직 누락
3. 프로필 보기 기능 미구현
4. 일지 작성 Bottom Sheet 미구현

---

## 2. 신청-수락-계약 플로우 분석

### 2.1 현재 구현된 플로우

#### Step 1: 파트너가 작업 신청
**파일**: `lib/features/home/views/job_application_screen.dart`

```dart
// line 60-77: Application 객체 생성
final newApplication = Application(
  id: 'app_${DateTime.now().millisecondsSinceEpoch}',
  jobId: widget.jobId,
  partnerId: currentUser.id,
  partnerName: currentUser.name,
  // ... 기타 필드
);

// line 77: 더미 데이터에 추가
DummyData.dummyApplications.add(newApplication);

// line 79-94: ChatRoom 객체 생성
final newChatRoom = ChatRoom(
  id: 'chat_${DateTime.now().millisecondsSinceEpoch}',
  jobId: widget.jobId,
  status: 'pending',  // 핵심: pending 상태로 생성
  role: 'partner',
  // ...
);

// line 94: 더미 데이터에 추가
DummyData.dummyChatRooms.add(newChatRoom);

// line 111: 채팅방으로 이동
context.go('/chats/${newChatRoom.id}');
```

**✅ 정상 동작**:
- Application 객체 생성됨
- ChatRoom 객체 생성됨 (status: 'pending')
- 첫 메시지 자동 생성됨
- 채팅방으로 자동 이동됨

---

#### Step 2: 농가가 채팅방에서 신청 확인
**파일**: `lib/features/chats/views/chat_room_screen.dart`

```dart
// line 112-114: pending 상태 + 농가 역할일 때 작업자 선정 화면 표시
if (_chatRoom.status == 'pending' && _chatRoom.role == 'farm') {
  return _buildApplicationReviewScreen();
}

// line 421-443: 작업자 선정 화면
Widget _buildApplicationReviewScreen() {
  return Scaffold(
    appBar: AppBar(title: const Text('작업자 선정')),
    body: Column(
      children: [
        _buildJobSummaryCard(),  // 작업 요약
        Expanded(
          child: ApplicationListWidget(  // 신청자 목록
            applications: _applications,
            onReject: _handleReject,
            onAccept: _handleAccept,
          ),
        ),
      ],
    ),
  );
}
```

**✅ 정상 동작**:
- pending 상태에서 농가에게 신청자 목록 표시됨
- 수락/거절 버튼 표시됨

---

#### Step 3: 농가가 파트너 수락
**파일**: `lib/features/chats/views/dialogs/accept_application_dialog.dart`

```dart
// line 17-29: 다이얼로그 표시
static Future<bool?> show(
  BuildContext context, {
  required String partnerName,
  required VoidCallback onConfirm,
}) {
  return showDialog<bool>(
    context: context,
    builder: (context) => AcceptApplicationDialog(...),
  );
}

// line 101-105: 안내 사항
_buildInfoItem('다른 신청자들은 자동으로 거절됩니다'),
_buildInfoItem('선정된 파트너와 채팅이 시작됩니다'),
_buildInfoItem('작업 상태가 진행중으로 변경됩니다'),
```

**파일**: `lib/features/chats/views/chat_room_screen.dart`

```dart
// line 389-419: 수락 처리 핸들러
void _handleAccept(Application application) {
  AcceptApplicationDialog.show(
    context,
    partnerName: application.partnerName,
    onConfirm: () {
      setState(() {
        // ❌ CRITICAL: TODO 주석만 있음
        // TODO: Application 상태 변경 (Riverpod 도입 시 구현)
        // - Application status: pending → accepted
        // - ChatRoom status: pending → in-progress
      });

      ScaffoldMessenger.of(context).showSnackBar(...);
    },
  );
}
```

**🚨 CRITICAL 이슈 발견**:
1. Application 상태 변경 로직 없음 (TODO 주석만)
2. ChatRoom 상태 변경 로직 없음 (TODO 주석만)
3. **Work 객체 생성 로직 완전 누락**
4. 다른 신청자 자동 거절 로직 없음

---

#### Step 4: Work 객체는 어디서 생성되나?
**답: 생성되지 않음 ❌**

**확인된 파일들**:
- `job_application_screen.dart`: Work 생성 코드 없음
- `accept_application_dialog.dart`: Work 생성 코드 없음
- `chat_room_screen.dart`: Work 생성 코드 없음
- `partners_screen.dart` (line 17-139): 더미 Work 데이터만 하드코딩됨

**더미 데이터 분석** (`lib/core/utils/dummy_data.dart`):
```dart
// line 55-176: 더미 Work 목록은 하드코딩으로 미리 정의되어 있음
static const List<Work> dummyWorks = [
  Work(id: 'w1', jobId: 'j1', status: 'today', ...),
  Work(id: 'w2', jobId: 'j2', status: 'in-progress', ...),
  // ...
];
```

**결론**:
- **현재는 더미 Work 데이터로만 "작업" 탭이 동작**
- **신청 수락 시 Work 객체가 자동 생성되지 않음**
- **실제 사용자가 신청을 수락해도 "작업" 탭에 아무것도 표시되지 않음**

---

### 2.2 올바른 플로우 (구현 필요)

```
[파트너 신청]
  └─> Application 생성 (status: pending)
  └─> ChatRoom 생성 (status: pending)
       ↓
[농가 수락]
  └─> Application.status: pending → accepted
  └─> ChatRoom.status: pending → in-progress
  └─> Work 생성 (status: scheduled)  ← 🚨 현재 누락됨
  └─> 다른 Application들: pending → rejected  ← 🚨 현재 누락됨
       ↓
[작업 탭에 표시]
  └─> PartnersScreen에서 Work 목록 표시
```

---

### 2.3 Application 모델 결함

**파일**: `lib/shared/models/application.dart`

```dart
class Application {
  final String id;
  final String jobId;
  final String partnerId;
  final String partnerName;
  final double rating;
  final int completedCount;
  final double distance;
  final List<Equipment> equipment;
  final String message;
  final List<String> reviewSnippets;

  // ❌ status 필드가 없음!
  // TODO 주석에서는 "Application status: pending → accepted" 언급
  // 하지만 모델에 status 필드가 없어서 상태 추적 불가능
}
```

**🚨 CRITICAL 이슈**:
- Application 모델에 `status` 필드가 없음
- `chat_room_screen.dart` line 398-400의 TODO 주석에서는 status 변경을 언급
- **상태를 저장할 필드가 없어서 구현 자체가 불가능**

**필요한 status 값**:
- `pending`: 신청 대기
- `accepted`: 수락됨
- `rejected`: 거절됨

---

### 2.4 코드 위치 정리

| 단계 | 화면/파일 | 코드 위치 | 상태 |
|------|----------|----------|------|
| 1. 신청 | `job_application_screen.dart` | line 60-111 | ✅ 정상 |
| 2. 신청 확인 | `chat_room_screen.dart` | line 112-114, 421-443 | ✅ 정상 |
| 3. 수락 다이얼로그 | `accept_application_dialog.dart` | line 17-167 | ✅ 정상 |
| 4. 수락 처리 | `chat_room_screen.dart` | line 389-419 | ❌ TODO만 |
| 5. Work 생성 | ❌ **없음** | - | ❌ 누락 |
| 6. 다른 신청자 거절 | ❌ **없음** | - | ❌ 누락 |
| 7. 작업 탭 표시 | `partners_screen.dart` | line 17-139 | ⚠️ 더미만 |

---

## 3. 작업 상태 전환 로직 분석

### 3.1 현재 상태 체계

#### 3.1.1 Job 상태
**파일**: `lib/shared/models/job.dart` (line 17)

```dart
final String status; // pending, in-progress, completed
```

**상태 목록**:
- `pending`: 공고 모집중
- `in-progress`: 진행중 (임시, 향후 분리 예정)
- `completed`: 완료

**용도**: 작업 공고의 생명주기 추적

---

#### 3.1.2 Application 상태
**파일**: `lib/shared/models/application.dart`

```dart
// ❌ status 필드 없음!
// 필요한 상태: pending, accepted, rejected
```

**🚨 CRITICAL 이슈**: status 필드가 아예 없음

---

#### 3.1.3 Work 상태
**파일**: `lib/shared/models/work.dart` (line 8)

```dart
final String status; // today, scheduled, in-progress, inspection, completed
```

**상태 목록**:
- `today`: 오늘 작업
- `scheduled`: 예정
- `in-progress`: 진행중
- `inspection`: 검수중
- `completed`: 완료

**용도**: 계약된 작업의 진행 상태 추적

---

#### 3.1.4 ChatRoom 상태
**파일**: `lib/shared/models/chat_room.dart` (line 8)

```dart
final String status; // pending, in-progress, completed, canceled
```

**상태 목록**:
- `pending`: 대기 (신청 검토 중)
- `in-progress`: 진행중 (작업 진행 중)
- `completed`: 완료
- `canceled`: 취소

**용도**: 채팅방의 작업 상태 표시 및 UI 분기

---

### 3.2 상태 전환 시나리오

#### 시나리오 1: 신청 → 수락 → 작업 진행 → 완료

```
[초기 상태]
Job.status: 'pending'
Application.status: (없음)
ChatRoom.status: 'pending'
Work: (존재하지 않음)

[파트너 신청]
→ Application 생성
→ ChatRoom 생성 (status: 'pending')

[농가 수락] ← 🚨 현재 이 단계에서 상태 변경 로직 없음
Job.status: 'pending' → 'in-progress' (??)
Application.status: (없음) → 'accepted' (??)
ChatRoom.status: 'pending' → 'in-progress' (??)
Work: 생성 (status: 'scheduled')  ← 🚨 현재 생성 안 됨

[작업 시작]
Work.status: 'scheduled' → 'in-progress'
(work_detail_screen.dart line 1039-1041에서 구현됨)

[작업 완료]
Work.status: 'in-progress' → 'completed'
ChatRoom.status: 'in-progress' → 'completed'
Job.status: 'in-progress' → 'completed'
```

---

### 3.3 발견된 상태 전환 이슈

#### 🚨 CRITICAL 이슈 1: 상태 동기화 로직 없음

```dart
// chat_room_screen.dart line 396-401
void _handleAccept(Application application) {
  AcceptApplicationDialog.show(
    context,
    partnerName: application.partnerName,
    onConfirm: () {
      setState(() {
        // TODO: Application 상태 변경 (Riverpod 도입 시 구현)
        // - Application status: pending → accepted
        // - ChatRoom status: pending → in-progress

        // ❌ 실제 코드 없음!
      });
    },
  );
}
```

**문제점**:
- Application 상태 변경 안 됨
- ChatRoom 상태 변경 안 됨
- Job 상태 변경 안 됨
- Work 생성 안 됨

---

#### 🚨 CRITICAL 이슈 2: Work 시작 시 다른 객체 상태 업데이트 안 됨

```dart
// work_detail_screen.dart line 1038-1051
void _confirmStartWork() {
  setState(() {
    // Work 상태만 변경
    _work = _work.copyWith(status: 'in-progress');

    // ❌ ChatRoom 상태 변경 안 됨
    // ❌ Job 상태 변경 안 됨
  });
}
```

**문제점**:
- Work 상태만 로컬에서 변경
- 관련된 ChatRoom, Job 상태는 업데이트 안 됨
- **데이터 불일치 발생**

---

#### 🚨 CRITICAL 이슈 3: 더미 데이터 변경이 화면에 반영 안 됨

```dart
// job_application_screen.dart line 77, 94
DummyData.dummyApplications.add(newApplication);
DummyData.dummyChatRooms.add(newChatRoom);
```

**문제점**:
- 더미 데이터를 직접 수정하지만, 다른 화면에서 자동으로 반영 안 됨
- setState()를 호출해도 다른 화면은 재빌드되지 않음
- **Riverpod 없이는 상태 공유 불가능**

---

### 3.4 올바른 상태 전환 구조 (Firebase 연동 시)

```
[신청 수락]
1. Application 업데이트: status → 'accepted'
2. ChatRoom 업데이트: status → 'in-progress'
3. Work 생성: status → 'scheduled'
4. Job 업데이트: applicantCount 감소
5. 다른 Applications 업데이트: status → 'rejected'

↓ (모두 Firestore 트랜잭션으로 묶어야 함)

[UI 자동 반영]
- Riverpod StreamProvider가 Firestore 변경 감지
- 모든 화면 자동 업데이트
```

---

## 4. 역할 분기 로직 분석

### 4.1 현재 구현된 역할 분기

#### 4.1.1 JobDetailScreen (작업 상세)
**파일**: `lib/features/home/views/job_detail_screen.dart`

```dart
// line 24-26: 현재 사용자 역할 확인
final currentUser = DummyData.dummyCurrentUser;
final isPartner = currentUser.role == 'partner';

// line 90-91: 파트너만 "작업신청" 버튼 표시
if (isPartner) _buildBottomButton(context, jobId),
```

**✅ 정상 동작**:
- 파트너에게만 신청 버튼 표시
- 농가에게는 버튼 숨김

---

#### 4.1.2 ChatRoomScreen (채팅방)
**파일**: `lib/features/chats/views/chat_room_screen.dart`

```dart
// line 112-114: pending + 농가 = 작업자 선정 화면
if (_chatRoom.status == 'pending' && _chatRoom.role == 'farm') {
  return _buildApplicationReviewScreen();
}

// line 73-77: pending + 농가일 때만 신청 목록 조회
if (_chatRoom.status == 'pending' && _chatRoom.role == 'farm') {
  _applications = DummyData.getApplicationsForJob(_chatRoom.jobId);
} else {
  _applications = [];
}
```

**✅ 정상 동작**:
- 농가에게만 신청자 목록 표시
- 파트너에게는 일반 채팅 화면 표시

---

#### 4.1.3 WorkDetailScreen (작업 상세)
**파일**: `lib/features/partners/views/work_detail_screen.dart`

```dart
// line 935-973: 역할 + 상태별 버튼 분기
Widget _buildPrimaryActionButton() {
  String label;
  VoidCallback onPressed;

  if (_work.role == 'partner') {
    // 파트너 입장
    if (_work.status == 'in-progress') {
      label = '일지 작성';
      onPressed = _handleCreateWorkLog;
    } else if (_work.status == 'completed') {
      label = '일지 상세';
      onPressed = _handleViewWorkLogs;
    } else {
      label = '작업 시작하기';
      onPressed = _handleStartWork;
    }
  } else {
    // 농가 입장
    if (_work.status == 'in-progress') {
      label = '진행 확인';
      onPressed = () { /* 구현 예정 */ };
    } else if (_work.status == 'completed') {
      label = '후기 작성';
      onPressed = () { /* 구현 예정 */ };
    } else {
      label = '작업 대기';
      onPressed = () {};
    }
  }

  return ElevatedButton(...);
}

// line 226-244: 파트너 + 진행중일 때만 일지 작성 버튼 표시
if (_work.role == 'partner' && _work.status == 'in-progress')
  OutlinedButton(
    onPressed: _handleCreateWorkLog,
    child: const Text('작성'),
  ),
```

**✅ 정상 동작**:
- 역할에 따라 다른 액션 버튼 표시
- 상태에 따라 다른 레이블 표시

---

### 4.2 발견된 역할 분기 이슈

#### 🚨 CRITICAL 이슈: 라우트 접근 제어 없음

**문제 상황**:
```dart
// 현재 app_router.dart에는 권한 검증이 없음
GoRoute(
  path: '/job-create',
  name: 'job-create',
  builder: (context, state) => const JobCreateScreen(),
  // ❌ 역할 검증 없음!
  // 파트너도 작업 등록 화면에 접근 가능
),

GoRoute(
  path: '/job/:jobId/apply',
  name: 'job-apply',
  builder: (context, state) => JobApplicationScreen(...),
  // ❌ 역할 검증 없음!
  // 농가도 작업 신청 화면에 접근 가능
),
```

**위험성**:
1. URL 직접 입력 시 권한 검증 없음
   - 파트너가 `/job-create`에 직접 접근 가능
   - 농가가 `/job/:id/apply`에 직접 접근 가능
2. 화면 내부에서만 역할 체크 (UI 숨김만)
3. **악의적 사용자가 URL 조작으로 권한 없는 기능 사용 가능**

---

#### ⚠️ MAJOR 이슈: 역할 체크 로직 중복

```dart
// 여러 파일에서 동일한 역할 체크 로직 반복
// job_detail_screen.dart
final isPartner = currentUser.role == 'partner';

// chat_room_screen.dart
if (_chatRoom.role == 'farm') { ... }

// work_detail_screen.dart
if (_work.role == 'partner') { ... }
```

**문제점**:
- 역할 체크 로직이 각 화면에 중복됨
- 역할 체계가 변경되면 모든 파일 수정 필요
- **중앙화된 권한 관리 시스템 필요**

---

### 4.3 개선 방안 (Firebase 연동 시)

#### 방안 1: GoRouter의 redirect 사용

```dart
// app_router.dart
GoRoute(
  path: '/job-create',
  name: 'job-create',
  redirect: (context, state) {
    final user = ref.read(currentUserProvider);
    if (user.role != 'farm') {
      return '/home';  // 권한 없으면 홈으로 리다이렉트
    }
    return null;  // 권한 있으면 계속 진행
  },
  builder: (context, state) => const JobCreateScreen(),
),
```

#### 방안 2: 권한 관리 유틸리티 작성

```dart
// lib/core/utils/permission_utils.dart
class PermissionUtils {
  static bool canCreateJob(User user) {
    return user.role == 'farm';
  }

  static bool canApplyToJob(User user) {
    return user.role == 'partner';
  }

  static bool canAccessWorkLog(User user, Work work) {
    return work.partnerId == user.id || work.farmId == user.id;
  }
}
```

---

## 5. 누락된 플로우

### 5.1 장비 등록 플로우 (⚠️ MAJOR)

#### 현재 상태
**파일**: `lib/features/auth/views/profile_setup_screen.dart`

```dart
// line 189-202: 장비 등록 버튼
ElevatedButton(
  onPressed: () {
    // TODO: 장비 등록 화면으로 이동
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('장비 등록 화면으로 이동 (구현 예정)')),
    );
  },
  child: const Text('장비 먼저 등록하기'),
),
```

**문제점**:
1. 장비 등록 화면이 라우터에 등록되지 않음
2. 프로필 설정 → 장비 등록 플로우가 단절됨
3. **파트너는 장비 없이 가입 완료됨**

**영향**:
- 파트너가 장비 없이 작업 신청 가능
- `job_application_screen.dart` line 51-56에서 장비 체크하지만, 가입 시점에 등록 안 하면 계속 경고만 표시됨

---

### 5.2 리뷰/평가 플로우 (⚠️ MAJOR)

#### 현재 상태
**파일**: `lib/features/partners/views/work_detail_screen.dart`

```dart
// line 959-968: 후기 작성 버튼 (농가 전용)
} else if (_work.status == 'completed') {
  label = '후기 작성';
  onPressed = () {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('후기 작성 (구현 예정)'),
        duration: Duration(seconds: 2),
      ),
    );
  };
}
```

**문제점**:
1. 리뷰 작성 화면 없음
2. Review 모델은 `lib/shared/models/review.dart`에 정의되어 있으나 사용되지 않음
3. **작업 완료 후 평가 시스템이 작동하지 않음**

**영향**:
- 사용자의 rating, completedCount 업데이트 불가능
- 평점 시스템이 작동하지 않음

---

### 5.3 견적서 플로우 (⚠️ MAJOR)

#### 현재 상태
**파일**: `lib/features/home/views/job_application_screen.dart`

```dart
// line 543-545: 안내 문구
_buildGuideRow('농가가 확인 후 견적서를 보낼 수 있습니다'),
_buildGuideRow('견적서 수락 시 작업이 확정됩니다'),
```

**문제점**:
1. 견적서 기능이 완전히 누락됨
2. Quotation 모델은 `lib/shared/models/quotation.dart`에 정의되어 있으나 사용되지 않음
3. **현재는 신청 수락 시 즉시 작업 확정되는 구조**

**원래 의도된 플로우** (PRD 기준):
```
파트너 신청 → 농가 확인 → 견적서 작성 → 파트너 수락 → 작업 확정
```

**현재 구현된 플로우**:
```
파트너 신청 → 농가 수락 → (Work 생성 안 됨)
```

**차이점**:
- 견적서 단계가 완전히 빠짐
- 가격 협상 기능 없음

---

### 5.4 누락된 화면 및 기능 정리

| 플로우 | 누락된 항목 | 모델 존재 여부 | 우선순위 |
|--------|------------|--------------|---------|
| 장비 등록 | EquipmentRegistrationScreen | ✅ Equipment | MAJOR |
| 장비 수정 | 장비 수정 화면/다이얼로그 | ✅ Equipment | MINOR |
| 리뷰 작성 | ReviewScreen / ReviewDialog | ✅ Review | MAJOR |
| 견적서 작성 | QuotationFormBottomSheet | ✅ Quotation | MAJOR |
| 견적서 상세 | QuotationDetailDialog | ✅ Quotation | MAJOR |
| 일지 작성 폼 | WorkLogFormBottomSheet | ✅ WorkLog | MINOR |
| 프로필 조회 | 타인 프로필 상세 화면 일부 | ✅ User | MINOR |

---

## 6. 플로우 다이어그램

### 6.1 신청-수락-계약 플로우 (현재 vs 올바른 플로우)

#### 현재 구현 (❌ 불완전)

```mermaid
sequenceDiagram
    participant P as 파트너
    participant J as JobDetailScreen
    participant A as JobApplicationScreen
    participant CR as ChatRoomScreen
    participant W as Work (누락!)
    participant PT as PartnersScreen

    P->>J: 작업 상세 보기
    P->>J: "작업신청" 버튼 클릭
    J->>A: /job/:id/apply 이동

    A->>A: Application 생성
    A->>A: ChatRoom 생성 (status: pending)
    A->>CR: /chats/:roomId 이동

    Note over CR: 농가가 채팅방 확인
    CR->>CR: 신청자 목록 표시
    CR->>CR: "선택하기" 버튼 클릭
    CR->>CR: AcceptApplicationDialog 표시
    CR->>CR: "선정하기" 클릭

    Note over CR,W: ❌ Work 생성 로직 없음!
    Note over CR: ❌ 상태 변경 로직 없음!

    Note over PT: ❌ 작업 탭에 아무것도 표시 안 됨
```

---

#### 올바른 플로우 (✅ Firebase 연동 시 구현 필요)

```mermaid
sequenceDiagram
    participant P as 파트너
    participant F as 농가
    participant App as Application
    participant Chat as ChatRoom
    participant Work as Work
    participant Job as Job
    participant DB as Firestore

    P->>DB: Application 생성 (status: pending)
    P->>DB: ChatRoom 생성 (status: pending)

    F->>DB: Application 목록 조회
    F->>F: 신청자 선택

    Note over F,DB: 🔄 Firestore Transaction 시작
    F->>DB: Application.status = accepted
    F->>DB: ChatRoom.status = in-progress
    F->>DB: Work 생성 (status: scheduled)
    F->>DB: 다른 Applications.status = rejected
    Note over F,DB: 🔄 Transaction 완료

    DB-->>P: StreamProvider 업데이트
    DB-->>F: StreamProvider 업데이트

    Note over P: "작업" 탭에 Work 자동 표시
    Note over F: "작업" 탭에 Work 자동 표시
```

---

### 6.2 작업 상태 전환 다이어그램

```mermaid
stateDiagram-v2
    [*] --> JobPending: 농가가 작업 등록

    JobPending --> ApplicationPending: 파트너 신청

    state "신청 검토" as Review {
        ApplicationPending --> ApplicationAccepted: 농가 수락
        ApplicationPending --> ApplicationRejected: 농가 거절
    }

    ApplicationAccepted --> WorkScheduled: Work 생성 ✅
    ApplicationAccepted --> ChatInProgress: ChatRoom 상태 변경 ✅

    WorkScheduled --> WorkInProgress: 파트너 작업 시작
    WorkInProgress --> WorkInspection: 파트너 완료 요청
    WorkInspection --> WorkCompleted: 농가 검수 승인

    WorkCompleted --> ReviewPending: 평가 요청
    ReviewPending --> [*]: 평가 완료

    note right of WorkScheduled
        🚨 현재 누락:
        - Work 생성 로직
        - 상태 동기화
    end note
```

---

### 6.3 역할별 사용자 여정 맵

#### 농가 전체 플로우

```mermaid
journey
    title 농가의 작업 플로우
    section 작업 등록
      로그인: 5: 농가
      작업 등록 (6단계): 4: 농가
      등록 완료: 5: 농가
    section 신청 검토
      알림 확인: 5: 농가
      채팅방 이동: 5: 농가
      신청자 목록 확인: 4: 농가
      파트너 선택: 3: 농가
    section 작업 진행
      진행 상황 확인: 4: 농가
      채팅으로 소통: 5: 농가
      일지 확인: 4: 농가
    section 작업 완료
      완료 검수: 4: 농가
      평가 작성: 3: 농가
      정산 확인: 5: 농가
```

---

#### 파트너 전체 플로우

```mermaid
journey
    title 파트너의 작업 플로우
    section 작업 찾기
      로그인: 5: 파트너
      작업 검색/필터: 4: 파트너
      작업 상세 확인: 4: 파트너
      신청하기: 4: 파트너
    section 수락 대기
      알림 확인: 5: 파트너
      채팅방 확인: 5: 파트너
    section 작업 수행
      작업 시작: 4: 파트너
      일지 작성: 3: 파트너
      진행 공유: 4: 파트너
      완료 요청: 4: 파트너
    section 작업 완료
      검수 대기: 3: 파트너
      평가 확인: 4: 파트너
      정산 확인: 5: 파트너
```

---

### 6.4 데이터 관계 다이어그램

```mermaid
erDiagram
    User ||--o{ Job : creates
    User ||--o{ Application : submits
    User ||--o{ Work : participates
    User ||--o{ Review : writes

    Job ||--o{ Application : receives
    Job ||--|| ChatRoom : has
    Job ||--|| Work : becomes

    Application ||--|| ChatRoom : creates
    Application ||--|| Work : becomes

    Work ||--o{ WorkLog : has
    Work ||--|| Review : has

    User {
        string id
        string name
        string role
        double rating
        int completedCount
    }

    Job {
        string id
        string status
        string farmerId
    }

    Application {
        string id
        string jobId
        string partnerId
        string status
    }

    ChatRoom {
        string id
        string jobId
        string status
        string role
    }

    Work {
        string id
        string jobId
        string partnerId
        string farmerId
        string status
    }

    WorkLog {
        string id
        string workId
        double hours
        int progress
    }

    Review {
        string id
        string workId
        string reviewerId
        double rating
    }
```

---

## 7. 발견된 이슈 종합

### 7.1 CRITICAL 이슈 (5개) - 즉시 수정 필요

| # | 이슈 | 파일 | 위치 | 영향 | 해결 방법 |
|---|------|------|------|------|----------|
| C-1 | **Work 객체 생성 로직 완전 누락** | `accept_application_dialog.dart`<br>`chat_room_screen.dart` | line 389-419 | 신청 수락 후 작업 탭에 아무것도 표시 안 됨 | 수락 시 Work 생성 로직 추가 |
| C-2 | **Application 모델에 status 필드 없음** | `application.dart` | 전체 | 신청 상태 추적 불가능 | Application 모델에 status 필드 추가 |
| C-3 | **Job-Application-Work 간 상태 동기화 로직 없음** | `chat_room_screen.dart`<br>`work_detail_screen.dart` | line 396-401<br>line 1038-1051 | 객체 간 데이터 불일치 발생 | Firestore Transaction으로 일괄 업데이트 |
| C-4 | **다른 신청자 자동 거절 로직 없음** | `chat_room_screen.dart` | line 389-419 | 한 작업에 여러 파트너가 선택될 수 있음 | 수락 시 다른 Applications rejected 처리 |
| C-5 | **역할 기반 라우트 접근 제어 없음** | `app_router.dart` | 전체 | URL 직접 입력 시 권한 없는 화면 접근 가능 | GoRouter redirect로 권한 검증 |

---

### 7.2 MAJOR 이슈 (3개) - 중요 기능 누락

| # | 이슈 | 파일 | 위치 | 영향 | 해결 방법 |
|---|------|------|------|------|----------|
| M-1 | **장비 등록 플로우 미완성** | `profile_setup_screen.dart`<br>`app_router.dart` | line 189-202<br>(라우트 없음) | 파트너가 장비 없이 가입 완료됨 | 장비 등록 화면 및 라우트 추가 |
| M-2 | **리뷰/평가 플로우 누락** | `work_detail_screen.dart` | line 959-968 | 평점 시스템 작동 안 함 | 리뷰 작성 화면 추가 |
| M-3 | **견적서 기능 완전 누락** | - | - | 가격 협상 불가능 | 견적서 작성/조회 기능 추가 (우선순위 낮음) |

---

### 7.3 MINOR 이슈 (4개) - 개선 필요

| # | 이슈 | 파일 | 위치 | 영향 | 해결 방법 |
|---|------|------|------|------|----------|
| N-1 | **일부 TODO 주석만 있고 구현 없음** | `work_detail_screen.dart` | line 997, 1007, 1040 | 기능 미완성 | 각 TODO 항목 구현 |
| N-2 | **ChatRoom status 변경 로직 누락** | `chat_room_screen.dart` | line 398-400 | 채팅방 상태 업데이트 안 됨 | setState에서 상태 변경 추가 |
| N-3 | **프로필 보기 기능 미구현** | `work_detail_screen.dart` | line 444-450 | 상대방 프로필 조회 불가 | UserProfileScreen 연결 |
| N-4 | **일지 작성 Bottom Sheet 미구현** | `work_detail_screen.dart` | line 1007-1015 | 일지 작성 불가 | WorkLogFormBottomSheet 추가 |

---

### 7.4 이슈 우선순위

```
[Firebase 연동 전 필수]
C-1, C-2, C-3, C-4 → 신청-수락-작업 플로우 완성

[Phase 1 - 핵심 기능]
C-5, M-1, M-2 → 권한 제어, 장비 등록, 리뷰

[Phase 2 - 추가 기능]
N-1, N-2, N-3, N-4 → 미완성 기능 보완

[Phase 3 - 선택 기능]
M-3 → 견적서 (나중에 추가 가능)
```

---

## 8. Firebase 연동 전 필수 수정 사항

### 8.1 Application 모델 수정

**파일**: `lib/shared/models/application.dart`

```dart
class Application {
  final String id;
  final String jobId;
  final String partnerId;
  final String partnerName;
  final double rating;
  final int completedCount;
  final double distance;
  final List<Equipment> equipment;
  final String message;
  final List<String> reviewSnippets;

  // ✅ 추가 필요
  final String status;  // pending, accepted, rejected
  final DateTime createdAt;
  final DateTime? acceptedAt;

  const Application({
    required this.id,
    required this.jobId,
    required this.partnerId,
    required this.partnerName,
    required this.rating,
    required this.completedCount,
    required this.distance,
    this.equipment = const [],
    required this.message,
    this.reviewSnippets = const [],
    this.status = 'pending',  // 기본값
    required this.createdAt,
    this.acceptedAt,
  });

  // ✅ Firestore 직렬화 추가
  factory Application.fromFirestore(Map<String, dynamic> data) { ... }
  Map<String, dynamic> toFirestore() { ... }
}
```

---

### 8.2 Work 생성 로직 추가

**파일**: `lib/features/chats/views/chat_room_screen.dart`

```dart
void _handleAccept(Application application) {
  AcceptApplicationDialog.show(
    context,
    partnerName: application.partnerName,
    onConfirm: () async {
      // ✅ Firestore Transaction 사용
      final batch = FirebaseFirestore.instance.batch();

      // 1. Application 업데이트
      batch.update(
        applicationsRef.doc(application.id),
        {'status': 'accepted', 'acceptedAt': FieldValue.serverTimestamp()},
      );

      // 2. ChatRoom 업데이트
      batch.update(
        chatRoomsRef.doc(_chatRoom.id),
        {'status': 'in-progress'},
      );

      // 3. Work 생성
      final workRef = worksRef.doc();
      batch.set(workRef, Work(
        id: workRef.id,
        jobId: _chatRoom.jobId,
        partnerId: application.partnerId,
        farmerId: currentUser.id,
        status: 'scheduled',
        // ... 기타 필드
      ).toFirestore());

      // 4. 다른 Applications 거절
      final otherApplications = await applicationsRef
        .where('jobId', isEqualTo: _chatRoom.jobId)
        .where('id', isNotEqualTo: application.id)
        .get();

      for (var doc in otherApplications.docs) {
        batch.update(doc.reference, {'status': 'rejected'});
      }

      // 5. 일괄 커밋
      await batch.commit();

      // UI 피드백
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${application.partnerName} 님을 선택했습니다')),
      );
    },
  );
}
```

---

### 8.3 Riverpod Provider 설계

**파일**: `lib/features/chats/view_models/applications_provider.dart`

```dart
@riverpod
Stream<List<Application>> applicationsForJob(
  ApplicationsForJobRef ref,
  String jobId,
) {
  final firestore = FirebaseFirestore.instance;

  return firestore
    .collection('applications')
    .where('jobId', isEqualTo: jobId)
    .snapshots()
    .map((snapshot) => snapshot.docs
      .map((doc) => Application.fromFirestore(doc.data()))
      .toList());
}
```

**파일**: `lib/features/partners/view_models/works_provider.dart`

```dart
@riverpod
Stream<List<Work>> myWorks(MyWorksRef ref) {
  final firestore = FirebaseFirestore.instance;
  final currentUser = ref.watch(currentUserProvider);

  return firestore
    .collection('works')
    .where('partnerId', isEqualTo: currentUser.id)
    .snapshots()
    .map((snapshot) => snapshot.docs
      .map((doc) => Work.fromFirestore(doc.data()))
      .toList());
}
```

---

### 8.4 GoRouter 권한 제어 추가

**파일**: `lib/core/router/app_router.dart`

```dart
final appRouter = Provider<GoRouter>((ref) {
  final currentUser = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: '/splash',
    routes: [
      // ...
      GoRoute(
        path: '/job-create',
        name: 'job-create',
        redirect: (context, state) {
          if (currentUser.role != 'farm') {
            return '/home';  // 농가만 접근 가능
          }
          return null;
        },
        builder: (context, state) => const JobCreateScreen(),
      ),
      GoRoute(
        path: '/job/:jobId/apply',
        name: 'job-apply',
        redirect: (context, state) {
          if (currentUser.role != 'partner') {
            return '/home';  // 파트너만 접근 가능
          }
          return null;
        },
        builder: (context, state) => JobApplicationScreen(
          jobId: state.pathParameters['jobId']!,
        ),
      ),
    ],
  );
});
```

---

### 8.5 장비 등록 화면 추가

**파일**: `lib/core/router/app_router.dart`

```dart
GoRoute(
  path: '/equipment-registration',
  name: 'equipment-registration',
  builder: (context, state) => const EquipmentRegistrationScreen(),
),
```

**파일**: `lib/features/auth/views/profile_setup_screen.dart`

```dart
// line 189-202 수정
ElevatedButton(
  onPressed: () {
    // ✅ 라우트 연결
    context.pushNamed('equipment-registration');
  },
  child: const Text('장비 먼저 등록하기'),
),
```

---

### 8.6 리뷰 작성 화면 추가

**파일**: `lib/features/partners/views/dialogs/review_dialog.dart` (신규 생성)

```dart
class ReviewDialog extends StatefulWidget {
  final Work work;
  final VoidCallback onSubmit;

  const ReviewDialog({
    super.key,
    required this.work,
    required this.onSubmit,
  });

  static Future<void> show(
    BuildContext context, {
    required Work work,
    required VoidCallback onSubmit,
  }) {
    return showDialog(
      context: context,
      builder: (context) => ReviewDialog(
        work: work,
        onSubmit: onSubmit,
      ),
    );
  }

  @override
  State<ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  double _rating = 5.0;
  final TextEditingController _commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${widget.work.partnerName} 님에 대한 평가'),
            // 별점 선택 UI
            // 코멘트 입력 필드
            // 제출 버튼
          ],
        ),
      ),
    );
  }
}
```

**파일**: `lib/features/partners/views/work_detail_screen.dart`

```dart
// line 959-968 수정
} else if (_work.status == 'completed') {
  label = '후기 작성';
  onPressed = () {
    ReviewDialog.show(
      context,
      work: _work,
      onSubmit: () async {
        // Firestore에 Review 저장
        await FirebaseFirestore.instance.collection('reviews').add({...});

        // User rating 업데이트
        // ...
      },
    );
  };
}
```

---

## 9. 결론 및 권장 사항

### 9.1 즉시 수정 필요한 항목 (Firebase 연동 전)

**우선순위 1 - 치명적 결함 수정**:
1. ✅ Application 모델에 `status` 필드 추가
2. ✅ Work 생성 로직 추가 (신청 수락 시)
3. ✅ 상태 동기화 로직 추가 (Firestore Transaction)
4. ✅ 다른 신청자 자동 거절 로직 추가
5. ✅ GoRouter에 역할 기반 접근 제어 추가

**우선순위 2 - 누락된 필수 기능**:
1. ✅ 장비 등록 화면 및 라우트 추가
2. ✅ 리뷰 작성 기능 추가
3. ⚠️ 일지 작성 Bottom Sheet 추가 (선택)

**우선순위 3 - 추가 기능 (나중에 구현 가능)**:
1. 견적서 기능 (가격 협상)
2. 프로필 상세 화면 개선
3. 알림 시스템

---

### 9.2 개발 프로세스 개선 제안

1. **Wireframe 단계에서도 핵심 로직은 완성하기**:
   - Work 생성 같은 핵심 플로우는 더미 데이터라도 로직을 작성
   - TODO 주석만 남기지 말고 최소한의 구현 완성

2. **데이터 모델 먼저 완성하기**:
   - Application에 status 필드가 없어서 구현 자체가 막힘
   - 모델 설계 단계에서 필수 필드 누락 방지

3. **플로우 다이어그램 먼저 그리기**:
   - 코딩 전에 전체 플로우를 시각화
   - 누락된 단계 사전 발견 가능

4. **단위 테스트 작성**:
   - 신청 → 수락 → Work 생성 플로우를 테스트 코드로 작성
   - 테스트가 실패하면 구현 누락을 즉시 발견

---

### 9.3 Firebase 연동 체크리스트

- [ ] Application 모델에 status 필드 추가
- [ ] Work 생성 로직 구현
- [ ] Firestore Transaction으로 상태 동기화
- [ ] Riverpod StreamProvider 설정
- [ ] GoRouter 권한 제어 추가
- [ ] 장비 등록 화면 추가
- [ ] 리뷰 작성 기능 추가
- [ ] 일지 작성 Bottom Sheet 추가
- [ ] 모든 CRITICAL 이슈 해결 확인
- [ ] 역할별 전체 플로우 테스트

---

### 9.4 최종 의견

**현재 와이어프레임은 UI 구조는 잘 완성되었으나, 핵심 비즈니스 로직에 치명적인 결함이 있습니다.**

특히 **신청-수락-계약 플로우의 Work 생성 누락**은 앱의 핵심 기능을 무력화시키는 심각한 문제입니다. Firebase 연동 전에 반드시 수정되어야 하며, 그렇지 않으면 실제 사용자가 작업을 수락해도 아무 일도 일어나지 않는 상황이 발생합니다.

**권장 사항**:
1. Firebase 연동을 시작하기 전에 모든 CRITICAL 이슈를 먼저 해결
2. Application 모델 수정 → Work 생성 로직 추가 → Riverpod Provider 설계 순으로 진행
3. 각 단계마다 역할별(농가/파트너) 시나리오 테스트 수행

이 보고서가 Firebase 연동 및 향후 개발에 도움이 되기를 바랍니다.

---

**작성자**: Claude Code
**검토 완료일**: 2025-11-11
