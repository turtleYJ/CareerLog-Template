# CareerLog Fork-Ready 개선 로드맵

> **목표**: 다른 사람이 Fork 후 5분 내 사용 시작 가능하도록 개선

**작성일**: 2025-11-17
**현재 버전**: 1.0 (개인 사용 중심)
**목표 버전**: 2.0 (오픈소스 공개 가능)

---

## 📊 현재 상태 분석

### ✅ 강점 (잘되고 있는 점)

#### 1. 핵심 시스템 완성도 (90/100)
- ✅ 완전 자동화 파이프라인
  - DailyLog → Weekly Summary → Monthly Summary → Interview Questions
- ✅ Claude Code 통합
  - 3가지 환경 지원 (개인/회사개발서버/회사로컬)
  - 트리거 키워드로 자동 기록
- ✅ Obsidian 플러그인 활용
  - Dataview: 동적 쿼리 20+개
  - Templater: 대화형 템플릿
  - Calendar: 빠른 DailyLog 생성
- ✅ Bash 자동화 스크립트
  - 764라인의 검증된 코드
  - 주간/월간 요약 자동 생성
  - 면접 질문 자동 추출

#### 2. 문서화 (85/100)
- ✅ 상세한 README.md (633라인)
- ✅ 각 폴더별 README.md
- ✅ 스크립트 가이드 (scripts/README.md)
- ✅ Claude Code 배포 가이드 (.claude/README.md)
- ✅ 문제 해결 사례 STAR 형식

#### 3. 실제 사용 증거 (80/100)
- ✅ 18개의 DailyLog (2025-10-18 ~ 2025-11-17)
- ✅ 4개의 ProblemSolving 사례
- ✅ 실제 프로젝트 기록 (BookMe-Backend)
- ✅ TechStack 문서화

#### 4. 환경 독립성 (75/100)
- ✅ .env 기반 경로 관리
- ✅ 3가지 환경별 설정 분리
- ✅ 자동 경로 감지

---

### ❌ 약점 (개선이 필요한 점)

#### 1. Fork 후 즉시 사용 가능성 (40/100) - 🔴 치명적
**문제점**:
- ❌ 개인화된 경로 하드코딩 (`/Users/tutleJ/`, `/home/y1/`)
- ❌ 수동 설정 단계 10개 이상
- ❌ 환경별 설정 파일 3개 (선택 혼란)
- ❌ 설정 검증 자동화 없음

**영향**:
- Fork한 사람이 30분 이상 설정에 시간 소비
- 경로 수정 누락 시 스크립트 실행 실패
- Claude Code 설정 배포 혼란

#### 2. 샘플 데이터 부족 (30/100) - 🔴 치명적
**문제점**:
- ❌ DailyLog 예제가 실제 개인 작업만 있음
- ❌ Projects 폴더에 1개 프로젝트만 존재
- ❌ Interview 폴더 거의 비어있음
- ❌ Summaries 폴더가 .gitignore됨 (결과물 확인 불가)

**영향**:
- Fork한 사람이 기대 결과를 모름
- 자동화 스크립트 실행 결과 예측 불가
- 템플릿 활용 예시 부족

#### 3. 사용자 가이드 진입 장벽 (50/100) - 🟠 중요
**문제점**:
- ❌ README.md 너무 길고 복잡 (633라인)
- ❌ Quick Start가 6단계이며 각 단계가 복잡
- ❌ 필수/선택 설정 구분 불명확
- ❌ 비디오/GIF 가이드 없음

#### 4. 테스트/검증 자동화 (20/100) - 🟠 중요
**문제점**:
- ❌ 스크립트 테스트 suite 없음
- ❌ 설치 검증 스크립트 없음
- ❌ CI/CD 설정 없음
- ❌ 예제 데이터 생성 스크립트 없음

#### 5. 다국어 지원 (0/100) - 🟡 선택
**문제점**:
- ❌ 한국어만 지원
- ❌ 영어 README 없음
- ❌ 국제 사용자 배제

#### 6. 기여 가이드 (10/100) - 🟡 선택
**문제점**:
- ❌ CONTRIBUTING.md 없음
- ❌ 이슈/PR 템플릿 없음
- ❌ 라이선스 명시 불명확

---

## 🎯 개선사항 목록

### 🔴 P0 - 치명적 (Fork 후 사용 불가능, 필수)

| ID | 개선사항 | 예상 시간 | 파일 |
|----|---------|----------|------|
| P0-1 | **설치 자동화 스크립트** | 2시간 | `setup.sh` |
| P0-2 | **샘플 데이터 생성 스크립트** | 2시간 | `scripts/generate-sample-data.sh` |
| P0-3 | **.gitignore 수정** (예제 포함) | 10분 | `.gitignore` |
| P0-4 | **예제 폴더 구조 생성** | 1시간 | `.examples/` 디렉토리 |
| P0-5 | **QUICKSTART.md 작성** | 30분 | `QUICKSTART.md` |
| P0-6 | **README.md 간소화** | 1시간 | `README.md` 재구성 |

**P0 총 예상 시간**: 6-7시간

---

### 🟠 P1 - 중요 (사용성 크게 향상)

| ID | 개선사항 | 예상 시간 | 파일 |
|----|---------|----------|------|
| P1-1 | **설치 검증 스크립트** | 1.5시간 | `scripts/validate-setup.sh` |
| P1-2 | **Claude 설정 템플릿화** | 2시간 | `.claude/CLAUDE-template.md` |
| P1-3 | **스크립트 오류 처리 강화** | 2시간 | `scripts/*.sh` 업데이트 |
| P1-4 | **문서 구조 개선** | 1.5시간 | `docs/` 재정리 |

**P1 총 예상 시간**: 7시간

---

### 🟡 P2 - 선택 (더 나은 경험, 국제화)

| ID | 개선사항 | 예상 시간 | 파일 |
|----|---------|----------|------|
| P2-1 | **영어 README** | 3시간 | `README.en.md` |
| P2-2 | **GIF 데모 제작** | 4시간 | `docs/demos/*.gif` |
| P2-3 | **CONTRIBUTING.md** | 1시간 | `CONTRIBUTING.md` |
| P2-4 | **GitHub Actions CI** | 2시간 | `.github/workflows/test.yml` |
| P2-5 | **LICENSE 파일** | 10분 | `LICENSE` |

**P2 총 예상 시간**: 10시간

---

## 🚀 Phase별 로드맵

### **Phase 1: 필수 개선 (1-2일, 6-7시간)**
**목표**: Fork 후 5분 내 사용 시작 가능

#### 작업 목록
- [ ] P0-1: setup.sh 작성
- [ ] P0-2: generate-sample-data.sh 작성
- [ ] P0-3: .gitignore 수정
- [ ] P0-4: 예제 폴더 및 파일 생성
- [ ] P0-5: QUICKSTART.md 작성
- [ ] P0-6: README.md 간소화

#### 완성도 목표
- Fork 즉시 사용: 40/100 → **90/100**
- 샘플/예제: 30/100 → **85/100**
- 문서 접근성: 50/100 → **85/100**

---

### **Phase 2: 품질 개선 (3-4일, 7시간)**
**목표**: 설정 오류 제로, 명확한 가이드

#### 작업 목록
- [ ] P1-1: validate-setup.sh 작성
- [ ] P1-2: Claude 설정 템플릿화
- [ ] P1-3: 스크립트 오류 처리 강화
- [ ] P1-4: 문서 구조 개선

#### 완성도 목표
- 자동화/검증: 20/100 → **90/100**
- 전체 평균: 64/100 → **81/100**

---

### **Phase 3: 글로벌화 (선택, 1주, 10시간)**
**목표**: 영어권 사용자 유입

#### 작업 목록
- [ ] P2-1: README.en.md 작성
- [ ] P2-2: GIF 데모 제작
- [ ] P2-3: CONTRIBUTING.md 작성
- [ ] P2-4: GitHub Actions CI 설정
- [ ] P2-5: LICENSE 파일 추가

#### 완성도 목표
- 국제화: 0/100 → **80/100**
- 전체 평균: 81/100 → **90/100**

---

## 📋 Phase 1 상세 작업 체크리스트

### 1. setup.sh 작성 (2시간)

**파일**: `/Users/tutleJ/Desktop/Repository/CareerLog/setup.sh`

**기능**:
```bash
#!/bin/bash
# 1. 환경 감지
- OS 확인 (macOS/Linux)
- 홈 디렉토리 자동 감지
- 현재 경로 확인 (VAULT_DIR)

# 2. .env 자동 생성
- scripts/.env 파일 생성
- VAULT_DIR 자동 설정

# 3. 스크립트 권한 부여
- chmod +x scripts/*.sh
- chmod +x setup.sh

# 4. Claude Code 설정 (선택)
- 배포 필요 여부 확인 프롬프트
- 환경 선택 (개인/회사/기타)
- 자동 배포

# 5. 샘플 데이터 생성 제안
- generate-sample-data.sh 실행 제안

# 6. 검증
- .env 파일 확인
- 스크립트 실행 권한 확인
- 성공 메시지 출력
```

**체크리스트**:
- [ ] OS 자동 감지 로직
- [ ] VAULT_DIR 자동 설정
- [ ] .env 파일 생성
- [ ] 스크립트 권한 부여
- [ ] Claude 설정 배포 프롬프트
- [ ] 검증 및 성공 메시지
- [ ] 오류 처리 (경로 없음, 권한 없음 등)

---

### 2. .gitignore 수정 (10분)

**파일**: `/Users/tutleJ/Desktop/Repository/CareerLog/.gitignore`

**변경 내용**:
```bash
# 현재 (문제)
Summaries/
Interview/자동생성-면접질문.md

# 변경 후 (해결)
# 개인 데이터만 제외, 예제는 포함
Summaries/*
!Summaries/README.md
!Summaries/.examples/

Interview/자동생성-면접질문.md
!Interview/.examples/
```

**체크리스트**:
- [ ] Summaries 예제 폴더 포함 설정
- [ ] DailyLog 예제 폴더 포함 설정
- [ ] Projects 예제 폴더 포함 설정
- [ ] ProblemSolving 예제 폴더 포함 설정

---

### 3. 예제 폴더 구조 생성 (10분)

**디렉토리**:
```
DailyLog/.examples/
Projects/.examples/
ProblemSolving/.examples/
Summaries/.examples/
  ├── Weekly/
  └── Monthly/
Interview/.examples/
TechStack/.examples/
```

**각 폴더에 README.md 추가**:
```markdown
# Examples

이 폴더는 샘플 데이터입니다.
실제 사용 시 참고하세요.

자동 생성:
./scripts/generate-sample-data.sh
```

**체크리스트**:
- [ ] DailyLog/.examples/ 생성
- [ ] Projects/.examples/ 생성
- [ ] ProblemSolving/.examples/ 생성
- [ ] Summaries/.examples/Weekly/ 생성
- [ ] Summaries/.examples/Monthly/ 생성
- [ ] Interview/.examples/ 생성
- [ ] 각 폴더에 README.md 추가

---

### 4. generate-sample-data.sh 작성 (2시간)

**파일**: `/Users/tutleJ/Desktop/Repository/CareerLog/scripts/generate-sample-data.sh`

**생성할 샘플 데이터**:

#### DailyLog 예제 (5개)
```
DailyLog/.examples/
├── 2025-10-20-SAMPLE.md  # Java/Spring Boot 프로젝트
├── 2025-10-21-SAMPLE.md  # PHP/Laravel 프로젝트
├── 2025-10-22-SAMPLE.md  # Python/FastAPI 프로젝트
├── 2025-10-23-SAMPLE.md  # 문제 해결 (성능 개선)
└── 2025-10-24-SAMPLE.md  # 리팩토링
```

#### Projects 예제 (3개)
```
Projects/.examples/
├── E-Commerce-Backend-SAMPLE.md      # Java/Spring Boot
├── Content-Management-API-SAMPLE.md  # PHP/Laravel
└── Data-Pipeline-Service-SAMPLE.md   # Python/FastAPI
```

#### ProblemSolving 예제 (3개)
```
ProblemSolving/.examples/
├── Database-Query-Optimization-SAMPLE.md      # 성능 개선
├── API-Rate-Limiting-Implementation-SAMPLE.md # 아키텍처
└── Memory-Leak-Detection-Fix-SAMPLE.md        # 버그 수정
```

#### Summaries 예제 (2개)
```
Summaries/.examples/Weekly/
└── 2025-W42-SAMPLE.md

Summaries/.examples/Monthly/
└── 2025-10-SAMPLE.md
```

**체크리스트**:
- [ ] DailyLog 샘플 5개 생성 로직
- [ ] Projects 샘플 3개 생성 로직
- [ ] ProblemSolving 샘플 3개 생성 로직
- [ ] Summaries 샘플 2개 생성 로직
- [ ] 다양한 기술 스택 포함 (Java, PHP, Python, PostgreSQL, Redis 등)
- [ ] 실제 사용 가능한 품질
- [ ] 태그 포함 (#java, #postgresql, #performance 등)

---

### 5. 샘플 파일 작성 (1시간)

**DailyLog 샘플 예시** (`2025-10-20-SAMPLE.md`):
```markdown
---
created: 2025-10-20
tags: [daily-log, #e-commerce-backend, #java, #spring-boot, #postgresql]
---
# 2025-10-20 (샘플)

## 프로젝트: E-Commerce Backend

### 오늘 한 일
- 상품 검색 API 성능 개선
  - PostgreSQL 인덱스 추가 (category_id, created_at)
  - 쿼리 최적화: N+1 문제 해결
  - Redis 캐싱 적용 (상품 목록)
- TDD 테스트 15개 작성 및 통과
- API 문서 업데이트 (Swagger)

### 사용 기술
- Java 17
- Spring Boot 3.1
- PostgreSQL 14
- Redis 7
- JUnit 5

### 성과/배운 점
- 🚀 **API 응답 속도 83% 개선** (300ms → 50ms)
- 🎯 **검색 정확도 100% 유지**
- 💡 Redis 캐싱 전략: TTL 5분 설정
- 💡 JPA @EntityGraph로 N+1 해결

### 다음 할 일
- 상품 추천 알고리즘 구현
- 재고 관리 시스템 설계

#daily-log #e-commerce-backend #java #spring-boot #postgresql #redis #performance
```

**Projects 샘플 예시** (`E-Commerce-Backend-SAMPLE.md`):
```markdown
# E-Commerce Backend (샘플)

## 개요
- **기간**: 2025-09 ~ 현재
- **역할**: 백엔드 개발, API 설계
- **기술스택**: Java 17, Spring Boot 3.1, PostgreSQL 14, Redis 7, Docker
- **목적**: 중소 쇼핑몰을 위한 확장 가능한 백엔드 시스템

## 주요 성과

### 2025-10-20: API 성능 83% 개선
- **내용**: 상품 검색 API 최적화
- **기술**: PostgreSQL 인덱스, Redis 캐싱, JPA @EntityGraph
- **결과**:
  - 응답 속도 300ms → 50ms (83% 개선)
  - 검색 정확도 100% 유지
  - TDD 테스트 15개 작성

### 2025-10-15: 결제 시스템 구축
- **내용**: PG사 연동 (토스페이먼츠)
- **기술**: Spring Boot, 트랜잭션 관리, 이벤트 기반 아키텍처
- **결과**:
  - 결제 성공률 99.5%
  - 평균 처리 시간 1.2초
  - 동시 100건 처리 가능

## 기술적 도전과 해결

### N+1 쿼리 문제 해결
- **상황**: 상품 목록 조회 시 N+1 쿼리 발생 (300ms 소요)
- **해결**: JPA @EntityGraph + Redis 캐싱 적용
- **결과**: 50ms로 83% 개선

### 동시성 처리 (재고 관리)
- **상황**: 동시 주문 시 재고 부족 발생
- **해결**: Redis 분산 락 + 낙관적 락 조합
- **결과**: 동시 처리 성공률 100%

## 아키텍처
- **DDD (Domain-Driven Design)** 적용
- **Clean Architecture** 구조
- **TDD** 개발 (테스트 커버리지 85%)

## 배운 점
- Spring Boot 3.1의 새로운 기능 활용
- Redis 캐싱 전략 수립 경험
- 대용량 트래픽 대비 최적화 기법

#project #java #spring-boot #postgresql #redis #e-commerce #ddd #tdd
```

**ProblemSolving 샘플 예시** (`Database-Query-Optimization-SAMPLE.md`):
```markdown
# 데이터베이스 쿼리 최적화 (샘플)

## Situation (상황)
- **프로젝트**: E-Commerce Backend
- **문제**: 상품 검색 API 응답이 느림 (평균 300ms)
- **영향**:
  - 사용자 경험 저하
  - 검색 페이지 이탈률 증가
  - 서버 부하 증가

## Task (과제)
- 상품 검색 API 응답 속도를 100ms 이내로 개선
- 검색 정확도는 100% 유지
- 기존 API 호환성 유지 (Breaking Change 없음)

## Action (행동)

### 1. 문제 분석
- **도구**: Spring Boot Actuator, pgAdmin Query Analyzer
- **발견**:
  - N+1 쿼리 문제 (상품 1개당 2번 쿼리)
  - 인덱스 미사용 (category_id, created_at)
  - 불필요한 JOIN 3개

### 2. 해결 방법
#### 2-1. JPA @EntityGraph 적용
```java
@EntityGraph(attributePaths = {"category", "images"})
@Query("SELECT p FROM Product p WHERE p.category.id = :categoryId")
List<Product> findByCategoryIdWithDetails(@Param("categoryId") Long categoryId);
```

#### 2-2. PostgreSQL 인덱스 추가
```sql
CREATE INDEX idx_product_category_created
ON products(category_id, created_at DESC);
```

#### 2-3. Redis 캐싱 적용
```java
@Cacheable(value = "products", key = "#categoryId")
public List<ProductDto> getProductsByCategory(Long categoryId) {
    // ...
}
```

### 3. TDD 테스트 작성
- 15개 테스트 케이스 작성
- 성능 테스트 포함 (응답 시간 < 100ms 검증)
- 캐싱 동작 검증

## Result (결과)

### 성과 지표
- ✅ **응답 속도 83% 개선** (300ms → 50ms)
- ✅ **검색 정확도 100% 유지**
- ✅ **서버 CPU 사용률 40% 감소**
- ✅ **데이터베이스 쿼리 수 70% 감소** (10개 → 3개)

### 부가 효과
- 사용자 만족도 상승 (검색 페이지 이탈률 25% → 8%)
- 서버 비용 절감 (스케일 아웃 불필요)
- 캐싱 전략 수립으로 다른 API에도 적용 가능

### 배운 점
- JPA N+1 문제 해결 패턴 (@EntityGraph, Fetch Join)
- Redis 캐싱 TTL 설정 전략 (데이터 특성별 차별화)
- 성능 최적화 시 측정 기반 접근의 중요성

## 기술 스택
- Java 17, Spring Boot 3.1
- PostgreSQL 14 (인덱스 최적화)
- Redis 7 (캐싱)
- JUnit 5 (TDD)

## 관련 링크
- [[Projects/.examples/E-Commerce-Backend-SAMPLE|E-Commerce Backend 프로젝트]]
- [[DailyLog/.examples/2025-10-20-SAMPLE|2025-10-20 작업 로그]]

#problem-solving #performance #postgresql #redis #java #spring-boot #caching
```

**체크리스트**:
- [ ] DailyLog 샘플 5개 작성 (다양한 기술/프로젝트)
- [ ] Projects 샘플 3개 작성 (Java, PHP, Python)
- [ ] ProblemSolving 샘플 3개 작성 (STAR 형식)
- [ ] Summaries 샘플 2개 작성 (Weekly, Monthly)
- [ ] 태그 일관성 확인
- [ ] 링크 연결 확인

---

### 6. QUICKSTART.md 작성 (30분)

**파일**: `/Users/tutleJ/Desktop/Repository/CareerLog/QUICKSTART.md`

**목표**: 3분 내 사용 시작 가능

**구조**:
```markdown
# 🚀 3분 빠른 시작

## Step 1: 클론 및 설치 (1분)
git clone <url>
cd CareerLog
./setup.sh

## Step 2: 샘플 데이터 확인 (1분)
./scripts/generate-sample-data.sh
Obsidian에서 vault 열기

## Step 3: 첫 작업 기록 (1분)
DailyLog/YYYY-MM-DD.md 생성
Alt+E → daily-log 템플릿 선택

## 다음 단계
- 주간 정리: ./scripts/generate-weekly-summary.sh
- 월간 정리: ./scripts/generate-monthly-summary.sh
- 면접 준비: ./scripts/extract-interview-questions.sh
```

**체크리스트**:
- [ ] 3단계 이내로 간소화
- [ ] 각 단계별 예상 시간 명시
- [ ] 명확한 명령어 제시
- [ ] 다음 단계 안내

---

### 7. README.md 간소화 (1시간)

**파일**: `/Users/tutleJ/Desktop/Repository/CareerLog/README.md`

**목표**: 633라인 → 200라인

**새 구조**:
```markdown
# CareerLog - 자동화된 커리어 관리 시스템

## 개요 (50라인)
- 핵심 기능 3-5개
- 아키텍처 다이어그램
- 데모 GIF (선택)

## 빠른 시작 (30라인)
- 3분 설치 가이드
- QUICKSTART.md 링크

## 주요 기능 (50라인)
- DailyLog → 요약 → 면접 파이프라인
- Claude Code 통합
- Obsidian 플러그인

## 폴더 구조 (30라인)
- 간단한 트리 구조
- 각 폴더 한 줄 설명

## 문서 (20라인)
- QUICKSTART.md
- docs/SETUP.md
- docs/IMPROVEMENT_ROADMAP.md (이 문서)

## 기여 (20라인)
- CONTRIBUTING.md 링크
- 이슈/PR 가이드
```

**상세 내용 이동**:
- 환경별 설정 → `docs/SETUP.md`
- 스크립트 상세 → `scripts/README.md`
- Claude 설정 → `.claude/README.md`

**체크리스트**:
- [ ] 개요 간소화
- [ ] 빠른 시작 3단계
- [ ] 상세 내용 docs/로 이동
- [ ] 링크 확인
- [ ] 총 200라인 이내

---

## 📈 예상 효과

### Before (현재)
```
Fork → README 읽기 (15분) → 환경 설정 (30분) → 경로 수정 (10분)
→ Claude 배포 혼란 (10분) → 스크립트 테스트 실패 (5분)
→ 문제 해결 (20분) → 총 1시간 30분
```

### After (Phase 1 완료)
```
Fork → ./setup.sh (1분) → Obsidian 열기 (10초)
→ 샘플 데이터 확인 (1분) → 첫 DailyLog 작성 (2분)
→ 총 5분
```

**시간 절감**: 1시간 30분 → 5분 = **95% 감소**

---

## 🔍 검증 방법

### Phase 1 완료 후 테스트

#### 1. 신규 환경에서 Fork 테스트
```bash
# 1. 새 디렉토리 생성
mkdir /tmp/test-careerlog
cd /tmp/test-careerlog

# 2. Clone
git clone <url> .

# 3. 설치
./setup.sh

# 4. 검증
- .env 파일 존재 확인
- 스크립트 실행 권한 확인
- 샘플 데이터 생성 확인
- 주간 요약 생성 테스트
```

#### 2. 5분 설정 테스트
- [ ] setup.sh 실행 시간 < 1분
- [ ] 샘플 데이터 생성 < 2분
- [ ] Obsidian 열기 + 확인 < 2분
- [ ] 총 소요 시간 < 5분

#### 3. 오류 처리 테스트
- [ ] .env 없을 때 자동 생성
- [ ] 권한 없을 때 안내 메시지
- [ ] 경로 없을 때 오류 메시지

---

## 📝 작업 진행 기록

### Phase 1 진행 상황

- [x] docs/IMPROVEMENT_ROADMAP.md 작성 (이 문서)
- [ ] .gitignore 수정
- [ ] 예제 폴더 구조 생성
- [ ] setup.sh 작성
- [ ] generate-sample-data.sh 작성
- [ ] 샘플 데이터 파일 작성
- [ ] QUICKSTART.md 작성
- [ ] README.md 간소화

---

## 🎯 다음 단계 (Phase 2 Preview)

Phase 1 완료 후 진행할 작업:

### 1. validate-setup.sh 작성
```bash
#!/bin/bash
# 설치 검증 자동화
✅ .env 파일 존재
✅ VAULT_DIR 경로 유효
✅ 스크립트 실행 권한
✅ Obsidian 플러그인 (선택)
⚠️  문제 발견 시 해결 방법 제시
```

### 2. Claude 설정 템플릿화
- 현재: 3개 파일 (personal, company, office-local)
- 변경: 1개 템플릿 + 자동 치환
- `{{VAULT_PATH}}` 플레이스홀더 사용

### 3. 스크립트 오류 처리 강화
- 모든 스크립트에 `set -euo pipefail` 추가
- 의미 있는 오류 메시지
- 복구 방법 안내

---

**Last Updated**: 2025-11-17
**작성자**: tutleJ
**버전**: 1.0
