#!/bin/bash

###############################################################################
# 샘플 데이터 생성 스크립트
###############################################################################
# 용도: CareerLog 사용법 이해를 위한 샘플 데이터 자동 생성
# 실행: ./scripts/generate-sample-data.sh
###############################################################################

set -euo pipefail  # Strict mode: 오류 시 즉시 종료, 미정의 변수 금지, 파이프 오류 전파

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 스크립트 디렉토리
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# config.sh 로드
if [ -f "$SCRIPT_DIR/config.sh" ]; then
    source "$SCRIPT_DIR/config.sh"
else
    # config.sh 없으면 자동 감지
    VAULT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
fi

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  샘플 데이터 생성${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${YELLOW}Vault 경로:${NC} $VAULT_DIR"
echo ""

###############################################################################
# 1. DailyLog 샘플 생성
###############################################################################
echo -e "${YELLOW}[1/4] DailyLog 샘플 생성 중...${NC}"

DAILY_EXAMPLES_DIR="$VAULT_DIR/DailyLog/.examples"

# 2025-10-20-SAMPLE.md (Java/Spring Boot)
cat > "$DAILY_EXAMPLES_DIR/2025-10-20-SAMPLE.md" <<'EOF'
---
created: 2025-10-20
tags: [daily-log, e-commerce-backend, java, spring-boot, postgresql, redis]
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
EOF

# 2025-10-21-SAMPLE.md (PHP/Laravel)
cat > "$DAILY_EXAMPLES_DIR/2025-10-21-SAMPLE.md" <<'EOF'
---
created: 2025-10-21
tags: [daily-log, cms-api, php, laravel, mysql]
---
# 2025-10-21 (샘플)

## 프로젝트: Content Management API

### 오늘 한 일
- 컨텐츠 버전 관리 기능 구현
  - 히스토리 테이블 설계
  - diff 알고리즘 적용
  - 롤백 기능 구현
- API Rate Limiting 추가
- 관리자 대시보드 API 개발

### 사용 기술
- PHP 8.1
- Laravel 10
- MySQL 8.0
- Laravel Queue (Redis)

### 성과/배운 점
- 📝 **버전 관리로 데이터 손실 0건 달성**
- 🛡️ **Rate Limiting으로 서버 부하 40% 감소**
- 💡 Laravel Eloquent ORM의 효율적 활용
- 💡 Queue를 이용한 비동기 처리 경험

### 다음 할 일
- 검색 기능 고도화 (Elasticsearch 연동 검토)
- 이미지 최적화 자동화

#daily-log #cms-api #php #laravel #mysql #redis
EOF

# 2025-10-22-SAMPLE.md (Python/FastAPI)
cat > "$DAILY_EXAMPLES_DIR/2025-10-22-SAMPLE.md" <<'EOF'
---
created: 2025-10-22
tags: [daily-log, data-pipeline, python, fastapi, postgresql]
---
# 2025-10-22 (샘플)

## 프로젝트: Data Pipeline Service

### 오늘 한 일
- ETL 파이프라인 성능 최적화
  - 멀티프로세싱 적용 (4 workers)
  - 배치 처리 크기 조정 (1000 → 5000건)
  - 메모리 효율화 (generator 패턴)
- 데이터 검증 로직 강화
- 모니터링 대시보드 구축 (Grafana)

### 사용 기술
- Python 3.11
- FastAPI
- PostgreSQL 14
- Pandas
- Celery

### 성과/배운 점
- ⚡ **ETL 처리 속도 5배 향상** (1시간 → 12분)
- 📊 **메모리 사용량 60% 감소** (8GB → 3.2GB)
- 💡 Python 멀티프로세싱 주의사항 학습
- 💡 대용량 데이터 처리 최적화 패턴

### 다음 할 일
- 에러 복구 메커니즘 구현
- 스케줄링 자동화 (Airflow 검토)

#daily-log #data-pipeline #python #fastapi #postgresql #etl
EOF

# 2025-10-23-SAMPLE.md (문제 해결)
cat > "$DAILY_EXAMPLES_DIR/2025-10-23-SAMPLE.md" <<'EOF'
---
created: 2025-10-23
tags: [daily-log, e-commerce-backend, java, postgresql, problem-solving]
---
# 2025-10-23 (샘플)

## 프로젝트: E-Commerce Backend

### 오늘 한 일
- 데이터베이스 쿼리 최적화 (문제 해결 사례 작성)
  - EXPLAIN ANALYZE로 병목 분석
  - 복합 인덱스 설계 및 적용
  - 쿼리 리팩토링 (서브쿼리 → JOIN)
- ProblemSolving 문서 작성 (Database-Query-Optimization-SAMPLE.md)
- 성능 테스트 및 검증

### 사용 기술
- PostgreSQL 14 (인덱스 최적화)
- Java 17, Spring Boot 3.1
- JMeter (성능 테스트)

### 성과/배운 점
- 🎯 **쿼리 실행 시간 92% 개선** (2.5초 → 0.2초)
- 📊 **데이터베이스 CPU 사용률 50% 감소**
- 💡 EXPLAIN ANALYZE 활용법 숙달
- 💡 인덱스 설계 원칙 (선택도, 카디널리티)

### 다음 할 일
- 다른 슬로우 쿼리 최적화
- 인덱스 모니터링 자동화

#daily-log #e-commerce-backend #postgresql #performance #problem-solving
EOF

# 2025-10-24-SAMPLE.md (리팩토링)
cat > "$DAILY_EXAMPLES_DIR/2025-10-24-SAMPLE.md" <<'EOF'
---
created: 2025-10-24
tags: [daily-log, cms-api, php, laravel, refactoring]
---
# 2025-10-24 (샘플)

## 프로젝트: Content Management API

### 오늘 한 일
- 레거시 코드 리팩토링
  - Service Layer 도입 (Fat Controller 해결)
  - Repository Pattern 적용
  - 중복 코드 850+ 라인 제거
- 유닛 테스트 추가 (커버리지 45% → 78%)
- 코드 리뷰 반영

### 사용 기술
- PHP 8.1, Laravel 10
- PHPUnit
- Design Patterns (Repository, Service)

### 성과/배운 점
- 🗑️ **850+ 라인 중복 코드 제거**
- ✅ **테스트 커버리지 73% 향상** (45% → 78%)
- 💡 Repository Pattern의 장점 체감
- 💡 리팩토링 시 테스트의 중요성

### 다음 할 일
- 나머지 Controller 리팩토링
- E2E 테스트 추가

#daily-log #cms-api #php #laravel #refactoring #clean-code
EOF

echo -e "${GREEN}✓${NC} DailyLog 샘플 5개 생성 완료"
echo ""

###############################################################################
# 2. Projects 샘플 생성
###############################################################################
echo -e "${YELLOW}[2/4] Projects 샘플 생성 중...${NC}"

PROJECTS_EXAMPLES_DIR="$VAULT_DIR/Projects/.examples"

# E-Commerce-Backend-SAMPLE.md
cat > "$PROJECTS_EXAMPLES_DIR/E-Commerce-Backend-SAMPLE.md" <<'EOF'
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

### 2025-09-28: 재고 관리 동시성 처리
- **내용**: 동시 주문 시 재고 부족 문제 해결
- **기술**: Redis 분산 락 + 낙관적 락 조합
- **결과**:
  - 동시 처리 성공률 100%
  - 재고 오차 0건
  - 주문 처리 속도 1.5초 이내

## 기술적 도전과 해결

### N+1 쿼리 문제 해결
- **상황**: 상품 목록 조회 시 N+1 쿼리 발생 (300ms 소요)
- **해결**: JPA @EntityGraph + Redis 캐싱 적용
- **결과**: 50ms로 83% 개선

### 동시성 처리 (재고 관리)
- **상황**: 동시 주문 시 재고 부족 발생
- **해결**: Redis 분산 락 + 낙관적 락 조합
- **결과**: 동시 처리 성공률 100%

### 대용량 주문 처리
- **상황**: 특가 이벤트 시 서버 부하 급증
- **해결**: 비동기 처리 + 메시지 큐 (RabbitMQ) 도입
- **결과**: 분당 10,000건 주문 처리 가능

## 아키텍처
- **DDD (Domain-Driven Design)** 적용
- **Clean Architecture** 구조
- **TDD** 개발 (테스트 커버리지 85%)
- **MSA** 고려한 모듈 설계

## 배운 점
- Spring Boot 3.1의 새로운 기능 활용
- Redis 캐싱 전략 수립 경험
- 대용량 트래픽 대비 최적화 기법
- DDD 실전 적용 경험

## 관련 문서
- [[DailyLog/.examples/2025-10-20-SAMPLE|2025-10-20 작업 로그]]
- [[ProblemSolving/.examples/Database-Query-Optimization-SAMPLE|데이터베이스 쿼리 최적화]]

#project #java #spring-boot #postgresql #redis #e-commerce #ddd #tdd
EOF

# Content-Management-API-SAMPLE.md
cat > "$PROJECTS_EXAMPLES_DIR/Content-Management-API-SAMPLE.md" <<'EOF'
# Content Management API (샘플)

## 개요
- **기간**: 2025-08 ~ 2025-10
- **역할**: 백엔드 개발, API 설계
- **기술스택**: PHP 8.1, Laravel 10, MySQL 8.0, Redis, Docker
- **목적**: 기업용 컨텐츠 관리 시스템 RESTful API

## 주요 성과

### 2025-10-21: 버전 관리 시스템 구축
- **내용**: 컨텐츠 버전 관리 및 롤백 기능
- **기술**: Laravel Eloquent, diff 알고리즘
- **결과**:
  - 데이터 손실 0건 달성
  - 평균 롤백 시간 0.5초
  - 히스토리 조회 성능 최적화 (10ms 이내)

### 2025-09-15: API Rate Limiting 구현
- **내용**: 과도한 요청 방지 및 서버 보호
- **기술**: Laravel Middleware, Redis
- **결과**:
  - 서버 부하 40% 감소
  - API 응답 안정성 향상
  - DDoS 공격 방어

### 2025-10-24: 레거시 코드 리팩토링
- **내용**: Fat Controller 문제 해결
- **기술**: Repository Pattern, Service Layer
- **결과**:
  - 중복 코드 850+ 라인 제거
  - 테스트 커버리지 45% → 78%
  - 코드 가독성 향상

## 기술적 도전과 해결

### Fat Controller 문제
- **상황**: Controller에 비즈니스 로직이 집중 (1000+ 라인)
- **해결**: Service Layer + Repository Pattern 도입
- **결과**: 평균 Controller 크기 150라인 이하

### 대용량 파일 업로드
- **상황**: 10MB 이상 파일 업로드 시 타임아웃
- **해결**: Chunk 업로드 + Laravel Queue
- **결과**: 최대 100MB 파일 업로드 지원

## 아키텍처
- **Repository Pattern** 적용
- **Service Layer** 분리
- **Laravel Queue** (비동기 처리)
- **API Versioning** (v1, v2)

## 배운 점
- Laravel 10의 고급 기능 활용
- 대용량 파일 처리 기법
- Clean Architecture 실전 적용
- API 설계 모범 사례

## 관련 문서
- [[DailyLog/.examples/2025-10-21-SAMPLE|2025-10-21 작업 로그]]
- [[DailyLog/.examples/2025-10-24-SAMPLE|2025-10-24 작업 로그]]

#project #php #laravel #mysql #redis #cms #clean-architecture
EOF

# Data-Pipeline-Service-SAMPLE.md
cat > "$PROJECTS_EXAMPLES_DIR/Data-Pipeline-Service-SAMPLE.md" <<'EOF'
# Data Pipeline Service (샘플)

## 개요
- **기간**: 2025-10 ~ 현재
- **역할**: 데이터 엔지니어, 백엔드 개발
- **기술스택**: Python 3.11, FastAPI, PostgreSQL 14, Pandas, Celery, Docker
- **목적**: 대용량 데이터 ETL 파이프라인 자동화

## 주요 성과

### 2025-10-22: ETL 파이프라인 성능 5배 향상
- **내용**: 멀티프로세싱 + 배치 처리 최적화
- **기술**: Python multiprocessing, Pandas, Generator Pattern
- **결과**:
  - 처리 속도 5배 향상 (1시간 → 12분)
  - 메모리 사용량 60% 감소 (8GB → 3.2GB)
  - 처리 용량 100만 건/시간 달성

### 2025-10-18: 데이터 검증 시스템 구축
- **내용**: 데이터 품질 자동 검증
- **기술**: Pydantic, Custom Validators
- **결과**:
  - 데이터 오류 조기 발견 (처리 전 검증)
  - 수동 검증 시간 100% 절감
  - 데이터 품질 95% → 99.8% 향상

### 2025-10-10: 모니터링 대시보드 구축
- **내용**: 실시간 ETL 모니터링
- **기술**: Grafana, Prometheus, FastAPI Metrics
- **결과**:
  - 장애 감지 시간 90% 단축 (30분 → 3분)
  - 처리 현황 실시간 파악
  - SLA 99.5% 달성

## 기술적 도전과 해결

### 메모리 부족 문제
- **상황**: 100만 건 데이터 처리 시 OOM 에러
- **해결**: Generator Pattern + 청크 처리
- **결과**: 메모리 사용량 60% 감소

### 데이터 일관성 보장
- **상황**: 동시 처리 시 데이터 중복/누락
- **해결**: 트랜잭션 관리 + 멱등성 보장
- **결과**: 데이터 정확도 100%

### 장애 복구
- **상황**: ETL 중단 시 재시작 불가
- **해결**: Checkpoint 기반 재시작 메커니즘
- **결과**: 장애 복구 시간 95% 단축

## 아키텍처
- **ETL Pipeline** (Extract-Transform-Load)
- **Batch Processing** (5000건 단위)
- **Asynchronous Processing** (Celery)
- **Monitoring** (Prometheus + Grafana)

## 배운 점
- Python 대용량 데이터 처리 최적화
- 멀티프로세싱 vs 멀티스레딩 선택 기준
- ETL 파이프라인 설계 원칙
- 데이터 품질 관리 중요성

## 관련 문서
- [[DailyLog/.examples/2025-10-22-SAMPLE|2025-10-22 작업 로그]]

#project #python #fastapi #postgresql #etl #data-engineering #pandas
EOF

echo -e "${GREEN}✓${NC} Projects 샘플 3개 생성 완료"
echo ""

###############################################################################
# 3. ProblemSolving 샘플 생성
###############################################################################
echo -e "${YELLOW}[3/4] ProblemSolving 샘플 생성 중...${NC}"

PROBLEM_EXAMPLES_DIR="$VAULT_DIR/ProblemSolving/.examples"

# Database-Query-Optimization-SAMPLE.md
cat > "$PROBLEM_EXAMPLES_DIR/Database-Query-Optimization-SAMPLE.md" <<'EOF'
# 데이터베이스 쿼리 최적화 (샘플)

## Situation (상황)
- **프로젝트**: E-Commerce Backend
- **문제**: 상품 검색 API 응답이 느림 (평균 300ms)
- **영향**:
  - 사용자 경험 저하
  - 검색 페이지 이탈률 증가 (8% → 25%)
  - 서버 부하 증가 (CPU 사용률 80%)

## Task (과제)
- 상품 검색 API 응답 속도를 100ms 이내로 개선
- 검색 정확도는 100% 유지
- 기존 API 호환성 유지 (Breaking Change 없음)
- 서버 비용 증가 없이 해결

## Action (행동)

### 1. 문제 분석
- **도구**: Spring Boot Actuator, pgAdmin Query Analyzer, JMeter
- **발견**:
  - N+1 쿼리 문제 (상품 1개당 평균 2.5번 쿼리)
  - 인덱스 미사용 (category_id, created_at 컬럼)
  - 불필요한 JOIN 3개 (images, reviews, seller)
  - 전체 테이블 스캔 발생

### 2. 해결 방법

#### 2-1. JPA @EntityGraph 적용
**Before**:
```java
@Query("SELECT p FROM Product p WHERE p.category.id = :categoryId")
List<Product> findByCategoryId(@Param("categoryId") Long categoryId);
// → N+1 쿼리 발생 (상품 100개 시 200+ 쿼리)
```

**After**:
```java
@EntityGraph(attributePaths = {"category", "images"})
@Query("SELECT p FROM Product p WHERE p.category.id = :categoryId")
List<Product> findByCategoryIdWithDetails(@Param("categoryId") Long categoryId);
// → 1개 쿼리로 해결
```

#### 2-2. PostgreSQL 인덱스 추가
```sql
-- 복합 인덱스 생성
CREATE INDEX idx_product_category_created
ON products(category_id, created_at DESC);

-- 부분 인덱스 (활성 상품만)
CREATE INDEX idx_product_active
ON products(status)
WHERE status = 'ACTIVE';
```

#### 2-3. Redis 캐싱 적용
```java
@Cacheable(value = "products", key = "#categoryId")
public List<ProductDto> getProductsByCategory(Long categoryId) {
    return productRepository.findByCategoryIdWithDetails(categoryId)
        .stream()
        .map(ProductDto::from)
        .collect(Collectors.toList());
}
```

#### 2-4. 쿼리 튜닝
- 불필요한 JOIN 제거 (images, reviews 별도 API로 분리)
- SELECT 컬럼 최소화 (DTO Projection)
- LIMIT/OFFSET 최적화

### 3. TDD 테스트 작성
```java
@Test
void 상품_검색_성능_테스트() {
    // given
    Long categoryId = 1L;

    // when
    long startTime = System.currentTimeMillis();
    List<ProductDto> products = productService.getProductsByCategory(categoryId);
    long duration = System.currentTimeMillis() - startTime;

    // then
    assertThat(duration).isLessThan(100); // 100ms 이내
    assertThat(products).hasSize(50);      // 정확도 100%
}
```

- 15개 테스트 케이스 작성
- 성능 테스트 포함 (응답 시간 < 100ms 검증)
- 캐싱 동작 검증
- Edge Case 테스트 (빈 결과, 대량 데이터 등)

## Result (결과)

### 성과 지표
- ✅ **응답 속도 83% 개선** (300ms → 50ms)
- ✅ **검색 정확도 100% 유지**
- ✅ **서버 CPU 사용률 40% 감소** (80% → 48%)
- ✅ **데이터베이스 쿼리 수 70% 감소** (평균 10개 → 3개)
- ✅ **동시 접속자 처리 용량 3배 증가** (1000명 → 3000명)

### 부가 효과
- 사용자 만족도 상승
  - 검색 페이지 이탈률 68% 감소 (25% → 8%)
  - 평균 체류 시간 2.5배 증가 (30초 → 75초)
- 서버 비용 절감
  - 스케일 아웃 불필요 (서버 2대 → 1대)
  - 월 비용 $500 절감
- 캐싱 전략 수립
  - 다른 API에도 적용 가능한 패턴 확립
  - Redis 캐싱 가이드 문서 작성

### 배운 점
- JPA N+1 문제 해결 패턴
  - @EntityGraph vs Fetch Join 차이
  - Lazy Loading 주의사항
- Redis 캐싱 TTL 설정 전략
  - 데이터 특성별 차별화 (상품 목록 5분, 상세 10분)
  - 캐시 무효화 전략 (상품 수정 시 자동 삭제)
- 성능 최적화 접근법
  - 측정 기반 개선 (추측 금지)
  - 병목 지점 파악 우선
  - 단계별 검증

## 기술 스택
- Java 17, Spring Boot 3.1
- PostgreSQL 14 (인덱스 최적화)
- Redis 7 (캐싱)
- JUnit 5, JMeter (TDD, 성능 테스트)

## 관련 링크
- [[Projects/.examples/E-Commerce-Backend-SAMPLE|E-Commerce Backend 프로젝트]]
- [[DailyLog/.examples/2025-10-20-SAMPLE|2025-10-20 작업 로그]]
- [[DailyLog/.examples/2025-10-23-SAMPLE|2025-10-23 작업 로그]]

#problem-solving #performance #postgresql #redis #java #spring-boot #caching #n-plus-one
EOF

# API-Rate-Limiting-Implementation-SAMPLE.md
cat > "$PROBLEM_EXAMPLES_DIR/API-Rate-Limiting-Implementation-SAMPLE.md" <<'EOF'
# API Rate Limiting 구현 (샘플)

## Situation (상황)
- **프로젝트**: Content Management API
- **문제**: 과도한 API 요청으로 서버 부하 급증
- **영향**:
  - 서버 다운 발생 (주 2-3회)
  - 정상 사용자 서비스 불가
  - 비용 증가 (서버 스케일 아웃)

## Task (과제)
- API Rate Limiting 구현으로 과도한 요청 차단
- 정상 사용자는 영향 없도록 설계
- 유연한 제한 정책 (엔드포인트별 차등 적용)
- 모니터링 및 알림 시스템 구축

## Action (행동)

### 1. Rate Limiting 전략 수립
- **알고리즘 선택**: Token Bucket (버스트 트래픽 허용)
- **제한 단위**: IP 주소 + API Key
- **제한 정책**:
  - 일반 API: 100 req/min
  - 검색 API: 50 req/min (무거움)
  - 업로드 API: 10 req/min (매우 무거움)

### 2. Laravel Middleware 구현
```php
<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Support\Facades\Redis;

class RateLimiter
{
    public function handle($request, Closure $next, $maxAttempts = 100)
    {
        $key = $this->resolveRequestSignature($request);
        $maxAttempts = (int) $maxAttempts;

        if ($this->tooManyAttempts($key, $maxAttempts)) {
            return response()->json([
                'message' => 'Too many requests',
                'retry_after' => $this->availableIn($key),
            ], 429);
        }

        $this->hit($key);

        return $next($request);
    }

    protected function tooManyAttempts($key, $maxAttempts)
    {
        return Redis::get($key) >= $maxAttempts;
    }

    protected function hit($key, $decayMinutes = 1)
    {
        Redis::incr($key);
        Redis::expire($key, $decayMinutes * 60);
    }
}
```

### 3. 라우트 적용
```php
Route::middleware(['rate_limit:100'])->group(function () {
    Route::get('/api/posts', [PostController::class, 'index']);
});

Route::middleware(['rate_limit:50'])->group(function () {
    Route::get('/api/search', [SearchController::class, 'search']);
});

Route::middleware(['rate_limit:10'])->group(function () {
    Route::post('/api/upload', [UploadController::class, 'upload']);
});
```

### 4. 모니터링 구축
- Redis에서 실시간 요청 수 추적
- Grafana 대시보드 구축
- 임계값 초과 시 Slack 알림

### 5. 테스트
```php
public function test_rate_limiting()
{
    // 100번 요청
    for ($i = 0; $i < 100; $i++) {
        $response = $this->get('/api/posts');
        $this->assertEquals(200, $response->status());
    }

    // 101번째 요청은 429 에러
    $response = $this->get('/api/posts');
    $this->assertEquals(429, $response->status());
}
```

## Result (결과)

### 성과 지표
- ✅ **서버 다운 0건 달성** (월 8-12회 → 0회)
- ✅ **서버 부하 40% 감소** (평균 CPU 70% → 42%)
- ✅ **비용 절감 $800/월** (서버 3대 → 2대)
- ✅ **DDoS 공격 방어 성공** (1회 차단)

### 부가 효과
- 정상 사용자 서비스 품질 향상
  - API 응답 시간 안정화 (평균 150ms)
  - 에러율 95% 감소 (5% → 0.2%)
- API 사용 패턴 분석 가능
  - 엔드포인트별 사용량 통계
  - 이상 트래픽 조기 감지

### 배운 점
- Rate Limiting 알고리즘
  - Token Bucket vs Leaky Bucket
  - 버스트 트래픽 대응 전략
- Redis 활용
  - INCR + EXPIRE 조합
  - 분산 환경에서의 동시성 처리
- API 보안
  - Rate Limiting이 필수인 이유
  - 다층 방어 전략

## 기술 스택
- PHP 8.1, Laravel 10
- Redis 7 (Rate Limit 저장소)
- Grafana (모니터링)

## 관련 링크
- [[Projects/.examples/Content-Management-API-SAMPLE|Content Management API 프로젝트]]
- [[DailyLog/.examples/2025-10-21-SAMPLE|2025-10-21 작업 로그]]

#problem-solving #api #rate-limiting #redis #php #laravel #security
EOF

# Memory-Leak-Detection-Fix-SAMPLE.md
cat > "$PROBLEM_EXAMPLES_DIR/Memory-Leak-Detection-Fix-SAMPLE.md" <<'EOF'
# 메모리 누수 탐지 및 해결 (샘플)

## Situation (상황)
- **프로젝트**: Data Pipeline Service
- **문제**: 장시간 실행 시 메모리 사용량 지속 증가
- **영향**:
  - 8시간 실행 시 OOM (Out of Memory) 에러
  - 야간 배치 작업 실패
  - 서버 재시작 필요 (주 3-4회)

## Task (과제)
- 메모리 누수 원인 파악 및 해결
- 24시간 이상 안정적 실행 보장
- 메모리 사용량 모니터링 구축
- 재발 방지 가이드라인 수립

## Action (행동)

### 1. 메모리 프로파일링
- **도구**: memory_profiler, tracemalloc, Py-Spy
- **발견**:
  - Pandas DataFrame이 메모리에 누적
  - 파일 핸들 미해제 (with문 미사용)
  - 대량 리스트가 GC되지 않음

### 2. 문제 코드 분석

**Before (메모리 누수)**:
```python
def process_data():
    results = []
    for file in files:
        df = pd.read_csv(file)  # DataFrame 누적
        results.append(transform(df))
    return results  # 모든 데이터가 메모리에 상주
```

**After (해결)**:
```python
def process_data():
    for file in files:
        with open(file, 'r') as f:  # 자동 파일 핸들 해제
            for chunk in pd.read_csv(f, chunksize=5000):
                yield transform(chunk)  # Generator 패턴
                # chunk는 처리 후 GC됨
```

### 3. 추가 최적화

#### 3-1. 명시적 메모리 해제
```python
import gc

def process_large_data(data):
    result = expensive_operation(data)
    del data  # 명시적 해제
    gc.collect()  # 강제 GC
    return result
```

#### 3-2. Context Manager 활용
```python
@contextmanager
def managed_resource(resource):
    try:
        yield resource
    finally:
        resource.cleanup()  # 자동 정리
```

### 4. 모니터링 구축
```python
import psutil
import logging

def monitor_memory():
    process = psutil.Process()
    memory_mb = process.memory_info().rss / 1024 / 1024

    if memory_mb > 4000:  # 4GB 초과 시 경고
        logging.warning(f"High memory usage: {memory_mb:.2f} MB")

    return memory_mb
```

### 5. 테스트
```python
def test_memory_leak():
    initial_memory = monitor_memory()

    # 1000번 반복 실행
    for _ in range(1000):
        process_data()

    final_memory = monitor_memory()
    memory_increase = final_memory - initial_memory

    # 메모리 증가량이 100MB 이하여야 함
    assert memory_increase < 100
```

## Result (결과)

### 성과 지표
- ✅ **메모리 사용량 60% 감소** (8GB → 3.2GB)
- ✅ **24시간 안정 실행 달성** (OOM 에러 0건)
- ✅ **야간 배치 성공률 100%** (실패 0건)
- ✅ **서버 재시작 불필요** (주 3-4회 → 0회)

### 부가 효과
- 서버 비용 절감
  - 메모리 사양 다운그레이드 가능 (16GB → 8GB)
  - 월 $200 절감
- 처리 속도 향상
  - GC 오버헤드 감소
  - 평균 처리 시간 15% 단축
- 코드 품질 향상
  - Generator 패턴 전사 확산
  - 메모리 가이드라인 수립

### 배운 점
- Python 메모리 관리
  - Reference Counting vs Garbage Collection
  - Generator 패턴의 중요성
- 메모리 프로파일링
  - memory_profiler 활용법
  - 메모리 누수 탐지 패턴
- 대용량 데이터 처리
  - Chunk 처리의 필요성
  - 메모리 효율적 자료구조 선택

## 기술 스택
- Python 3.11
- Pandas (Chunk 처리)
- memory_profiler, Py-Spy (프로파일링)
- psutil (모니터링)

## 관련 링크
- [[Projects/.examples/Data-Pipeline-Service-SAMPLE|Data Pipeline Service 프로젝트]]
- [[DailyLog/.examples/2025-10-22-SAMPLE|2025-10-22 작업 로그]]

#problem-solving #memory-leak #python #performance #optimization #debugging
EOF

echo -e "${GREEN}✓${NC} ProblemSolving 샘플 3개 생성 완료"
echo ""

###############################################################################
# 4. Summaries 샘플 생성
###############################################################################
echo -e "${YELLOW}[4/4] Summaries 샘플 생성 중...${NC}"

SUMMARIES_WEEKLY_DIR="$VAULT_DIR/Summaries/.examples/Weekly"
SUMMARIES_MONTHLY_DIR="$VAULT_DIR/Summaries/.examples/Monthly"

# 2025-W42-SAMPLE.md
cat > "$SUMMARIES_WEEKLY_DIR/2025-W42-SAMPLE.md" <<'EOF'
# 주간 요약 2025-W42 (샘플)

**기간**: 2025-10-20 (월) ~ 2025-10-26 (일)

---

## 📊 통계

- **작업 일수**: 5일
- **작성 문서**: 7개
  - DailyLog: 5개
  - ProblemSolving: 2개
- **주요 성과**: 8건

---

## 🎯 주요 성과

### 2025-10-20 (월) - E-Commerce Backend
- 🚀 **API 응답 속도 83% 개선** (300ms → 50ms)
- 검색 정확도 100% 유지
- Redis 캐싱 + JPA @EntityGraph 적용

### 2025-10-21 (화) - CMS API
- 📝 **버전 관리 시스템 구축** (데이터 손실 0건)
- API Rate Limiting으로 서버 부하 40% 감소
- 롤백 기능 구현 (평균 0.5초)

### 2025-10-22 (수) - Data Pipeline
- ⚡ **ETL 처리 속도 5배 향상** (1시간 → 12분)
- 메모리 사용량 60% 감소 (8GB → 3.2GB)
- 멀티프로세싱 + 배치 처리 최적화

### 2025-10-23 (목) - DB 최적화
- 🎯 **쿼리 실행 시간 92% 개선** (2.5초 → 0.2초)
- 데이터베이스 CPU 사용률 50% 감소
- 복합 인덱스 설계 및 적용

### 2025-10-24 (금) - 리팩토링
- 🗑️ **850+ 라인 중복 코드 제거**
- 테스트 커버리지 73% 향상 (45% → 78%)
- Repository Pattern + Service Layer 도입

---

## 🛠️ 사용 기술

| 기술 | 빈도 | 주요 활용 |
|------|------|----------|
| **Java** | 2회 | Spring Boot, JPA |
| **PHP** | 2회 | Laravel, Clean Architecture |
| **Python** | 1회 | FastAPI, ETL |
| **PostgreSQL** | 3회 | 인덱스 최적화, 쿼리 튜닝 |
| **Redis** | 3회 | 캐싱, Rate Limiting |
| **Docker** | 5회 | 컨테이너화 |

---

## 💡 배운 점

### 성능 최적화
- JPA N+1 문제 해결: @EntityGraph vs Fetch Join
- Redis 캐싱 TTL 전략: 데이터 특성별 차별화
- Python 멀티프로세싱: 대용량 데이터 처리

### 아키텍처
- Repository Pattern의 장점: 테스트 용이성, 의존성 분리
- Clean Architecture: Fat Controller 해결
- Token Bucket 알고리즘: 버스트 트래픽 대응

### 개발 방법론
- TDD의 중요성: 리팩토링 시 신뢰성
- 측정 기반 최적화: 추측 금지
- 문제 해결 접근법: 분석 → 가설 → 검증

---

## 📝 문서 작성

- [[DailyLog/.examples/2025-10-20-SAMPLE|2025-10-20]] - API 성능 개선
- [[DailyLog/.examples/2025-10-21-SAMPLE|2025-10-21]] - 버전 관리 시스템
- [[DailyLog/.examples/2025-10-22-SAMPLE|2025-10-22]] - ETL 최적화
- [[DailyLog/.examples/2025-10-23-SAMPLE|2025-10-23]] - DB 쿼리 최적화
- [[DailyLog/.examples/2025-10-24-SAMPLE|2025-10-24]] - 리팩토링
- [[ProblemSolving/.examples/Database-Query-Optimization-SAMPLE|데이터베이스 쿼리 최적화]]
- [[ProblemSolving/.examples/API-Rate-Limiting-Implementation-SAMPLE|API Rate Limiting 구현]]

---

## 🎓 다음 주 목표

- [ ] E-Commerce: 상품 추천 알고리즘 구현
- [ ] CMS API: 검색 기능 고도화 (Elasticsearch)
- [ ] Data Pipeline: Airflow 도입 검토
- [ ] 테스트 커버리지 85% 달성
- [ ] 기술 블로그 작성 (성능 최적화 경험)

---

**생성일**: 2025-10-27
**작성 방법**: `./scripts/generate-weekly-summary.sh`

#weekly-summary #2025-W42 #java #php #python #postgresql #redis
EOF

# 2025-10-SAMPLE.md
cat > "$SUMMARIES_MONTHLY_DIR/2025-10-SAMPLE.md" <<'EOF'
# 월간 요약 2025-10 (샘플)

**기간**: 2025-10-01 ~ 2025-10-31

---

## 📊 월간 통계

- **작업 일수**: 22일 (휴일 제외)
- **작성 문서**: 35개
  - DailyLog: 22개
  - Projects: 3개
  - ProblemSolving: 7개
  - Weekly Summary: 3개
- **문제 해결 사례**: 7건
- **주요 프로젝트**: 3개

---

## 🏆 10월 핵심 성과 Top 5

### 1. API 성능 83% 개선 ⚡
- **프로젝트**: E-Commerce Backend
- **내용**: 상품 검색 API 최적화
- **결과**: 300ms → 50ms
- **기술**: PostgreSQL 인덱스, Redis 캐싱, JPA @EntityGraph

### 2. ETL 처리 속도 5배 향상 🚀
- **프로젝트**: Data Pipeline Service
- **내용**: 멀티프로세싱 + 배치 처리 최적화
- **결과**: 1시간 → 12분, 메모리 60% 감소
- **기술**: Python multiprocessing, Pandas, Generator

### 3. 레거시 코드 850+ 라인 제거 🗑️
- **프로젝트**: CMS API
- **내용**: Fat Controller 리팩토링
- **결과**: 테스트 커버리지 45% → 78%
- **기술**: Repository Pattern, Service Layer

### 4. 서버 다운 0건 달성 🛡️
- **프로젝트**: CMS API
- **내용**: API Rate Limiting 구현
- **결과**: 서버 부하 40% 감소, 비용 $800 절감
- **기술**: Laravel Middleware, Redis, Token Bucket

### 5. 메모리 사용량 60% 감소 💾
- **프로젝트**: Data Pipeline Service
- **내용**: 메모리 누수 해결
- **결과**: 8GB → 3.2GB, 24시간 안정 실행
- **기술**: Generator Pattern, Context Manager

---

## 📂 프로젝트별 성과

### E-Commerce Backend (Java/Spring Boot)
- API 성능 83% 개선
- 결제 시스템 구축 (성공률 99.5%)
- 재고 관리 동시성 처리 (성공률 100%)
- TDD 테스트 150+ 개 작성

### CMS API (PHP/Laravel)
- 버전 관리 시스템 구축
- API Rate Limiting 구현
- 레거시 코드 850+ 라인 제거
- 테스트 커버리지 78% 달성

### Data Pipeline Service (Python/FastAPI)
- ETL 파이프라인 성능 5배 향상
- 메모리 사용량 60% 감소
- 데이터 검증 시스템 구축
- 모니터링 대시보드 구축 (Grafana)

---

## 🛠️ 기술 스택 사용 빈도

| 기술 | 사용 일수 | 주요 활용 |
|------|----------|----------|
| **Java** | 12일 | Spring Boot, JPA, TDD |
| **PHP** | 8일 | Laravel, Clean Architecture |
| **Python** | 6일 | FastAPI, ETL, Data Engineering |
| **PostgreSQL** | 18일 | 인덱스 최적화, 쿼리 튜닝 |
| **Redis** | 15일 | 캐싱, Rate Limiting, 분산 락 |
| **Docker** | 20일 | 컨테이너화, 개발 환경 |
| **Git** | 22일 | 버전 관리, PR 리뷰 |

---

## 💡 10월에 배운 것

### 성능 최적화
- JPA N+1 문제: @EntityGraph, Fetch Join 활용
- Redis 캐싱 전략: TTL 설정, 무효화 전략
- Python 멀티프로세싱: GIL 우회, 대용량 처리
- 데이터베이스 인덱스: 복합 인덱스, 부분 인덱스

### 아키텍처 & 디자인 패턴
- Clean Architecture: Fat Controller 해결
- Repository Pattern: 의존성 분리, 테스트 용이성
- Generator Pattern: 메모리 효율적 처리
- Token Bucket: Rate Limiting 알고리즘

### 개발 문화
- TDD의 중요성: 리팩토링 신뢰성
- 코드 리뷰: 품질 향상, 지식 공유
- 문서화: 문제 해결 사례 STAR 형식
- 측정 기반 개선: 추측 금지, 데이터 우선

---

## 🔗 문제 해결 사례 (STAR)

1. [[ProblemSolving/.examples/Database-Query-Optimization-SAMPLE|데이터베이스 쿼리 최적화]] - 성능 개선
2. [[ProblemSolving/.examples/API-Rate-Limiting-Implementation-SAMPLE|API Rate Limiting 구현]] - 서버 보호
3. [[ProblemSolving/.examples/Memory-Leak-Detection-Fix-SAMPLE|메모리 누수 탐지 및 해결]] - 안정성 향상
4. 결제 시스템 구축 - 트랜잭션 관리
5. 재고 관리 동시성 처리 - 분산 락
6. 버전 관리 시스템 - 데이터 보호
7. ETL 파이프라인 최적화 - 대용량 처리

---

## 📈 성장 지표

### 기술적 성장
- 테스트 커버리지 평균 78% (전월 대비 +33%)
- 성능 개선 사례 5건
- 신규 기술 습득 3개 (FastAPI, Celery, Grafana)

### 프로젝트 기여
- 코드 리뷰 45건 (주평균 11건)
- PR 생성 32건
- 버그 수정 18건

### 문서화
- DailyLog 100% 작성 (22/22일)
- ProblemSolving STAR 형식 7건
- 기술 블로그 2건 작성

---

## 🎯 11월 목표

### 기술적 목표
- [ ] Elasticsearch 도입 (검색 고도화)
- [ ] Airflow 도입 (ETL 스케줄링)
- [ ] Kubernetes 학습 (컨테이너 오케스트레이션)
- [ ] 테스트 커버리지 85% 달성

### 프로젝트 목표
- [ ] E-Commerce MVP 출시
- [ ] CMS API v2 설계
- [ ] Data Pipeline 실시간 처리 구현

### 성장 목표
- [ ] 기술 블로그 4건 작성
- [ ] 오픈소스 기여 시작
- [ ] 컨퍼런스 발표 준비

---

**생성일**: 2025-11-01
**작성 방법**: `./scripts/generate-monthly-summary.sh`

#monthly-summary #2025-10 #java #php #python #postgresql #redis #performance
EOF

echo -e "${GREEN}✓${NC} Summaries 샘플 2개 생성 완료"
echo ""

###############################################################################
# 완료 메시지
###############################################################################
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}✓ 샘플 데이터 생성 완료!${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo "생성된 파일:"
echo ""
echo "📁 DailyLog/.examples/ (5개)"
echo "  - 2025-10-20-SAMPLE.md (Java/Spring Boot)"
echo "  - 2025-10-21-SAMPLE.md (PHP/Laravel)"
echo "  - 2025-10-22-SAMPLE.md (Python/FastAPI)"
echo "  - 2025-10-23-SAMPLE.md (문제 해결)"
echo "  - 2025-10-24-SAMPLE.md (리팩토링)"
echo ""
echo "📁 Projects/.examples/ (3개)"
echo "  - E-Commerce-Backend-SAMPLE.md"
echo "  - Content-Management-API-SAMPLE.md"
echo "  - Data-Pipeline-Service-SAMPLE.md"
echo ""
echo "📁 ProblemSolving/.examples/ (3개)"
echo "  - Database-Query-Optimization-SAMPLE.md"
echo "  - API-Rate-Limiting-Implementation-SAMPLE.md"
echo "  - Memory-Leak-Detection-Fix-SAMPLE.md"
echo ""
echo "📁 Summaries/.examples/ (2개)"
echo "  - Weekly/2025-W42-SAMPLE.md"
echo "  - Monthly/2025-10-SAMPLE.md"
echo ""
echo -e "${YELLOW}다음 단계:${NC}"
echo "  1. Obsidian에서 샘플 파일 확인"
echo "  2. 자신의 작업 내용으로 수정하여 사용"
echo "  3. 주간/월간 요약 스크립트 실행"
echo ""
echo -e "${GREEN}Happy Career Logging! 🚀${NC}"
echo ""
