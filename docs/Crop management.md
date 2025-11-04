# 작물 관리 시스템 (Crop Management System)

단감 백오피스의 작물 관리 시스템입니다. 충청남도와 전라북도의 주요 생산 작물 20개를 관리하며, 각 작물별로 적절한 농작업을 제안합니다.

## 📊 선정된 20개 주요 작물

### 식량작물 (5개)
- 벼 (논)
- 콩 (밭)
- 고구마 (밭)
- 감자 (밭)
- 옥수수 (밭)

### 채소류 (10개)
- 배추 (밭)
- 무 (밭)
- 고추 (밭)
- 양파 (밭)
- 마늘 (밭)
- 대파 (밭)
- 수박 (밭)
- 딸기 (밭)
- 토마토 (밭)
- 오이 (밭)

### 과실류 (5개)
- 사과 (과수)
- 배 (과수)
- 포도 (과수)
- 복숭아 (과수)
- 감 (과수)

## 🔧 작업 분류

### 논농사 (5개 작업)
1. **경운/정지** - 논을 갈고 평평하게 하는 작업
2. **이앙/파종** - 모내기 또는 직파
3. **방제** - 병해충 방제 작업
4. **수확** - 벼 수확 작업
5. **운송** - 수확물 운송

### 밭농사 (7개 작업)
1. **경운** - 밭을 갈아엎는 작업
2. **파종** - 씨앗 뿌리기 또는 모종 심기
3. **관수** - 물주기
4. **방제** - 병해충 방제 작업
5. **수확** - 작물 수확
6. **탈곡** - 콩 등의 경우 필요 (선택적)
7. **운송** - 수확물 운송

### 과수원 (5개 작업)
1. **전정** - 가지치기 작업
2. **적화/적과** - 꽃/열매 솎아내기
3. **방제** - 병해충 방제 작업
4. **수확** - 과실 수확
5. **운송** - 수확물 운송

## 📁 파일 구조

```
src/
├── types/
│   └── crop.ts              # TypeScript 타입 정의
├── hooks/
│   └── useCrops.ts           # TanStack Query 훅
├── utils/
│   └── cropUpload.ts         # Firebase 업로드 유틸리티
└── data/
    └── crops-initial.json    # 초기 작물 데이터
```

## 🚀 사용 방법

### 1. 초기 데이터 업로드

```typescript
import { uploadInitialCrops } from '@/utils/cropUpload';

// Firebase에 초기 작물 데이터 업로드
await uploadInitialCrops();
```

### 2. 작물 데이터 조회

```typescript
import { useCrops, useCrop, useCropStats } from '@/hooks/useCrops';

// 모든 작물 가져오기
const { data: crops } = useCrops();

// 필터링된 작물 가져오기
const { data: filteredCrops } = useCrops({
  category: '채소류',
  fieldType: '밭',
  isActive: true,
  searchTerm: '고추'
});

// 단일 작물 가져오기
const { data: crop } = useCrop('pepper');

// 작물 통계
const { data: stats } = useCropStats();
```

### 3. 작물 데이터 수정

```typescript
import { useSaveCrop, useDeleteCrop } from '@/hooks/useCrops';

const saveMutation = useSaveCrop();
const deleteMutation = useDeleteCrop();

// 작물 저장
await saveMutation.mutateAsync({
  id: 'new_crop',
  name: '새로운 작물',
  category: '채소류',
  fieldTypes: ['밭'],
  tasks: [
    { code: 'T011', name: '경운', order: 1 },
    { code: 'T012', name: '파종', order: 2 },
    // ...
  ],
  isActive: true
});

// 작물 삭제 (soft delete)
await deleteMutation.mutateAsync('crop_id');
```

## 📝 데이터 구조

### Crop Interface

```typescript
interface Crop {
  id: string;                    // 문서 ID
  name: string;                  // 작물명
  category: string;              // 분류
  fieldTypes: FieldType[];       // 경작지 유형
  tasks: CropTask[];             // 농작업 배열
  isActive: boolean;             // 활성 상태
  createdAt: Timestamp;          // 생성 시간
  updatedAt: Timestamp;          // 수정 시간
}
```

### CropTask Interface

```typescript
interface CropTask {
  code: string;                  // 작업 코드
  name: string;                  // 작업명
  order: number;                 // 순서
  description?: string;          // 설명
}
```

## 🎯 주요 기능

1. **작물 선택 시 자동 제안**
   - 농가가 작물을 선택하면 해당 작물의 작업 목록을 자동으로 제안
   - 경작지 유형(논/밭/과수)도 자동으로 결정

2. **필터링 및 검색**
   - 작물 분류별 필터링
   - 경작지 유형별 필터링
   - 작물명 검색

3. **통계 정보**
   - 전체/활성 작물 수
   - 분류별 작물 개수
   - 경작지 유형별 작물 개수

## 🔐 Firebase 보안 규칙

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // 작물 컬렉션
    match /crops/{cropId} {
      // 모든 사용자 읽기 가능
      allow read: if true;
      
      // 관리자만 쓰기 가능
      allow write: if request.auth != null 
        && request.auth.token.email in [
          'hyunyoung@viasoft.ai'
        ];
    }
  }
}
```

## 📌 참고 사항

1. **데이터 단순화**
   - 정부 표준 코드는 참고용으로만 사용
   - 실제 서비스는 단순화된 20개 작물과 3가지 작업 분류로 운영

2. **확장 가능성**
   - 추가 작물 등록 가능
   - 작업 커스터마이징 가능
   - 지역별 특화 작물 추가 가능

3. **작업 코드 규칙**
   - 논농사: T001-T005
   - 밭농사: T011-T017
   - 과수원: T021-T025

## 📚 관련 문서

- [프로젝트 개요](../../CLAUDE.md)
- [Firebase 설정](../lib/firebase.ts)
- [TanStack Query 설정](../lib/queryClient.ts)
