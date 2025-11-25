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
