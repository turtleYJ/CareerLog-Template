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
