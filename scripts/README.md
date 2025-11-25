# 자동화 스크립트 가이드

> Phase 2 & 3: 옵시디언 플러그인 + 자동화 스크립트

## 🚀 빠른 시작

### 1. 환경 설정 (필수)

#### 회사 개발서버 설정 (Linux)
```bash
cd /home/y1/repository/career-log/scripts
cp .env.example .env
```

`.env` 파일 편집:
```bash
VAULT_DIR="/home/y1/repository/career-log"
```

#### 개인 노트북 설정 (macOS)
```bash
cd ~/Desktop/repository/CareerLog/scripts
cp .env.personal-example .env
```

`.env` 파일 내용 (이미 올바름):
```bash
VAULT_DIR="$HOME/Desktop/repository/CareerLog"
```

### 2. 옵시디언 플러그인 설치

1. **Dataview** 설치 및 활성화
   - Settings → Community plugins → Browse
   - "Dataview" 검색 → Install → Enable
   - Settings → Dataview에서:
     - ✅ Enable JavaScript Queries: ON
     - ✅ Enable Inline Queries: ON

2. **Templater** 설치 및 활성화
   - Settings → Community plugins → Browse
   - "Templater" 검색 → Install → Enable
   - Settings → Templater에서:
     - Template folder location: `_Templates`
     - ✅ Trigger Templater on new file creation: ON

3. **Calendar** 설치 (선택)
   - Settings → Community plugins → Browse
   - "Calendar" 검색 → Install → Enable
   - Daily note folder: `DailyLog`

---

## 📜 스크립트 목록

### 1. 주간 요약 생성
**용도**: DailyLog에서 주간 요약 자동 생성

```bash
./scripts/generate-weekly-summary.sh
```

**생성 위치**: `Summaries/Weekly/YYYY-Wxx.md`

**포함 내용**:
- 작업 일수 통계
- 일별 성과 자동 추출
- 사용 기술 빈도 집계
- 배운 점 자동 정리

**사용 시기**: 매주 일요일 또는 월요일

---

### 2. 월간 요약 생성
**용도**: DailyLog에서 월간 요약 자동 생성

```bash
# 현재 월 요약
./scripts/generate-monthly-summary.sh

# 특정 월 요약
./scripts/generate-monthly-summary.sh 2025-10
```

**생성 위치**: `Summaries/Monthly/YYYY-MM.md`

**포함 내용**:
- 월간 작업 일수
- 작성 문서 수, 해결 문제 수
- 주요 성과 자동 추출
- 기술 스택 사용 빈도
- 문제 해결 사례 목록

**사용 시기**: 매월 말

---

### 3. 면접 질문 자동 생성
**용도**: ProblemSolving 폴더에서 면접 질문 자동 추출

```bash
./scripts/extract-interview-questions.sh
```

**생성 위치**: `Interview/자동생성-면접질문.md`

**포함 내용**:
- 각 문제 해결 사례별 추천 질문
- STAR 형식 답변 자동 추출
- 통계 (총 사례 수, 질문 수)

**사용 시기**: 면접 준비 1-2주 전

---

## 🔧 고급 사용법

### 자동 스케줄러 설정 (권장) 🆕

**주간/월간 요약을 자동으로 생성하고 싶다면:**

```bash
./scripts/setup-scheduler.sh
```

대화형 설정:
1. 주간 요약 생성 시간 선택 (일요일 21시 권장)
2. 월간 요약 생성 시간 선택 (말일 21시 권장)
3. 자동으로 cron job 등록

**스케줄러 관리:**
```bash
# 스케줄 확인
crontab -l | grep CareerLog

# 스케줄 제거
./scripts/remove-scheduler.sh
```

**로그 확인:**
```bash
# 주간 요약 실행 로그
cat logs/weekly.log

# 월간 요약 실행 로그
cat logs/monthly.log
```

---

### 수동 cron 설정 (고급)

직접 cron을 설정하고 싶다면:

```bash
crontab -e
```

#### 매주 일요일 저녁 9시 주간 요약 생성
```
0 21 * * 0 /path/to/CareerLog/scripts/generate-weekly-summary.sh
```

#### 매월 말일 월간 요약 생성
```
# macOS
0 21 28-31 * * [ "$(date -v+1d +\%d)" = "01" ] && /path/to/CareerLog/scripts/generate-monthly-summary.sh

# Linux
0 21 28-31 * * [ "$(date -d tomorrow +\%d)" = "01" ] && /path/to/CareerLog/scripts/generate-monthly-summary.sh
```

---

## 📊 Dataview 쿼리 활용

### Dashboard에 동적 쿼리 추가

`00-Dashboard/README.md`에 다음 쿼리 추가:

#### 최근 7일 작업 로그
\`\`\`dataview
TABLE file.name AS "날짜"
FROM "DailyLog"
WHERE file.name != "README"
SORT file.name DESC
LIMIT 7
\`\`\`

#### 모든 프로젝트 목록
\`\`\`dataview
TABLE file.name AS "프로젝트", file.ctime AS "생성일"
FROM "Projects"
WHERE file.name != "README"
SORT file.ctime DESC
\`\`\`

더 많은 예시: [[00-Dashboard/Queries/Dataview-Examples]]

---

## 🎯 Templater 사용법

### 새 DailyLog 생성

1. `DailyLog/` 폴더에서 새 파일 생성
2. 파일명: `YYYY-MM-DD.md` (예: `2025-10-21.md`)
3. `Alt + E` 누르기
4. `daily-log` 템플릿 선택
5. 프롬프트에 따라 입력:
   - 프로젝트명
   - 주요 작업
   - 태그

### 주간/월간 요약 수동 생성

1. `Summaries/Weekly/` 또는 `Summaries/Monthly/` 폴더에서 새 파일 생성
2. `Alt + E` 누르기
3. `weekly-summary` 또는 `monthly-summary` 템플릿 선택
4. 자동으로 날짜, 주차/월 정보 입력됨

---

## 🛠️ 문제 해결

### 1. 스크립트 실행 시 "Vault 디렉토리를 찾을 수 없습니다" 에러

**원인**: `.env` 파일이 없거나 경로가 잘못됨

**해결**:
```bash
cd /path/to/career-log/scripts
cp .env.example .env
vi .env  # VAULT_DIR을 올바른 경로로 수정
```

### 2. Dataview 쿼리가 작동하지 않음

**원인**: Dataview 플러그인이 비활성화됨

**해결**:
- Settings → Community plugins
- Dataview가 활성화되어 있는지 확인
- JavaScript Queries가 ON인지 확인

### 3. Templater 템플릿이 적용되지 않음

**원인**: Template folder 설정이 잘못됨

**해결**:
- Settings → Templater
- Template folder location: `_Templates` 설정
- Trigger Templater on new file creation: ON

### 4. 스크립트 실행 권한 없음

**원인**: 실행 권한이 없음

**해결**:
```bash
chmod +x /path/to/career-log/scripts/*.sh
```

---

## 📈 워크플로우 추천

### 일일 작업 (5-10분)
1. **퇴근 전**: DailyLog 작성 (Templater 사용)
2. **태그 추가**: 프로젝트, 기술 태그

### 주간 정리 (15-20분)
1. **일요일 저녁**: `./scripts/generate-weekly-summary.sh` 실행
2. **생성된 요약 검토**: 빠진 내용 추가
3. **다음 주 목표 설정**

### 월간 정리 (30-40분)
1. **월말**: `./scripts/generate-monthly-summary.sh` 실행
2. **Dashboard 업데이트**: Achievements.md, Timeline.md
3. **Resume 업데이트**: 주요 성과 반영

### 면접 준비 (1-2시간)
1. **면접 2주 전**: `./scripts/extract-interview-questions.sh` 실행
2. **자동 생성 질문 검토**: Interview/자동생성-면접질문.md
3. **STAR 답변 연습**: 소리 내어 2-3분 분량 연습
4. **핵심 성과 암기**: Top 5 Achievements

---

## 🔗 관련 문서

- [[00-Dashboard/Queries/Dataview-Examples|Dataview 쿼리 모음]]
- [[_Templates/README|템플릿 사용 가이드]]
- [[.obsidian/plugins-setup|플러그인 설정 가이드]]

---

## 💡 추가 개선 아이디어

### 단기 (구현 가능)
- [ ] 이력서 자동 업데이트 스크립트
- [ ] GitHub 커밋 통계 집계
- [ ] 태그 클라우드 생성

### 중기 (고급)
- [ ] Python 기반 더 정교한 자연어 처리
- [ ] AI 기반 면접 질문 생성 (ChatGPT API 연동)
- [ ] 웹 대시보드 생성

---

**Last Updated**: 2025-10-21

#scripts #automation #dataview #templater
