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
