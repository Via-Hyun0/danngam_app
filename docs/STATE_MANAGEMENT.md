# 상태 관리 설계 문서

> **작성일**: 2025-11-05
> **목적**: Riverpod 도입 시 상태 관리 혼란 방지를 위한 설계 가이드

---

## 문제 정의

### 현재 문제점
- "작업"이라는 단어의 이중 의미: Job Posting (공고문) vs Physical Work (실제 농작업)
- 하나의 `JobStatus`로 공고/계약/작업 상태를 모두 관리하여 혼재됨
- "마감"의 애매함: 공고 마감? 파트너 확정? 계약 완료?
- 각 단계의 "닫힘" 개념이 다름

### 해결 방향
**3단계 분리**: Job (공고) → Contract (계약) → WorkLog (작업)

---

## 모델 설계

### 1. Job (공고문)

**책임**: 작업 모집 공고 관리

```dart
enum JobPostingStatus {
  open,       // 모집중 - 파트너들이 관심 표시 가능
  closed,     // 공고 마감 - 계약 완료로 인한 자동 마감
  cancelled,  // 취소 - 농가가 공고 취소
  deleted,    // 삭제 - 농가가 공고 삭제
}

class Job {
  final String jobId;
  final String requesterId;

  // 작물 정보
  final String cropId;
  final String cropName;
  final FieldType fieldType;

  // 작업 정보
  final String type;
  final JobLocation location;
  final JobSchedule schedule;
  final int budget;
  final PaymentType paymentType;
  final String description;
  final double? area;
  final List<String> requirements;

  // 공고 상태
  final JobPostingStatus postingStatus;  // ⭐ 변경

  // 통계
  final int interestCount;
  final int chatCount;

  final DateTime createdAt;
}
```

**제거된 필드** (다른 모델로 이동):
- ~~`JobStatus status`~~ → `JobPostingStatus postingStatus`
- ~~`confirmedProviderId`~~ → `Contract.providerId`
- ~~`agreedAmount`~~ → `Contract.agreedAmount`
- ~~`startedAt`~~ → `WorkLog.startedAt`
- ~~`completedAt`~~ → `WorkLog.completedAt`

---

### 2. Contract (계약서) - 신규 모델

**책임**: 견적서 협상 및 계약 체결 관리

```dart
enum ContractStatus {
  negotiating,      // 논의중 - 채팅 진행중
  quotationSent,    // 견적서 제출됨 - 파트너가 견적서 제출
  providerAccepted, // 파트너 수락 - 파트너가 "최종 제출" 클릭
  farmerConfirmed,  // 농가 확정 - 농가가 "확정" 클릭 → 계약 완료!
  cancelled,        // 계약 취소
}

class Contract {
  final String contractId;
  final String jobId;               // 연결된 공고
  final String providerId;          // 선택된 파트너
  final String chatRoomId;          // 연결된 채팅방

  final ContractStatus status;

  // 견적서 관리
  final List<String> quotationIds;      // 여러 버전 [v1, v2, v3...]
  final String? acceptedQuotationId;    // 최종 선택된 견적서

  // 계약 금액
  final int? agreedAmount;              // 최종 합의 금액

  // 타임스탬프
  final DateTime? providerAcceptedAt;   // 파트너 수락 시간
  final DateTime? farmerConfirmedAt;    // 농가 확정 시간 (계약 완료)

  final DateTime createdAt;             // 계약서 생성 (= 채팅 시작)
}
```

**생성 시점**: 농가가 "받은 관심 목록"에서 "채팅하기" 클릭 시
**완료 시점**: 농가가 견적서에 대해 "확정" 버튼 클릭 시

---

### 3. Quotation (견적서) - 기존 모델 확장

**책임**: 견적서 버전 관리

```dart
enum QuotationStatus {
  draft,       // 작성중 (아직 제출 안함)
  sent,        // 제출됨 - 파트너가 제출
  revised,     // 수정하여 재제출됨
  accepted,    // 선택됨 - 이 견적서로 계약 진행 (파트너가 최종 제출)
  confirmed,   // 확정됨 - 농가가 확정 (계약 완료)
  rejected,    // 거절됨 - 농가가 거절
  superseded,  // 대체됨 - 새 버전이 나와서 무효
}

class Quotation {
  final String quotationId;
  final String chatRoomId;
  final String jobId;
  final String providerId;

  final int version;                // ⭐ 신규: 1, 2, 3... (수정 버전)
  final QuotationStatus status;     // ⭐ 신규

  // 견적 내용
  final int proposedAmount;
  final QuotationDates availableDates;
  final String workPlan;
  final List<String> equipmentIds;

  // 타임스탬프
  final DateTime sentAt;            // 제출 시간
  final DateTime? acceptedAt;       // ⭐ 신규: 파트너 수락 시간
  final DateTime? confirmedAt;      // ⭐ 신규: 농가 확정 시간

  final DateTime createdAt;
}
```

**버전 관리**:
- 파트너가 견적서 수정 시 → 기존 견적서 `status = superseded`, 새 견적서 생성 (`version++`)
- 모든 버전 보관 (이력 관리)

---

### 4. WorkLog (작업 일지) - 신규 모델

**책임**: 실제 농작업 진행 상황 관리

```dart
enum WorkStatus {
  notStarted,   // 미착수 - 계약 완료했지만 작업 시작 전
  started,      // 착수 - 작업 시작 선언
  inProgress,   // 진행중 - 작업 진행 중
  completed,    // 완료 - 작업 완료
  suspended,    // 중단 - 날씨, 장비 문제 등으로 일시 중단
}

class WorkLog {
  final String workLogId;
  final String contractId;          // 연결된 계약
  final String jobId;               // 편의성 (중복이지만 자주 필요)

  final WorkStatus status;

  // 타임스탬프
  final DateTime? startedAt;        // 착수 시간
  final DateTime? completedAt;      // 완료 시간
  final DateTime? suspendedAt;      // 중단 시간

  // 작업 일지
  final List<WorkLogEntry> entries; // 작업 일지 항목들

  final DateTime createdAt;         // 생성 시간 (= 계약 확정 시간)
}

class WorkLogEntry {
  final String entryId;
  final DateTime date;
  final String description;         // 작업 내용
  final List<String> photoUrls;     // 사진들
  final String writerId;            // 작성자 (농가 or 파트너)
  final DateTime createdAt;
}
```

**생성 시점**: 농가가 견적서 "확정" 시 자동 생성 (`status = notStarted`)
**완료 시점**: 농가 또는 파트너가 "작업 완료" 버튼 클릭 시

---

## 전체 플로우

### Phase 1: 공고 단계 (Job)

```
1. 농가: Job 생성
   Job.postingStatus = open

2. 파트너들: Interest 표시
   Interest.status = pending

3. 농가: "받은 관심 목록" → "채팅하기" 클릭
   ↓
   ChatRoom 생성
   Contract 생성 (status = negotiating)
   Interest.status = accepted
   Interest.chatRoomId = <chatRoomId>
```

**상태**: `Job.postingStatus = open` (여전히 모집중)

---

### Phase 2: 계약 단계 (Contract + Quotation)

```
4. 채팅 진행
   Contract.status = negotiating

5. 파트너: 견적서 작성/제출
   Quotation 생성 (version 1, status = sent)
   Contract.status = quotationSent
   Contract.quotationIds.add(quotation1)

6-1. 농가: "수정 요청" 클릭
     파트너: 견적서 수정/재제출
     ↓
     Quotation1.status = superseded
     Quotation2 생성 (version 2, status = sent)
     Contract.quotationIds.add(quotation2)

6-2. (반복 가능)

7. 파트너: "최종 제출" 버튼 클릭
   Quotation.status = sent → accepted
   Quotation.acceptedAt = now
   Contract.status = providerAccepted

8. 농가: "이 파트너로 확정하기" 버튼 클릭
   ↓
   Quotation.status = accepted → confirmed
   Quotation.confirmedAt = now
   Contract.status = farmerConfirmed
   Contract.agreedAmount = quotation.proposedAmount
   Contract.farmerConfirmedAt = now

   ⚡ 연쇄 효과:
   Job.postingStatus = closed (공고 자동 마감!)
   다른 ChatRoom들 종료 처리
   WorkLog 자동 생성 (status = notStarted)
```

**상태**: `Job.postingStatus = closed`, `Contract.status = farmerConfirmed`

---

### Phase 3: 작업 단계 (WorkLog)

```
9. (작업 시작일 전) WorkLog.status = notStarted

10. 농가 or 파트너: "작업 시작" 버튼 클릭
    WorkLog.status = started
    WorkLog.startedAt = now

11. 작업 진행 중
    WorkLog.status = inProgress
    WorkLogEntry 추가 (사진, 메모 등)

12. (날씨 등으로 중단)
    WorkLog.status = suspended
    WorkLog.suspendedAt = now

13. (작업 재개)
    WorkLog.status = inProgress

14. 농가 or 파트너: "작업 완료" 버튼 클릭
    WorkLog.status = completed
    WorkLog.completedAt = now
    ↓
    리뷰 작성 화면으로 이동
```

**최종 상태**: `WorkLog.status = completed`

---

## UI별 상태 표시

### JobCard / CompactJobCard

**표시 로직**:
```dart
String getJobBadge(Job job, Contract? contract, WorkLog? workLog) {
  // WorkLog가 있으면 작업 상태 우선
  if (workLog != null) {
    switch (workLog.status) {
      case WorkStatus.notStarted: return '계약완료';
      case WorkStatus.started:
      case WorkStatus.inProgress: return '진행중';
      case WorkStatus.suspended: return '중단';
      case WorkStatus.completed: return '완료';
    }
  }

  // Contract가 있으면 계약 상태
  if (contract != null) {
    switch (contract.status) {
      case ContractStatus.negotiating: return '논의중';
      case ContractStatus.quotationSent:
      case ContractStatus.providerAccepted: return '견적검토중';
      case ContractStatus.farmerConfirmed: return '계약완료';
      case ContractStatus.cancelled: return '계약취소';
    }
  }

  // 기본은 공고 상태
  switch (job.postingStatus) {
    case JobPostingStatus.open: return '모집중';
    case JobPostingStatus.closed: return '마감';
    case JobPostingStatus.cancelled: return '취소됨';
    case JobPostingStatus.deleted: return '삭제됨';
  }
}
```

### JobDetailScreen

**역할별 버튼**:

#### 농가 (Requester)
```
Phase 1 (공고):
  [공고 수정] [공고 삭제] [받은 관심 보기]

Phase 2 (계약):
  [채팅 목록] [견적서 확인] [확정하기]

Phase 3 (작업):
  [작업 시작] [작업 일지] [작업 완료]
```

#### 파트너 (Provider)
```
Phase 1:
  [관심 표시] / [관심 취소]

Phase 2:
  [채팅하기] [견적서 작성] [최종 제출]

Phase 3:
  [작업 시작] [작업 일지] [작업 완료]
```

---

## Riverpod 도입 시 Provider 설계

### Provider 구조

```dart
// Job Provider
@riverpod
Future<Job> job(JobRef ref, String jobId) async {
  // Firestore에서 Job 조회
}

@riverpod
Stream<List<Job>> openJobs(OpenJobsRef ref) async* {
  // postingStatus = open인 Job 목록
}

// Contract Provider
@riverpod
Future<Contract?> contractByJob(ContractByJobRef ref, String jobId) async {
  // 특정 Job의 Contract 조회
}

@riverpod
Future<List<Contract>> myContracts(MyContractsRef ref) async {
  // 내가 관련된 Contract 목록
}

// WorkLog Provider
@riverpod
Future<WorkLog?> workLogByContract(WorkLogByContractRef ref, String contractId) async {
  // 특정 Contract의 WorkLog 조회
}

// Quotation Provider
@riverpod
Future<List<Quotation>> quotationsByContract(QuotationsByContractRef ref, String contractId) async {
  // 특정 Contract의 모든 견적서 (버전 관리)
}

// Combined Provider (UI용)
@riverpod
Future<JobDetailData> jobDetailData(JobDetailDataRef ref, String jobId) async {
  final job = await ref.watch(jobProvider(jobId).future);
  final contract = await ref.watch(contractByJobProvider(jobId).future);
  final workLog = contract != null
    ? await ref.watch(workLogByContractProvider(contract.contractId).future)
    : null;

  return JobDetailData(
    job: job,
    contract: contract,
    workLog: workLog,
  );
}
```

### State Notifier (액션)

```dart
// 계약 액션
@riverpod
class ContractActions extends _$ContractActions {
  // 견적서 제출
  Future<void> submitQuotation(String contractId, QuotationData data) async {
    // 1. Quotation 생성
    // 2. Contract.status = quotationSent 업데이트
  }

  // 파트너: 최종 제출
  Future<void> providerAccept(String quotationId) async {
    // 1. Quotation.status = accepted
    // 2. Contract.status = providerAccepted
  }

  // 농가: 확정
  Future<void> farmerConfirm(String contractId, String quotationId) async {
    // 1. Quotation.status = confirmed
    // 2. Contract.status = farmerConfirmed
    // 3. Job.postingStatus = closed
    // 4. WorkLog 생성 (status = notStarted)
    // 5. 다른 ChatRoom 종료
  }
}

// 작업 액션
@riverpod
class WorkLogActions extends _$WorkLogActions {
  // 작업 시작
  Future<void> startWork(String workLogId) async {
    // WorkLog.status = started
    // WorkLog.startedAt = now
  }

  // 작업 완료
  Future<void> completeWork(String workLogId) async {
    // WorkLog.status = completed
    // WorkLog.completedAt = now
  }

  // 작업 일지 추가
  Future<void> addWorkLogEntry(String workLogId, WorkLogEntryData data) async {
    // WorkLogEntry 생성
  }
}
```

---

## Firestore 컬렉션 구조

```
/jobs/{jobId}
  - jobId, requesterId, cropId, ...
  - postingStatus: 'open' | 'closed' | 'cancelled' | 'deleted'

/contracts/{contractId}
  - contractId, jobId, providerId, chatRoomId
  - status: 'negotiating' | 'quotationSent' | 'providerAccepted' | 'farmerConfirmed' | 'cancelled'
  - quotationIds: [quotationId1, quotationId2, ...]
  - agreedAmount: number (nullable)

/quotations/{quotationId}
  - quotationId, chatRoomId, jobId, providerId
  - version: 1, 2, 3...
  - status: 'draft' | 'sent' | 'revised' | 'accepted' | 'confirmed' | 'rejected' | 'superseded'
  - proposedAmount, workPlan, ...

/workLogs/{workLogId}
  - workLogId, contractId, jobId
  - status: 'notStarted' | 'started' | 'inProgress' | 'completed' | 'suspended'
  - startedAt, completedAt (nullable)

  /workLogs/{workLogId}/entries/{entryId}
    - entryId, date, description, photoUrls, writerId
```

---

## 마이그레이션 가이드

### Step 1: 모델 정의 (Freezed)

```dart
// lib/shared/models/contract.freezed.dart
@freezed
class Contract with _$Contract {
  const factory Contract({
    required String contractId,
    required String jobId,
    required String providerId,
    required String chatRoomId,
    required ContractStatus status,
    required List<String> quotationIds,
    String? acceptedQuotationId,
    int? agreedAmount,
    DateTime? providerAcceptedAt,
    DateTime? farmerConfirmedAt,
    required DateTime createdAt,
  }) = _Contract;

  factory Contract.fromJson(Map<String, dynamic> json) => _$ContractFromJson(json);
}
```

### Step 2: Repository 구현

```dart
class ContractRepository {
  final FirebaseFirestore _firestore;

  Future<Contract?> getContractByJob(String jobId) async {
    final snapshot = await _firestore
      .collection('contracts')
      .where('jobId', isEqualTo: jobId)
      .limit(1)
      .get();

    if (snapshot.docs.isEmpty) return null;
    return Contract.fromJson(snapshot.docs.first.data());
  }

  Future<void> updateContractStatus(String contractId, ContractStatus status) async {
    await _firestore
      .collection('contracts')
      .doc(contractId)
      .update({'status': status.name});
  }
}
```

### Step 3: Provider 구현 (Riverpod)

위의 "Provider 설계" 섹션 참고

---

## 임시 구현 (현재 와이어프레임)

### 현재 유지 사항
- `JobStatus` enum 그대로 사용 (임시)
- 더미 데이터는 단순화된 구조 유지
- UI는 와이어프레임 수준으로 단순화

### TODO 주석 위치
```dart
// lib/shared/models/job.dart
// TODO: Riverpod 도입 시 이 enum을 JobPostingStatus로 변경하고
//       Contract, WorkLog 모델 분리 (docs/STATE_MANAGEMENT.md 참고)
enum JobStatus { ... }
```

---

## 체크리스트 (Riverpod 도입 시)

- [ ] Contract 모델 정의 (Freezed)
- [ ] WorkLog 모델 정의 (Freezed)
- [ ] Quotation 모델 확장 (version, status 추가)
- [ ] Job 모델 수정 (postingStatus로 변경)
- [ ] ContractRepository 구현
- [ ] WorkLogRepository 구현
- [ ] Contract Providers 구현
- [ ] WorkLog Providers 구현
- [ ] JobDetailScreen UI 수정
- [ ] ContractDetailScreen 생성
- [ ] WorkLogScreen 생성
- [ ] QuotationFormScreen 수정
- [ ] 견적서 승인 플로우 구현
- [ ] Firestore Security Rules 작성
- [ ] 단위 테스트 작성

---

**Last Updated**: 2025-11-05
