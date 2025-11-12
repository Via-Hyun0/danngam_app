# 단감 앱 유저 플로우 검토 보고서

**작성일**: 2025-11-11
**검토 범위**: 와이어프레임 단계 사용자 여정 완결성
**코드 버전**: refactor/wireframe-phase1 브랜치

---

## 목차

1. [개요](#1-개요)
2. [농가 사용자 여정](#2-농가-사용자-여정)
3. [파트너 사용자 여정](#3-파트너-사용자-여정)
4. [사용자 여정 다이어그램](#4-사용자-여정-다이어그램)
5. [발견된 흐름 단절](#5-발견된-흐름-단절)
6. [개선 권장사항](#6-개선-권장사항)

---

## 1. 개요

### 1.1 검토 목적

와이어프레임 단계에서 **사용자 여정의 완결성**을 검증합니다.
- ✅ 각 단계별로 화면이 존재하는가?
- ✅ 화면 간 전환이 자연스러운가?
- ✅ 사용자가 막히는 지점은 없는가?
- ❌ 코드 구현 세부사항은 검토 대상이 아님

### 1.2 검토 방법

**역할별 전체 여정 추적**:
1. 농가: 회원가입 → 작업 등록 → 파트너 선택 → 작업 관리 → 후기 작성
2. 파트너: 회원가입 → 장비 등록 → 작업 신청 → 작업 수행 → 평가 확인

**각 단계별 확인 사항**:
- 화면 존재 여부
- 화면 파일 위치
- 화면 전환 방법
- 사용자 경험상 문제점

### 1.3 주요 발견 사항 요약

**✅ 완결성 있는 플로우 (5개)**:
1. 회원가입 및 프로필 설정
2. 작업 등록 (7단계)
3. 작업 찾기 및 상세 보기
4. 작업 신청 및 채팅
5. 작업 진행 및 일지 작성

**🚨 흐름 단절 (3개)**:
1. 장비 등록 플로우 (화면 없음)
2. 후기 작성 플로우 (화면 없음)
3. 평가 확인 플로우 (화면 없음)

**⚠️ 불편한 흐름 (2개)**:
1. 프로필 설정 후 장비 등록 유도하지만 화면 없음
2. 작업 완료 후 후기 작성 버튼만 있고 화면 없음

---

## 2. 농가 사용자 여정

### 2.1 전체 여정 맵

```
[시작]
  → 회원가입
  → 프로필 설정 (농가 선택)
  → 홈 화면

[작업 등록]
  → 등록 버튼 클릭
  → 작업 등록 7단계
  → 등록 완료 화면
  → 홈으로 돌아감

[신청 검토]
  → 알림 확인 (신청 도착)
  → 채팅 탭으로 이동
  → 채팅방 진입 (신청자 목록 표시)
  → 신청자 프로필 확인
  → 파트너 선택 (수락 다이얼로그)
  → 채팅 시작

[작업 진행]
  → 작업 탭으로 이동
  → 진행 중 작업 확인
  → 작업 상세 화면
  → 일지 탭에서 진행 상황 확인
  → 채팅으로 소통

[작업 완료]
  → 작업 완료 검수
  → 후기 작성 버튼 클릭
  → ❌ 후기 작성 화면 없음 (흐름 단절)

[끝]
```

---

### 2.2 단계별 화면 존재 여부

| 단계 | 화면 이름 | 파일 위치 | 상태 | 비고 |
|------|----------|----------|------|------|
| **회원가입** | | | | |
| 스플래시 | SplashScreen | `auth/views/splash_screen.dart` | ✅ | 2초 후 자동 이동 |
| 로그인 | LoginScreen | `auth/views/login_screen.dart` | ✅ | 더미 로그인 |
| 회원가입 | SignupScreen | `auth/views/signup_screen.dart` | ✅ | - |
| 프로필 설정 | ProfileSetupScreen | `auth/views/profile_setup_screen.dart` | ✅ | 농가/파트너 선택 |
| **작업 등록** | | | | |
| 작업 등록 | JobCreateScreen | `home/views/job_create_screen.dart` | ✅ | 7단계 폼 |
| 등록 완료 | JobCreateCompleteScreen | `home/views/job_create_complete_screen.dart` | ✅ | 완료 안내 |
| **신청 검토** | | | | |
| 알림 | NotificationScreen | `home/views/notification_screen.dart` | ✅ | 알림 목록 |
| 채팅 목록 | ChatsScreen | `chats/views/chats_screen.dart` | ✅ | 역할별 필터 |
| 신청자 목록 | ChatRoomScreen | `chats/views/chat_room_screen.dart` | ✅ | pending 상태일 때 |
| 수락 다이얼로그 | AcceptApplicationDialog | `chats/views/dialogs/accept_application_dialog.dart` | ✅ | 확인 메시지 |
| 거절 다이얼로그 | RejectApplicationDialog | `chats/views/dialogs/reject_application_dialog.dart` | ✅ | 확인 메시지 |
| **작업 진행** | | | | |
| 작업 목록 | PartnersScreen | `partners/views/partners_screen.dart` | ✅ | 진행중/완료 탭 |
| 작업 상세 | WorkDetailScreen | `partners/views/work_detail_screen.dart` | ✅ | 작업정보/일지 탭 |
| 일지 조회 | WorkLogBottomSheet | `partners/views/work_log_bottom_sheet.dart` | ✅ | Bottom Sheet |
| 채팅 | ChatRoomScreen | `chats/views/chat_room_screen.dart` | ✅ | 일반 채팅 모드 |
| **작업 완료** | | | | |
| 후기 작성 | ❌ **없음** | - | ❌ | **흐름 단절** |

---

### 2.3 화면 전환 흐름

#### ✅ 정상 흐름 1: 회원가입 → 프로필 설정 → 홈

```
SplashScreen (2초 자동)
  ↓
LoginScreen ("회원가입" 버튼)
  ↓
SignupScreen ("회원가입" 버튼)
  ↓
ProfileSetupScreen ("시작하기" 버튼)
  ↓
RootTab (홈 화면)
```

**전환 방법**:
- `login_screen.dart` line 112: `context.pushNamed('signup')`
- `signup_screen.dart` line 142: `context.go('/profile-setup')`
- `profile_setup_screen.dart` line 209: `context.go('/home')`

**✅ 흐름 문제 없음**: 각 단계가 명확하게 연결됨

---

#### ✅ 정상 흐름 2: 작업 등록

```
RootTab (하단 탭에서 "등록" 클릭)
  ↓
JobCreateScreen (7단계 폼)
  ↓
JobCreateCompleteScreen ("등록한 작업 보기" 또는 "홈으로" 버튼)
  ↓
RootTab (홈 또는 작업 탭)
```

**전환 방법**:
- `root_tab.dart` line 80-82: `context.pushNamed('job-create')`
- `job_create_screen.dart` line 351: `context.goNamed('job-create-complete')`
- `job_create_complete_screen.dart` line 96: `context.go('/home?tab=my-jobs')`

**✅ 흐름 문제 없음**: 작업 등록 후 완료 화면을 거쳐 홈으로 자연스럽게 복귀

---

#### ✅ 정상 흐름 3: 신청 검토 → 파트너 선택

```
RootTab (채팅 탭)
  ↓
ChatsScreen (채팅 목록, "신청이 들어왔습니다" 표시)
  ↓
ChatRoomScreen (신청자 목록 화면, pending 상태)
  ↓
AcceptApplicationDialog ("선택하기" 버튼 클릭)
  ↓
ChatRoomScreen (일반 채팅 모드로 전환)
```

**전환 방법**:
- `chats_screen.dart` line 171: `context.push('/chats/${room.id}')`
- `chat_room_screen.dart` line 112-114: pending + 농가 → 신청자 목록 표시
- `accept_application_dialog.dart` line 140-142: 다이얼로그에서 확인

**✅ 흐름 문제 없음**: 신청 확인부터 파트너 선택까지 자연스러움

---

#### ✅ 정상 흐름 4: 작업 진행 확인

```
RootTab (작업 탭)
  ↓
PartnersScreen (진행중/완료 탭, 필터)
  ↓
WorkCard 클릭
  ↓
WorkDetailScreen (작업정보/일지 탭)
  ↓
"채팅하기" 버튼 → ChatRoomScreen
```

**전환 방법**:
- `root_tab.dart`: 작업 탭 자동 표시
- `work_card_widget.dart` line 85: `context.push('/work/${work.id}')`
- `work_detail_screen.dart` line 996-1003: 채팅 버튼 (TODO)

**⚠️ 소소한 문제**: 채팅 버튼 클릭 시 "구현 예정" 메시지만 표시됨

---

#### 🚨 흐름 단절: 작업 완료 → 후기 작성

```
WorkDetailScreen (완료 상태)
  ↓
"후기 작성" 버튼 클릭
  ↓
❌ SnackBar("후기 작성 (구현 예정)")
  ↓
❌ 화면 전환 없음 (흐름 단절)
```

**파일**: `work_detail_screen.dart` line 959-968

```dart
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

**🚨 문제점**:
- 후기 작성 화면이 아예 없음
- 버튼은 있지만 클릭해도 아무 일도 일어나지 않음
- **농가의 여정이 완료되지 않고 끝남**

---

### 2.4 농가 여정 종합 평가

| 여정 구간 | 완결성 | 문제점 | 해결 방법 |
|----------|--------|--------|----------|
| 회원가입 → 홈 | ✅ 완결 | 없음 | - |
| 작업 등록 | ✅ 완결 | 없음 | - |
| 신청 검토 → 선택 | ✅ 완결 | 없음 | - |
| 작업 진행 확인 | ✅ 완결 | 채팅 버튼 미연결 | 라우트 연결 필요 |
| 작업 완료 → 후기 | 🚨 **단절** | 후기 화면 없음 | ReviewDialog 추가 |

**종합 의견**:
- 농가의 핵심 여정(작업 등록, 파트너 선택)은 모두 완결됨
- 마지막 단계인 후기 작성이 없어서 **여정이 미완성**
- 와이어프레임 목적상 후기 작성 화면 추가 필요

---

## 3. 파트너 사용자 여정

### 3.1 전체 여정 맵

```
[시작]
  → 회원가입
  → 프로필 설정 (파트너 선택)
  → 장비 등록 유도
  → ❌ 장비 등록 화면 없음 (흐름 단절)
  → 홈 화면

[작업 찾기]
  → 작업 목록 (지도/리스트)
  → 작업 상세
  → 신청하기
  → 채팅방 생성

[수락 대기]
  → 채팅 탭 확인
  → 채팅방 진입
  → 농가 답변 대기
  → 선택 알림 (시스템 메시지)

[작업 수행]
  → 작업 탭으로 이동
  → 예정 작업 확인
  → 작업 시작 (Bottom Sheet)
  → 일지 작성 (Bottom Sheet)
  → ❌ 일지 작성 폼 없음 (흐름 단절)
  → 완료 요청

[완료 후]
  → 검수 대기
  → 평가 확인
  → ❌ 평가 확인 화면 없음

[끝]
```

---

### 3.2 단계별 화면 존재 여부

| 단계 | 화면 이름 | 파일 위치 | 상태 | 비고 |
|------|----------|----------|------|------|
| **회원가입** | | | | |
| 스플래시 | SplashScreen | `auth/views/splash_screen.dart` | ✅ | 2초 후 자동 이동 |
| 로그인 | LoginScreen | `auth/views/login_screen.dart` | ✅ | 더미 로그인 |
| 회원가입 | SignupScreen | `auth/views/signup_screen.dart` | ✅ | - |
| 프로필 설정 | ProfileSetupScreen | `auth/views/profile_setup_screen.dart` | ✅ | 파트너 선택 |
| 장비 등록 | ❌ **없음** | - | ❌ | **흐름 단절** |
| **작업 찾기** | | | | |
| 작업 목록 | HomeScreen | `home/views/home_screen.dart` | ✅ | 지도/리스트 뷰 |
| 작업 상세 | JobDetailScreen | `home/views/job_detail_screen.dart` | ✅ | 파트너만 신청 버튼 |
| 작업 신청 | JobApplicationScreen | `home/views/job_application_screen.dart` | ✅ | 장비/메시지 입력 |
| 채팅방 생성 | ChatRoomScreen | `chats/views/chat_room_screen.dart` | ✅ | 자동 생성 |
| **수락 대기** | | | | |
| 채팅 목록 | ChatsScreen | `chats/views/chats_screen.dart` | ✅ | pending 표시 |
| 채팅방 | ChatRoomScreen | `chats/views/chat_room_screen.dart` | ✅ | 대기 메시지 |
| **작업 수행** | | | | |
| 작업 목록 | PartnersScreen | `partners/views/partners_screen.dart` | ✅ | 예정/진행중 탭 |
| 작업 상세 | WorkDetailScreen | `partners/views/work_detail_screen.dart` | ✅ | 작업정보/일지 탭 |
| 작업 시작 확인 | WorkStartConfirmationBottomSheet | `partners/views/work_start_confirmation_bottom_sheet.dart` | ✅ | Bottom Sheet |
| 일지 작성 폼 | ❌ **없음** | - | ⚠️ | TODO만 있음 |
| 일지 조회 | WorkLogBottomSheet | `partners/views/work_log_bottom_sheet.dart` | ✅ | Bottom Sheet |
| **완료 후** | | | | |
| 평가 확인 | ❌ **없음** | - | ⚠️ | 화면 없음 |

---

### 3.3 화면 전환 흐름

#### ✅ 정상 흐름 1: 회원가입 → 프로필 설정 → 홈

```
SplashScreen (2초 자동)
  ↓
LoginScreen ("회원가입" 버튼)
  ↓
SignupScreen ("회원가입" 버튼)
  ↓
ProfileSetupScreen (파트너 선택, "시작하기" 버튼)
  ↓
RootTab (홈 화면)
```

**✅ 흐름 문제 없음**: 농가와 동일한 플로우

---

#### 🚨 흐름 단절: 프로필 설정 → 장비 등록

```
ProfileSetupScreen (파트너 선택 후)
  ↓
"장비 먼저 등록하기" 버튼 클릭
  ↓
❌ SnackBar("장비 등록 화면으로 이동 (구현 예정)")
  ↓
❌ 화면 전환 없음 (흐름 단절)
```

**파일**: `profile_setup_screen.dart` line 189-202

```dart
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

**🚨 문제점**:
- 프로필 설정에서 장비 등록을 유도하지만 화면이 없음
- "나중에 등록하기" 버튼으로 스킵 가능하지만 사용자 경험이 단절됨
- **파트너는 장비 없이 가입 완료됨**

**참고**:
- `job_application_screen.dart` line 51-56에서는 장비 체크를 함
- 장비 없으면 "장비를 먼저 등록해주세요" 경고 표시
- 하지만 가입 시점에서는 등록 못 함

---

#### ✅ 정상 흐름 2: 작업 찾기 → 신청

```
RootTab (홈 탭)
  ↓
HomeScreen (작업 목록)
  ↓
JobCard 클릭
  ↓
JobDetailScreen (작업 상세, "작업신청" 버튼)
  ↓
JobApplicationScreen (신청 폼)
  ↓
"신청하기" 버튼 클릭
  ↓
ChatRoomScreen (채팅방 자동 생성)
```

**전환 방법**:
- `job_card_widget.dart` line 85: `context.push('/job/${job.id}')`
- `job_detail_screen.dart` line 476: `context.pushNamed('job-apply')`
- `job_application_screen.dart` line 111: `context.go('/chats/${newChatRoom.id}')`

**✅ 흐름 문제 없음**: 작업 찾기부터 신청까지 자연스러움

---

#### ✅ 정상 흐름 3: 수락 대기 → 작업 확정

```
ChatRoomScreen (pending 상태, 파트너 시점)
  ↓
"신청 완료했습니다" 메시지 표시
  ↓
농가가 수락
  ↓
"김파트너 님이 선택되었습니다" (시스템 메시지)
  ↓
일반 채팅 모드로 전환
  ↓
RootTab (작업 탭)
  ↓
PartnersScreen (예정 작업 표시)
```

**전환 방법**:
- `chat_room_screen.dart` line 112-117: pending일 때 대기 화면 (파트너는 일반 채팅)
- 시스템 메시지 자동 표시

**✅ 흐름 문제 없음**: 수락 대기부터 작업 확정까지 명확함

---

#### ✅ 정상 흐름 4: 작업 시작

```
PartnersScreen (예정 작업)
  ↓
WorkCard 클릭
  ↓
WorkDetailScreen (scheduled 상태)
  ↓
"작업 시작하기" 버튼 클릭
  ↓
WorkStartConfirmationBottomSheet (확인 Bottom Sheet)
  ↓
"시작하기" 버튼 클릭
  ↓
WorkDetailScreen (in-progress 상태로 전환)
```

**전환 방법**:
- `work_detail_screen.dart` line 1029-1035: 작업 시작 Bottom Sheet 표시
- `work_start_confirmation_bottom_sheet.dart` line 17-45: Bottom Sheet 구현

**✅ 흐름 문제 없음**: 작업 시작 확인이 자연스러움

---

#### 🚨 흐름 단절: 일지 작성

```
WorkDetailScreen (in-progress 상태)
  ↓
"일지 작성" 버튼 클릭
  ↓
❌ SnackBar("일지 작성 (구현 예정)")
  ↓
❌ Bottom Sheet 표시 안 됨 (흐름 단절)
```

**파일**: `work_detail_screen.dart` line 1007-1015

```dart
void _handleCreateWorkLog() {
  // TODO: 일지 작성 Bottom Sheet 표시
  // Note: work_log_form_bottom_sheet.dart 구현 시 연결 예정
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('일지 작성 (구현 예정)'),
      duration: Duration(seconds: 2),
    ),
  );
}
```

**🚨 문제점**:
- 일지 작성 버튼은 있지만 폼이 없음
- `work_log_form_bottom_sheet.dart`가 TODO로 언급되지만 파일 없음
- **파트너가 작업 진행 상황을 기록할 수 없음**

**참고**:
- `work_log_bottom_sheet.dart`는 **조회용**으로 존재함
- 하지만 **작성용** Bottom Sheet는 없음

---

#### ⚠️ 흐름 불완전: 평가 확인

```
WorkDetailScreen (completed 상태, 파트너 시점)
  ↓
"일지 상세" 버튼 클릭
  ↓
일지만 확인 가능
  ↓
❌ 농가가 남긴 평가를 볼 수 있는 화면 없음
```

**파일**: `work_detail_screen.dart` line 940-942

```dart
} else if (_work.status == 'completed') {
  label = '일지 상세';
  onPressed = _handleViewWorkLogs;
}
```

**⚠️ 문제점**:
- 작업 완료 후 농가가 남긴 평가를 확인할 방법이 없음
- 평점은 User 모델에 저장되지만 상세 리뷰는 볼 수 없음
- **피드백 루프가 닫히지 않음**

---

### 3.4 파트너 여정 종합 평가

| 여정 구간 | 완결성 | 문제점 | 해결 방법 |
|----------|--------|--------|----------|
| 회원가입 → 프로필 설정 | ✅ 완결 | 없음 | - |
| 프로필 설정 → 장비 등록 | 🚨 **단절** | 장비 등록 화면 없음 | EquipmentRegistrationScreen 추가 |
| 작업 찾기 → 신청 | ✅ 완결 | 없음 | - |
| 수락 대기 → 작업 확정 | ✅ 완결 | 없음 | - |
| 작업 시작 | ✅ 완결 | 없음 | - |
| 일지 작성 | 🚨 **단절** | 일지 작성 폼 없음 | WorkLogFormBottomSheet 추가 |
| 평가 확인 | ⚠️ **불완전** | 평가 확인 화면 없음 | ReviewDetailScreen 추가 (선택) |

**종합 의견**:
- 파트너의 핵심 여정(작업 찾기, 신청, 시작)은 대부분 완결됨
- **장비 등록과 일지 작성**이 빠져서 여정이 불완전
- 와이어프레임 목적상 이 두 화면은 필수

---

## 4. 사용자 여정 다이어그램

### 4.1 농가 전체 여정

```mermaid
journey
    title 농가의 단감 앱 사용 여정
    section 회원가입
      스플래시 화면: 5: 농가
      로그인 화면: 5: 농가
      회원가입: 4: 농가
      프로필 설정: 5: 농가
    section 작업 등록
      홈 화면: 5: 농가
      등록 버튼 클릭: 5: 농가
      작업 등록 7단계: 4: 농가
      등록 완료 화면: 5: 농가
    section 신청 검토
      알림 확인: 5: 농가
      채팅 탭 이동: 5: 농가
      신청자 목록 확인: 4: 농가
      프로필 검토: 4: 농가
      파트너 선택: 5: 농가
    section 작업 진행
      작업 탭 이동: 5: 농가
      진행 상황 확인: 4: 농가
      일지 확인: 4: 농가
      채팅으로 소통: 5: 농가
    section 작업 완료
      완료 검수: 4: 농가
      후기 작성 버튼: 3: 농가
      후기 작성 화면: 1: 농가
```

**주요 지표**:
- ✅ 만족도 4-5점: 회원가입, 작업 등록, 신청 검토, 작업 진행
- 🚨 만족도 1-2점: **후기 작성 화면** (흐름 단절)

---

### 4.2 파트너 전체 여정

```mermaid
journey
    title 파트너의 단감 앱 사용 여정
    section 회원가입
      스플래시 화면: 5: 파트너
      로그인 화면: 5: 파트너
      회원가입: 4: 파트너
      프로필 설정: 5: 파트너
      장비 등록 유도: 3: 파트너
      장비 등록 화면: 1: 파트너
    section 작업 찾기
      홈 화면: 5: 파트너
      작업 목록 탐색: 4: 파트너
      작업 상세 확인: 5: 파트너
      작업 신청: 5: 파트너
      채팅방 생성: 5: 파트너
    section 수락 대기
      채팅 탭 확인: 5: 파트너
      대기 메시지: 4: 파트너
      선택 알림: 5: 파트너
    section 작업 수행
      작업 탭 이동: 5: 파트너
      예정 작업 확인: 5: 파트너
      작업 시작 확인: 5: 파트너
      일지 작성 버튼: 3: 파트너
      일지 작성 폼: 1: 파트너
    section 완료 후
      완료 요청: 4: 파트너
      검수 대기: 4: 파트너
      평가 확인: 2: 파트너
```

**주요 지표**:
- ✅ 만족도 4-5점: 회원가입(장비 제외), 작업 찾기, 수락 대기, 작업 시작
- 🚨 만족도 1-2점: **장비 등록 화면**, **일지 작성 폼** (흐름 단절)
- ⚠️ 만족도 2-3점: 평가 확인 (불완전)

---

### 4.3 역할 간 상호작용 플로우

```mermaid
sequenceDiagram
    participant F as 농가
    participant App as 단감 앱
    participant P as 파트너

    Note over F: 1. 작업 등록
    F->>App: 작업 등록 (7단계)
    App->>App: 작업 공고 생성

    Note over P: 2. 작업 찾기
    P->>App: 작업 목록 조회
    P->>App: 작업 상세 확인
    P->>App: 작업 신청
    App->>App: Application 생성
    App->>App: ChatRoom 생성

    Note over F: 3. 신청 검토
    App->>F: 알림 (신청 도착)
    F->>App: 채팅방 진입
    App->>F: 신청자 목록 표시
    F->>App: 파트너 선택 (수락)
    App->>App: Work 생성 (와이어프레임에서는 더미)

    Note over P,F: 4. 작업 진행
    P->>App: 작업 시작 확인
    P->>App: 일지 작성 ❌
    F->>App: 일지 확인
    P->>App: 완료 요청
    F->>App: 검수 승인

    Note over F: 5. 후기 작성
    F->>App: 후기 작성 버튼 ❌

    Note over P: 6. 평가 확인
    P->>App: 평가 확인 ❌
```

**상호작용 지점**:
1. ✅ 작업 등록 → 신청 (완결)
2. ✅ 신청 → 수락 (완결)
3. ✅ 작업 시작 (완결)
4. 🚨 일지 작성 (단절)
5. 🚨 후기 작성 (단절)
6. ⚠️ 평가 확인 (불완전)

---

### 4.4 와이어프레임 화면 연결 맵

```mermaid
graph TD
    Start([시작]) --> Splash[SplashScreen]
    Splash --> Login[LoginScreen]
    Login --> Signup[SignupScreen]
    Signup --> Profile[ProfileSetupScreen]

    Profile -->|농가| Home[RootTab - 홈]
    Profile -->|파트너| Equipment[❌ 장비등록]
    Equipment -.->|스킵| Home

    Home --> JobCreate[JobCreateScreen]
    JobCreate --> JobComplete[JobCreateCompleteScreen]
    JobComplete --> Home

    Home --> JobDetail[JobDetailScreen]
    JobDetail -->|파트너| JobApply[JobApplicationScreen]
    JobApply --> ChatRoom[ChatRoomScreen]

    Home --> Chats[ChatsScreen]
    Chats --> ChatRoom

    ChatRoom -->|농가 수락| Work[PartnersScreen]
    Work --> WorkDetail[WorkDetailScreen]

    WorkDetail -->|시작| StartSheet[WorkStartConfirmationBottomSheet]
    StartSheet --> WorkDetail

    WorkDetail -->|일지 작성| LogForm[❌ WorkLogFormBottomSheet]
    WorkDetail -->|일지 조회| LogView[WorkLogBottomSheet]

    WorkDetail -->|완료-농가| Review[❌ ReviewDialog]
    WorkDetail -->|완료-파트너| ReviewCheck[❌ 평가확인]

    style Equipment fill:#ff9999
    style LogForm fill:#ff9999
    style Review fill:#ff9999
    style ReviewCheck fill:#ffcccc
```

**범례**:
- 흰색 박스: ✅ 화면 존재
- 빨간색 박스 (❌): 🚨 화면 없음 (흐름 단절)
- 연한 빨간색 박스: ⚠️ 화면 불완전

---

## 5. 발견된 흐름 단절

### 5.1 Critical - 여정 단절 (3개)

#### 🚨 C-1: 장비 등록 화면 없음

**위치**: `profile_setup_screen.dart` line 189-202

**문제**:
- 프로필 설정에서 "장비 먼저 등록하기" 버튼 클릭 시 SnackBar만 표시
- 실제 장비 등록 화면이 없음
- 라우트도 등록되지 않음

**영향**:
- 파트너가 장비 없이 가입 완료됨
- 작업 신청 시 "장비를 먼저 등록해주세요" 경고만 반복

**사용자 경험**:
```
파트너: "장비를 등록해야겠다"
        ↓
       버튼 클릭
        ↓
       "구현 예정" 메시지 ❌
        ↓
       "어? 어디로 가야 하지?" (혼란)
```

**해결 방법**:
- `EquipmentRegistrationScreen` 추가
- `app_router.dart`에 `/equipment-registration` 라우트 추가
- 프로필 설정에서 라우트 연결

---

#### 🚨 C-2: 일지 작성 폼 없음

**위치**: `work_detail_screen.dart` line 1007-1015

**문제**:
- "일지 작성" 버튼 클릭 시 SnackBar만 표시
- `WorkLogFormBottomSheet` 파일이 아예 없음

**영향**:
- 파트너가 작업 진행 상황을 기록할 수 없음
- 농가는 진행 상황을 알 수 없음

**사용자 경험**:
```
파트너: "오늘 4시간 작업했는데 일지에 기록해야지"
        ↓
       "일지 작성" 버튼 클릭
        ↓
       "구현 예정" 메시지 ❌
        ↓
       "아... 기록을 못 하네" (불만)
```

**참고**:
- `WorkLogBottomSheet` (조회용)는 있음
- 하지만 **작성용** Bottom Sheet는 없음

**해결 방법**:
- `WorkLogFormBottomSheet` 추가
- 작업 시간, 진행률, 작업 내용, 사진 입력 필드 구현

---

#### 🚨 C-3: 후기 작성 화면 없음

**위치**: `work_detail_screen.dart` line 959-968

**문제**:
- 작업 완료 후 "후기 작성" 버튼 클릭 시 SnackBar만 표시
- 후기 작성 Dialog/화면이 없음

**영향**:
- 농가가 파트너에 대한 평가를 남길 수 없음
- 평점 시스템이 작동하지 않음
- **농가의 여정이 완료되지 않음**

**사용자 경험**:
```
농가: "작업 잘 완료됐네, 후기 남겨야지"
      ↓
     "후기 작성" 버튼 클릭
      ↓
     "구현 예정" 메시지 ❌
      ↓
     "평가를 못 남기네..." (실망)
```

**해결 방법**:
- `ReviewDialog` 또는 `ReviewScreen` 추가
- 별점, 코멘트 입력 필드 구현

---

### 5.2 Major - 불편한 흐름 (2개)

#### ⚠️ M-1: 채팅 버튼 미연결

**위치**: `work_detail_screen.dart` line 996-1003

**문제**:
- "채팅하기" 버튼 클릭 시 "구현 예정" 메시지만 표시
- 실제로는 ChatRoomScreen으로 이동하는 라우트만 연결하면 됨

**영향**:
- 작업 상세에서 바로 채팅으로 갈 수 없음
- 사용자가 홈 → 채팅 탭으로 수동 이동해야 함

**해결 방법**:
- Work 모델에 `chatRoomId` 추가
- `context.push('/chats/${work.chatRoomId}')` 연결

---

#### ⚠️ M-2: 평가 확인 화면 불완전

**위치**: `work_detail_screen.dart` line 940-942

**문제**:
- 작업 완료 후 파트너가 받은 평가를 확인할 방법이 없음
- User 모델에 rating은 있지만 상세 리뷰는 볼 수 없음

**영향**:
- 파트너가 자신의 평가를 못 봄
- 피드백 루프가 닫히지 않음

**해결 방법**:
- `ReviewDetailScreen` 또는 WorkDetailScreen 내 리뷰 섹션 추가
- 농가가 남긴 별점, 코멘트 표시

---

### 5.3 흐름 단절 종합

| 구분 | 화면 | 우선순위 | 영향도 | 해결 난이도 |
|------|------|---------|--------|------------|
| 🚨 C-1 | 장비 등록 | Critical | 높음 | 중간 |
| 🚨 C-2 | 일지 작성 폼 | Critical | 높음 | 중간 |
| 🚨 C-3 | 후기 작성 | Critical | 높음 | 쉬움 |
| ⚠️ M-1 | 채팅 버튼 연결 | Major | 중간 | 쉬움 |
| ⚠️ M-2 | 평가 확인 | Major | 중간 | 쉬움 |

**우선순위 판단 기준**:
- **Critical**: 여정이 완전히 끊김, 사용자가 다음 단계로 못 감
- **Major**: 불편하지만 우회 가능, 사용자 경험 저하

---

## 6. 개선 권장사항

### 6.1 와이어프레임 완성을 위한 필수 작업

#### 우선순위 1 - 여정 단절 해결

**1. 장비 등록 화면 추가**

**파일 생성**: `lib/features/my/views/equipment_registration_screen.dart`

**기능**:
- 장비 종류 선택 (트랙터, 콤바인, 드론 등)
- 제조사, 모델명, 연식 입력
- "등록하기" 버튼 → Equipment 목록에 추가
- "나중에" 버튼 → 홈으로 이동

**라우트 추가**: `app_router.dart`
```dart
GoRoute(
  path: '/equipment-registration',
  name: 'equipment-registration',
  builder: (context, state) => const EquipmentRegistrationScreen(),
),
```

**연결**: `profile_setup_screen.dart` line 193
```dart
context.pushNamed('equipment-registration');
```

---

**2. 일지 작성 Bottom Sheet 추가**

**파일 생성**: `lib/features/partners/views/work_log_form_bottom_sheet.dart`

**기능**:
- 작업 날짜 선택
- 작업 시간 입력 (시작/종료 또는 총 시간)
- 진행률 슬라이더 (0-100%)
- 작업 내용 텍스트 입력
- (선택) 사진 첨부
- "저장" 버튼 → WorkLog 생성

**연결**: `work_detail_screen.dart` line 1007
```dart
WorkLogFormBottomSheet.show(
  context,
  work: _work,
  onSubmit: (workLog) {
    // 더미 데이터에 추가
    DummyData.dummyWorkLogs.add(workLog);
    setState(() {});
  },
);
```

---

**3. 후기 작성 Dialog 추가**

**파일 생성**: `lib/features/partners/views/dialogs/review_dialog.dart`

**기능**:
- 별점 선택 (1-5)
- 코멘트 입력 (100자 이내)
- "제출" 버튼 → Review 생성

**연결**: `work_detail_screen.dart` line 961
```dart
ReviewDialog.show(
  context,
  work: _work,
  onSubmit: (review) {
    // 더미 데이터에 추가
    DummyData.dummyReviews.add(review);
    // User rating 업데이트 (더미)
  },
);
```

---

#### 우선순위 2 - 불편한 흐름 개선

**1. 채팅 버튼 연결**

**파일 수정**: `work_detail_screen.dart` line 996-1003

```dart
void _handleChat() {
  // Work에서 chatRoomId 가져오기
  final chatRoomId = _getChatRoomIdForWork(_work.jobId);

  if (chatRoomId != null) {
    context.push('/chats/$chatRoomId');
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('채팅방을 찾을 수 없습니다')),
    );
  }
}

String? _getChatRoomIdForWork(String jobId) {
  try {
    final chatRoom = DummyData.dummyChatRooms.firstWhere(
      (room) => room.jobId == jobId,
    );
    return chatRoom.id;
  } catch (e) {
    return null;
  }
}
```

---

**2. 평가 확인 화면 추가 (선택)**

**파일 생성**: `lib/features/partners/views/dialogs/review_detail_dialog.dart`

**기능**:
- 농가가 남긴 별점 표시
- 코멘트 표시
- "확인" 버튼

**연결**: `work_detail_screen.dart`에 "평가 확인" 버튼 추가

---

### 6.2 와이어프레임 체크리스트

**여정 단절 해결**:
- [ ] 장비 등록 화면 추가
- [ ] 일지 작성 폼 추가
- [ ] 후기 작성 Dialog 추가

**불편한 흐름 개선**:
- [ ] 채팅 버튼 연결
- [ ] 평가 확인 화면 추가 (선택)

**검증**:
- [ ] 농가 전체 여정 테스트 (회원가입 → 후기 작성)
- [ ] 파트너 전체 여정 테스트 (회원가입 → 평가 확인)
- [ ] 역할 간 상호작용 테스트 (신청 → 수락 → 작업 → 평가)

---

### 6.3 화면 설계 가이드

#### 1. 장비 등록 화면

**레이아웃**:
```
+----------------------------------+
| ← 장비 등록                       |
+----------------------------------+
| 장비 종류 *                       |
| [트랙터 ▼]                        |
|                                  |
| 제조사                            |
| [존디어___________]              |
|                                  |
| 모델명                            |
| [6M Series________]              |
|                                  |
| 연식                              |
| [2020_____]                      |
|                                  |
| 현재 상태                         |
| [점검 완료 ▼]                     |
|                                  |
| [    등록하기    ]               |
| [    나중에      ]               |
+----------------------------------+
```

**필수 입력**: 장비 종류
**선택 입력**: 제조사, 모델명, 연식, 상태

---

#### 2. 일지 작성 Bottom Sheet

**레이아웃**:
```
+----------------------------------+
| 작업 일지 작성                    |
+----------------------------------+
| 작업 날짜                         |
| [2025-11-11]                     |
|                                  |
| 작업 시간                         |
| [08:00] ~ [12:00]  (4시간)       |
|                                  |
| 진행률                            |
| [●--------------------] 65%      |
|                                  |
| 작업 내용                         |
| [____________________]           |
| [____________________]           |
| [____________________]           |
|                                  |
| 📷 사진 추가 (선택)               |
| [+ 사진 선택]                     |
|                                  |
| [    저장하기    ]               |
+----------------------------------+
```

---

#### 3. 후기 작성 Dialog

**레이아웃**:
```
+----------------------------------+
|                                  |
|   김파트너 님에 대한 평가         |
|                                  |
|      ★ ★ ★ ★ ☆                |
|                                  |
|   한 줄 평가                      |
|   [____________________]         |
|   [____________________]         |
|                                  |
|   [취소]         [제출하기]      |
|                                  |
+----------------------------------+
```

---

### 6.4 예상 작업 시간

| 작업 | 예상 시간 | 난이도 |
|------|----------|--------|
| 장비 등록 화면 | 3-4시간 | 중간 |
| 일지 작성 Bottom Sheet | 4-5시간 | 중간 |
| 후기 작성 Dialog | 2-3시간 | 쉬움 |
| 채팅 버튼 연결 | 30분 | 쉬움 |
| 평가 확인 화면 | 2-3시간 | 쉬움 |
| **합계** | **12-16시간** | - |

**와이어프레임 완성 목표**: 약 2일 (1인 기준)

---

## 7. 결론

### 7.1 와이어프레임 완성도 평가

**전체 완성도**: 85%

**완결된 여정**:
- ✅ 회원가입 및 프로필 설정 (100%)
- ✅ 작업 등록 (100%)
- ✅ 작업 찾기 및 신청 (100%)
- ✅ 신청 검토 및 파트너 선택 (100%)
- ✅ 작업 시작 (100%)

**미완성 여정**:
- 🚨 장비 등록 (0%)
- 🚨 일지 작성 (50% - 조회는 가능, 작성은 불가)
- 🚨 후기 작성 (0%)
- ⚠️ 평가 확인 (30% - rating은 있지만 상세 리뷰는 없음)

---

### 7.2 핵심 발견 사항

**1. 사용자 여정 관점에서는 대부분 완성됨**
- 핵심 플로우(작업 등록, 신청, 매칭)는 모두 동작
- 화면 전환이 자연스럽고 직관적

**2. 여정의 시작과 끝이 불완전**
- 시작: 파트너의 장비 등록이 빠짐
- 끝: 농가의 후기 작성, 파트너의 평가 확인이 빠짐

**3. 작업 진행 중 기록 기능 부재**
- 파트너가 일지를 작성할 수 없음
- 농가가 실시간 진행 상황을 파악하기 어려움

---

### 7.3 권장 사항

**와이어프레임 완성을 위한 최소 작업**:
1. ✅ 장비 등록 화면 추가
2. ✅ 일지 작성 Bottom Sheet 추가
3. ✅ 후기 작성 Dialog 추가

**추가 개선 사항 (선택)**:
1. 채팅 버튼 연결
2. 평가 확인 화면 추가

**최종 의견**:
현재 와이어프레임은 **핵심 플로우는 잘 완성**되었으나, **시작과 끝 부분이 비어 있습니다**. 장비 등록, 일지 작성, 후기 작성 3개 화면만 추가하면 **완전한 사용자 여정**을 제공할 수 있습니다.

이 화면들은 구현 난이도도 낮고 작업 시간도 짧아서, Firebase 연동 전에 빠르게 완성할 수 있습니다.

---

**작성자**: Claude Code
**검토 완료일**: 2025-11-11
**다음 단계**: 장비 등록, 일지 작성, 후기 작성 화면 추가

---

## 부록: 구현 세부사항

구현 레벨의 상세 분석은 별도 문서 `USER_FLOW_REVIEW_IMPLEMENTATION.md`를 참조하세요.
- Work 생성 로직
- Application status 필드
- 상태 동기화 로직
- Firebase 연동 가이드
