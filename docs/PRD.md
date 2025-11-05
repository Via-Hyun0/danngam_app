# 단감 (Danngam) PRD v2.0
## Product Requirements Document - For Development Team

**Version:** 2.0  
**Date:** 2025-11-04  
**Target Release:** 2025년 11월 말  
**Status:** Ready for Development

---

## 1. Executive Summary

### 1.1 What We're Building
농가와 농기계 작업 전문가를 연결하는 **양방향 매칭 플랫폼**. 당근마켓의 지역 기반 접근 + 숨고의 전문가 연결을 농작업에 특화.

**핵심 특징:**
- 하나의 통합 앱 (역할 구분 없음)
- 누구나 작업 요청 가능 (농가)
- 장비 등록하면 작업 제공 가능 (파트너스)
- 관심 표시 → 농가 확인 → 채팅 → 견적서 → 작업 진행 → 평가 (2단계 플로우)

### 1.2 Core Goals
1. **접근성**: 60대+ 고령 사용자도 3단계로 작업 요청
2. **투명성**: 장비 정보, 작업 일지, 평판 완전 공개
3. **신뢰성**: 자동 기록, 상호 평가로 신뢰 구축

### 1.3 Success Metrics (출시 후 3개월)
- 누적 사용자: **100명**
- 채팅 연결: **30건**
- 작업 완료: **15건**
- 평균 만족도: **4.0/5.0**
- 재사용률: **40%**

---

## 2. Target Users & Key Scenarios

### 2.1 Primary Users

**김철수 (65세, 벼농사 5ha)**
- 스마트폰: 하 (카카오톡만)
- 보유 장비: 없음
- 니즈: 트랙터 경운 작업 필요

**이영수 (48세, 트랙터 보유)**
- 스마트폰: 중
- 보유 장비: 트랙터, 이앙기
- 니즈: 장비 활용도 높이기 + 부수입
- 활동: **농가 + 파트너스** 양쪽

### 2.2 Core Scenarios

#### Scenario A: 작업 매칭 (파트너스 → 농가) - **2단계 플로우**
```
1. [파트너스] 홈에서 작업 발견 (지도/리스트)
2. [파트너스] 관심 표시 (❤️) → 농가에게 알림 (채팅방 미생성)
3. [농가] 푸시 알림 수신 "OO님이 관심을 보였습니다"
4. [농가] [받은 관심 목록] 확인 → 파트너스 프로필/장비/리뷰 조회
5. [농가] 선택한 파트너스와 [채팅하기] → **이 시점에 채팅방 생성**
6. [파트너스] 견적서 작성/전송 (금액, 일정, 계획)
7. [농가] 견적서 검토 → 채팅으로 협의
8. [농가] 작업 시작 확정
9. [파트너스] 작업 일지 작성 (진행 상황 + 사진)
10. [양측] 작업 완료 → 상호 평가
```

#### Scenario B: 작업 요청 (농가)
```
1. [농가] FAB 버튼 → 작업 등록 (5단계)
   - 작업 유형 → 위치 → 일정 → 조건 → 금액
2. [농가] 등록 완료 → 관심 대기
3. [농가] "내 작업" 탭에서 진행 상황 확인
```

#### Scenario C: 파트너스 찾기 (농가가 프로필 확인)
```
1. [농가] 작업 등록 → 관심 표시 3건 수신
2. [농가] [받은 관심 목록 보기]
3. [농가] 파트너스 A 카드 탭
4. [농가] **프로필 상세 화면 진입** ⭐
   - 이영수 ★4.8 (32건 완료)
   - 보유 장비: 트랙터 TYM T2540, 이앙기 PF80
   - 최근 리뷰 3건 확인
5. [농가] 장비명 탭 → 장비 상세 보기 (사진/스펙)
6. [농가] [채팅하기] 버튼 → 채팅방 이동
7. [농가] 조건 협의 → 작업 시작
```

#### Scenario D: 양방향 활동
```
- 오전: 대형 트랙터 작업 요청 등록 (농가 역할)
- 오후: 소형 트랙터로 다른 작업에 관심 표시 (파트너스 역할)
→ 동일 앱에서 역할 전환
```

---

## 3. Feature Requirements

### 3.1 Priority Definition
- **P0**: MVP 필수 (11월 출시 전)
- **P1**: 출시 후 1-2개월 내
- **P2**: Phase 2 이후

### 3.2 Feature Matrix

#### 인증 & 프로필
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 스플래시 화면 | 자동 로그인 체크, 토큰 검증 | P0 | 0.5d |
| 소셜 로그인 | 카카오/Apple | P0 | 2d |
| 프로필 설정 | 닉네임, 지역, 사진 | P0 | 1d |
| 사용자 프로필 조회 | 다른 사용자 프로필 상세 보기 | P0 | 2d |
| 튜토리얼 | 첫 사용 가이드 | P1 | 1d |

#### 작업 관리
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 작업 등록 | 5단계 폼 | P0 | 3d |
| 작업 탐색 (지도) | Google Maps | P0 | 3d |
| 작업 탐색 (리스트) | 스크롤 리스트 | P0 | 2d |
| 필터링 | 작업종류/거리/작물 | P0 | 2d |
| 관심 표시 | ❤️ 버튼 | P0 | 1d |
| 내 작업 관리 | 등록/지원 작업 조회 | P0 | 2d |
| 작업 수정/삭제 | 요청 수정 | P1 | 1d |

#### 장비 관리
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 장비 등록 | 제조사/모델/연식/사진 | P0 | 2d |
| 장비 수정/삭제 | 장비 정보 관리 | P0 | 1d |
| 장비 목록 | 내 장비 조회 | P0 | 1d |
| 장비 상세 보기 | 읽기 전용 상세 화면 (사진/스펙) | P1 | 1d |

**Note**: 장비 없어도 앱 사용 가능 (작업 요청만)

#### 메시징
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 채팅방 생성 | 농가가 관심 목록에서 [채팅하기] 클릭 시 | P0 | 2d |
| 1:1 채팅 | 텍스트 메시지 | P0 | 3d |
| 이미지 전송 | 작업 사진 공유 | P0 | 2d |
| 견적서 작성 | 채팅 내 폼 | P0 | 3d |
| 견적서 카드 | 특수 메시지 형태 | P0 | 2d |
| 푸시 알림 | FCM | P0 | 2d |
| Rate Limiting | 하루 20건 | P0 | 1d |
| 자동 만료 | 7일 후 종료 | P0 | 1d |

#### 작업 진행 관리
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 작업 착수 확정 | 요청자가 제공자 선택 | P0 | 2d |
| 작업 상태 관리 | open/matched/in_progress/completed | P0 | 2d |
| 작업 일지 작성 | 메모 + 사진 (최대 3장) | P0 | 2d |
| 작업 일지 조회 | 타임라인 뷰 | P0 | 2d |
| 작업 완료 처리 | 양측 확정 | P0 | 1d |
| 작업 취소 | 진행 중 취소 | P1 | 1d |

#### 평가 & 평판
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 별점 평가 | 1-5점 | P0 | 1d |
| 리뷰 작성 | 텍스트 100자 | P0 | 1d |
| 평판 계산 | 자동 집계 | P0 | 2d |
| 평가 조회 | 받은 평가 목록 | P0 | 1d |
| 악의적 평가 신고 | 신고 시스템 | P1 | 2d |

#### 안전 장치
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 사용자 신고 | 부적절 행동 신고 | P0 | 2d |
| 작업 신고 | 허위 작업 신고 | P0 | 1d |
| 3진 아웃 | 자동 제재 | P0 | 1d |
| 차단 기능 | 특정 사용자 차단 | P1 | 1d |

#### 마이페이지
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 프로필 조회/수정 | 닉네임, 프로필 사진, 지역 | P0 | 1d |
| 내 평판 조회 | 평균평점/완료건수/리뷰 | P0 | 1d |
| 작업 이력 | 요청/제공 작업 히스토리 | P0 | 1d |
| 알림 설정 | 푸시 알림 on/off, 유형별 설정 | P0 | 1d |
| 설정 | 계정/로그아웃 | P0 | 0.5d |

#### 공통 UI
| Feature | Description | Priority | Estimate |
|---------|-------------|----------|----------|
| 이미지 갤러리 | 확대/스와이프 보기 | P1 | 1d |
| 로딩 상태 | Shimmer/Spinner | P0 | 0.5d |
| 에러 처리 | 에러 메시지/재시도 | P0 | 0.5d |

### 3.3 Out of Scope (Phase 1)
❌ 결제 시스템  
❌ 수익 대시보드  
❌ 파트너스 등급제  
❌ AI 매칭 추천  
❌ 작업 예약 캘린더

---

## 4. Information Architecture

### 4.1 App Structure (Full Tree)

```
┌─ 단감 앱 (역할 구분 없음 - 모든 사용자 동일)
│
├─ 스플래시
│  └─ 자동 로그인 체크 → 메인 or 로그인
│
├─ 인증 (Auth)
│  ├─ 소셜 로그인 (카카오/Apple)
│  └─ 프로필 설정 (닉네임, 활동지역, 프로필 사진)
│
├─ 하단 탭 네비게이션 (4개)
│  │
│  ├─ [홈] 작업 찾기
│  │  ├─ 지도 뷰 (주변 작업 요청)
│  │  ├─ 리스트 뷰
│  │  └─ 필터 (작업 종류/거리/작물)
│  │
│  ├─ [내 작업] 요청/지원 관리
│  │  ├─ 탭: [내가 등록한 작업]
│  │  │  ├─ 작업 요청 목록
│  │  │  ├─ 받은 관심 목록
│  │  │  ├─ 진행 상태별 필터 (대기/매칭/진행중/완료)
│  │  │  └─ 작업 상세 → 진행 상황 확인
│  │  └─ 탭: [내가 관심 표시한 작업]
│  │     ├─ 관심 표시한 작업 목록
│  │     ├─ 지원 현황 (대기/선택됨)
│  │     └─ 진행 중인 작업 상태
│  │
│  ├─ [채팅] 메시지
│  │  ├─ 채팅방 목록
│  │  ├─ 1:1 대화
│  │  ├─ 견적서 작성/전송
│  │  ├─ 견적서 상세보기
│  │  └─ 작업 시작 확정 (채팅 내)
│  │
│  └─ [MY] 마이페이지
│     ├─ 프로필 정보
│     ├─ 내 평판 (평점/리뷰)
│     ├─ 보유 장비 관리
│     ├─ 작업 이력
│     │  ├─ 요청했던 작업
│     │  ├─ 제공했던 작업
│     │  └─ 작업별 진행 일지 조회
│     ├─ 내가 남긴/받은 평가
│     └─ 설정
│        ├─ 알림 설정 (유형별 on/off)
│        ├─ 계정 관리
│        └─ 로그아웃
│
├─ 플로팅 액션 버튼 (FAB)
│  └─ [+] 작업 요청 등록 (5단계)
│     ├─ Step 1: 작업 유형 선택
│     ├─ Step 2: 위치 선택 (지도)
│     ├─ Step 3: 일정 선택 (날짜)
│     ├─ Step 4: 작업 조건 (면적/설명)
│     └─ Step 5: 희망 금액
│
├─ 사용자 프로필 조회 (타인)
│  ├─ 프로필 정보 (이름/지역/가입일)
│  ├─ 평판 (평점/완료건수)
│  ├─ 보유 장비 목록 (탭 → 장비 상세)
│  ├─ 최근 리뷰 3건
│  └─ [채팅하기] 버튼
│
├─ 장비 상세 보기 (읽기 전용)
│  ├─ 사진 갤러리 (스와이프)
│  ├─ 스펙 상세 (제조사/모델/연식)
│  └─ 소유자 정보
│
├─ 작업 진행 관리
│  ├─ 작업 착수 확정
│  ├─ 작업 진행 상황 (일지 타임라인)
│  ├─ 작업 일지 작성
│  └─ 작업 완료 처리
│
└─ 공통 기능
   ├─ 작업 상세 보기
   ├─ 관심 표시 (❤️)
   ├─ 이미지 갤러리 (확대/스와이프)
   ├─ 평가 시스템
   ├─ 신고 기능
   └─ 푸시 알림
```

### 4.2 Navigation Flow

#### 주요 라우팅 경로
```
/splash → 스플래시 화면
  ├─ 토큰 유효 → /home
  └─ 토큰 무효 → /auth/login

/auth/login → 소셜 로그인
/auth/profile-setup → 프로필 설정

/home (탭 0)
  ├─ /home/map → 지도 뷰
  ├─ /home/list → 리스트 뷰
  ├─ /home/filter → 필터 (Bottom Sheet)
  └─ /job/:id → 작업 상세

/my-jobs (탭 1)
  ├─ /my-jobs/posted → 내가 등록한 작업
  ├─ /my-jobs/interested → 내가 관심 표시한 작업
  └─ /my-jobs/:id/interests → 받은 관심 목록
     └─ /user/:userId → 사용자 프로필 조회

/chats (탭 2)
  ├─ /chats → 채팅방 목록
  └─ /chats/:roomId → 1:1 채팅
     ├─ /chats/:roomId/quotation → 견적서 작성 (Bottom Sheet)
     └─ /chats/:roomId/quotation/:id → 견적서 상세 (Modal)

/my (탭 3)
  ├─ /my/profile → 프로필 수정
  ├─ /my/reputation → 내 평판
  ├─ /my/equipment → 장비 관리
  │  ├─ /my/equipment/add → 장비 추가
  │  └─ /equipment/:id → 장비 상세 보기
  ├─ /my/history → 작업 이력
  ├─ /my/reviews → 받은 평가
  └─ /my/settings → 설정
     ├─ /my/settings/notifications → 알림 설정
     ├─ /my/settings/account → 계정 관리
     └─ logout

/job/create (FAB)
  ├─ step 1-5 → 작업 등록

/user/:userId → 사용자 프로필 조회 (타인)
  ├─ 프로필 정보
  ├─ 평판 통계
  ├─ 보유 장비 목록
  └─ [채팅하기] → /chats/create?user=:userId

/equipment/:id → 장비 상세 보기 (읽기 전용)
  ├─ 사진 갤러리
  ├─ 스펙 상세
  └─ 소유자 프로필 링크

/work/:jobId
  ├─ /work/:jobId/start → 착수 확정
  ├─ /work/:jobId/progress → 진행 상황
  ├─ /work/:jobId/log → 일지 작성
  └─ /work/:jobId/complete → 완료 처리

/review/:jobId → 평가 작성

/image-viewer → 이미지 갤러리 (확대/스와이프)
```

### 4.3 Screen Components

#### 스플래시
- **스플래시 화면**: `SplashScreen` + Firebase Auth 체크
- **자동 로그인**: `FirebaseAuth.currentUser` 확인

#### 홈 탭
- **지도 뷰**: `GoogleMap` + 커스텀 마커 + 하단 시트
- **리스트 뷰**: `ListView.builder` + 작업 카드
- **필터**: `BottomSheet` (Chip 선택)

#### 작업 등록 (FAB)
- **스텝퍼**: `Stepper` 또는 `PageView` (5단계)
- **위치 선택**: `GoogleMap` (단일 마커)
- **날짜 선택**: `showDateRangePicker`

#### 사용자 프로필 조회 (타인)
- **프로필 카드**: 사진 + 이름 + 지역 + 평판
- **보유 장비**: `GridView` 또는 `ListView` (탭 → 장비 상세)
- **최근 리뷰**: `ListView` (최대 3건)
- **하단 고정**: [채팅하기] 버튼

#### 장비 상세 보기
- **사진 갤러리**: `PageView` (스와이프) + 인디케이터
- **스펙 테이블**: 제조사/모델/연식/마력 등
- **소유자 정보**: 이름 + 평점 (탭 → 프로필)

#### 채팅
- **채팅방 목록**: `ListView` + 읽지 않음 배지
- **1:1 대화**: `ListView` (역순) + 입력창
- **견적서 카드**: 커스텀 위젯 (연한 주황 배경)
- **견적서 작성**: `BottomSheet` (폼)
- **견적서 상세**: `Modal` (전체 화면)

#### 작업 진행
- **착수 확정**: `Dialog` (확인)
- **진행 상황**: `ListView` (타임라인)
- **일지 작성**: `BottomSheet` (텍스트 + 이미지)
- **완료 처리**: `Dialog` (체크리스트)

#### 마이페이지
- **장비 목록**: `GridView` 또는 `ListView` (카드)
- **작업 이력**: `TabBar` + `ListView`
- **평판**: 통계 위젯 (평점/건수/리뷰)
- **알림 설정**: `SwitchListTile` (유형별)

#### 공통 UI
- **이미지 갤러리**: `PhotoView` 또는 `InteractiveViewer` (확대/스와이프)
- **로딩**: `CircularProgressIndicator` 또는 `Shimmer`
- **에러**: `SnackBar` + 재시도 버튼
- **Empty State**: 빈 상태 안내 (일러스트 + 메시지)

**Note**: 상세 UI 디자인은 Figma 참조

---

## 5. Data Model

### 5.1 Core Collections

#### users
```javascript
{
  uid: string,
  displayName: string,
  profileImageUrl: string?,
  region: string,
  
  // 통계
  rating: number,
  completedJobsAsRequester: number,  // 농가로 완료
  completedJobsAsProvider: number,   // 파트너스로 완료
  totalReviews: number,
  
  // 파트너스
  hasEquipment: boolean,  // 장비 등록 여부
  
  createdAt: timestamp
}
```

#### equipment
```javascript
{
  equipmentId: string,
  ownerId: string,  // users.uid
  type: "tractor" | "transplanter" | "drone" | "combine" | "etc",
  manufacturer: string,
  model: string,
  year: number,
  imageUrls: string[],
  createdAt: timestamp
}
```

#### jobs
```javascript
{
  jobId: string,
  requesterId: string,  // users.uid
  type: string,
  location: { latitude, longitude, address },
  schedule: { startDate, endDate },
  budget: number,
  description: string,
  
  // 상태
  status: "open" | "matched" | "in_progress" | "completed" | "cancelled",
  
  // 매칭
  confirmedProviderId: string?,
  agreedAmount: number?,
  
  // 진행
  startedAt: timestamp?,
  completedAt: timestamp?,
  
  // 통계
  interestCount: number,
  chatCount: number,
  
  createdAt: timestamp
}
```

#### interests (2단계 플로우 적용)
```javascript
{
  interestId: string,
  jobId: string,
  userId: string,  // 관심 표시한 파트너 ID
  chatRoomId: string | null,  // nullable - 농가가 채팅 시작 전까지 null
  status: 'pending' | 'accepted' | 'declined',  // pending: 대기중, accepted: 채팅 시작됨, declined: 거절됨
  createdAt: timestamp
}
```

#### chatRooms
```javascript
{
  chatRoomId: string,
  jobId: string,
  requesterId: string,
  providerId: string,
  
  quotationSent: boolean,
  quotationId: string?,
  
  status: "active" | "expired",
  expiresAt: timestamp,  // 7일 후
  
  lastMessageAt: timestamp,
  lastMessage: string,
  createdAt: timestamp
}
```

#### messages
```javascript
{
  messageId: string,
  chatRoomId: string,
  senderId: string,
  receiverId: string,
  type: "text" | "image" | "quotation",
  
  text: string?,
  imageUrl: string?,
  quotationId: string?,  // type이 "quotation"일 때
  
  createdAt: timestamp
}
```

#### quotations
```javascript
{
  quotationId: string,
  chatRoomId: string,
  jobId: string,
  providerId: string,
  
  proposedAmount: number,
  availableDates: { startDate, endDate },
  workPlan: string,
  equipmentIds: string[],  // 선택사항
  
  createdAt: timestamp
}
```

#### workLogs
```javascript
{
  logId: string,
  jobId: string,
  chatRoomId: string,
  authorId: string,
  
  content: string,  // 최대 200자
  imageUrls: string[],  // 최대 3장
  
  isSystemLog: boolean,  // 시스템 자동 생성 여부
  createdAt: timestamp
}
```

#### reviews
```javascript
{
  reviewId: string,
  jobId: string,
  chatRoomId: string,
  reviewerId: string,
  revieweeId: string,
  rating: number,  // 1-5
  comment: string?,
  createdAt: timestamp
}
```

### 5.2 Data Relationships
```
users 1:N equipment
users 1:N jobs (as requester)
jobs 1:N interests
interests 1:1 chatRooms
chatRooms 1:N messages
chatRooms 0:1 quotations (최신 견적서 1개)
jobs 1:N workLogs
jobs 1:N reviews
```

---

## 6. Technical Requirements

### 6.1 Tech Stack
```
Frontend:
- Framework: Flutter 3.16+
- State: Riverpod (without generator)
- UI: Material Design 3 커스텀
- Map: google_maps_flutter

Backend:
- Database: Firestore
- Auth: Firebase Auth (카카오/Apple)
- Storage: Firebase Storage
- Push: FCM
- Analytics: Firebase Analytics

Deployment:
- iOS: App Store (13.0+)
- Android: Google Play (API 26+)
```

### 6.2 Performance Targets
| Metric | Target | Priority |
|--------|--------|----------|
| 앱 초기 로딩 | <3초 | P0 |
| 작업 목록 조회 | <1초 | P0 |
| 채팅 메시지 전송 | <2초 | P0 |
| 이미지 업로드 | <5초 (5MB) | P1 |
| 앱 크래시율 | <1% | P0 |

### 6.3 Security
- ✅ HTTPS 통신
- ✅ Firestore Security Rules
- ✅ 최소 권한 (카메라, 위치만)
- ✅ 개인정보 최소 수집 (전화번호 ❌)
- ✅ Rate Limiting (하루 20건)
- ✅ 메시지 30일 후 자동 삭제

### 6.4 Accessibility
- 최소 터치 영역: **48x48dp**
- 주요 버튼 높이: **56dp**
- 텍스트 최소: **14sp**
- 스크린 리더 지원 (TalkBack/VoiceOver)

---

## 7. Success Criteria & Risks

### 7.1 MVP 출시 기준 (11월 말)
- [ ] P0 기능 100% 구현
- [ ] 크래시율 <1%
- [ ] 앱 스토어 심사 통과
- [ ] 내부 테스트 10명 완료
- [ ] Firestore Security Rules 검증

### 7.2 Phase 1 목표 (출시 후 3개월)
- [ ] 누적 사용자 100명
- [ ] 채팅 연결 30건
- [ ] 작업 완료 15건
- [ ] 평균 만족도 4.0/5.0
- [ ] 재사용률 40%

### 7.3 Key Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| 개발 기간 짧음 (4주) | 고 | P0만 집중, P1 제외 |
| 고령 사용자 어려움 | 고 | 큰 버튼(56dp), 단순 플로우 |
| 초기 사용자 부족 | 고 | 농협 협력, 오프라인 홍보 |
| Firebase 비용 | 중 | Spark 플랜, 호출 최적화 |
| 허위 작업 등록 | 중 | 신고 시스템, 3진 아웃 |

---

## 8. Development Timeline

### Week 1 (11/1~11/7): 인프라
- Flutter + Riverpod 설정
- Firebase 연동
- **스플래시 화면 + 자동 로그인**
- 소셜 로그인
- 하단 탭 + FAB

### Week 2 (11/8~11/14): 핵심 기능
- 작업 등록/탐색/상세
- 관심 표시
- **사용자 프로필 조회 (타인)**
- **장비 상세 보기**
- 장비 관리

### Week 3 (11/15~11/21): 채팅
- 채팅방 자동 생성
- 1:1 채팅 + 이미지
- **이미지 갤러리 (확대/스와이프)**
- 견적서 시스템
- 푸시 알림

### Week 4 (11/22~11/30): 작업 진행 & 마무리
- 작업 착수/일지/완료
- 평가 시스템
- 신고 기능
- **알림 설정**
- **로딩/에러 처리**
- 테스트 & 배포

---

## 9. Definition of Done

### Feature Level
- [ ] 코드 작성 완료
- [ ] Firestore Rules 적용
- [ ] 단위 테스트 (핵심 로직)
- [ ] 실제 디바이스 테스트
- [ ] 코드 리뷰 완료

### Sprint Level
- [ ] P0 기능 완료
- [ ] 크래시 제로
- [ ] 성능 목표 달성
- [ ] PM 승인

---

## Appendix

### A. 용어 정의
- **농가**: 기본 역할 (모든 사용자)
- **파트너스**: 장비 등록한 사용자
- **관심 표시**: ❤️ 버튼으로 작업에 관심 나타냄
- **견적서**: 채팅 내 제안서 (금액/일정/계획)
- **작업 일지**: 진행 상황 기록 (메모 200자 + 사진 3장)
- **작업 상태**: open → matched → in_progress → completed

### B. 참고 링크
- Flutter: https://flutter.dev/docs
- Firebase: https://firebase.google.com/docs
- Material Design 3: https://m3.material.io
- 카카오 로그인: https://developers.kakao.com

### C. 연락처
- PM: [이메일]
- 개발 리드: [이메일]
- 디자이너: [이메일]

---

**Document End**

**이 PRD는 개발팀을 위한 제품 명세서입니다.**  
**디자인 상세는 Figma, 비즈니스 전략은 기획서를 참조하세요.**

**핵심 원칙:**
✅ What과 Scope에만 집중  
✅ 개발자가 바로 구현 가능한 수준  
✅ 우선순위 명확  
✅ 측정 가능한 목표

**Version History:**
- v2.1 (2025-11-04): 누락 기능 추가 (스플래시, 프로필 조회, 알림 설정, 장비 상세, 이미지 갤러리)
- v2.0 (2025-11-04): 개발용 PRD로 전면 개편 (5페이지로 압축)
- v1.2 (2025-11-04): 작업 진행 관리 추가
- v1.1 (2025-11-04): 역할 구분 제거
- v1.0 (2025-11-04): 초안