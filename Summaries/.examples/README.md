# Summaries 예제

이 폴더는 **자동 생성된 샘플 데이터**입니다.
실제 사용 시 참고하세요.

## 자동 생성

### 주간 요약
```bash
cd /path/to/CareerLog
./scripts/generate-weekly-summary.sh
```

### 월간 요약
```bash
./scripts/generate-monthly-summary.sh
# 또는 특정 월
./scripts/generate-monthly-summary.sh 2025-10
```

### 샘플 데이터 생성
```bash
./scripts/generate-sample-data.sh
```

## 포함된 예제

- `Weekly/2025-W42-SAMPLE.md`: 주간 요약 예제
- `Monthly/2025-10-SAMPLE.md`: 월간 요약 예제

## 사용 방법

1. DailyLog를 매일 작성
2. 주말에 주간 요약 스크립트 실행
3. 월말에 월간 요약 스크립트 실행
4. 생성된 요약 파일 검토 및 보완

## 자동 집계 내용

### 주간 요약
- 작업 일수
- 일별 주요 성과
- 사용 기술 빈도
- 배운 점

### 월간 요약
- 작업 일수
- 문서 작성 수
- 문제 해결 사례 수
- 주요 성과 목록
- 기술 스택 사용 빈도

#examples #summaries #automation
