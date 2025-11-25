# 커리어 로그 Vault 설정 가이드

> Phase 2 & 3 완전 설정 가이드

## 🎯 개요

이 가이드는 **옵시디언 플러그인** + **자동화 스크립트**를 완전히 설정하는 방법을 안내합니다.

**예상 소요 시간**: 10-15분

---

## ✅ 체크리스트

### Phase 1: 기본 구조 (완료 ✓)
- [x] 폴더 구조 생성
- [x] 템플릿 작성
- [x] Dashboard 생성
- [x] Interview 준비 자료

### Phase 2: 옵시디언 플러그인
- [ ] Dataview 설치 및 활성화
- [ ] Templater 설치 및 활성화
- [ ] Calendar 설치 (선택)

### Phase 3: 자동화 스크립트
- [ ] 환경 변수 설정 (.env)
- [ ] 주간 요약 생성 테스트
- [ ] 월간 요약 생성 테스트
- [ ] 면접 질문 생성 테스트

---

## 📝 Step 1: 환경 변수 설정

### 회사 개발서버 (Linux)

```bash
cd /home/y1/repository/career-log/scripts
cp .env.example .env
```

`.env` 파일 내용 (이미 올바름):
```bash
VAULT_DIR="/home/y1/repository/career-log"
```

### 개인 노트북 (macOS, 나중에 설정)

1. 개인 노트북에서 vault 경로: `~/Desktop/repository/CareerLog`

2. `.env` 파일 생성:
```bash
cd ~/Desktop/repository/CareerLog/scripts
cp .env.personal-example .env
```

3. 경로 확인 (보통 수정 불필요):
```bash
cat .env
# VAULT_DIR="$HOME/Desktop/repository/CareerLog" 확인
```

4. 테스트:
```bash
./generate-weekly-summary.sh
```

---

## 🔌 Step 2: 옵시디언 플러그인 설치

### 2.1 Dataview 플러그인

#### 설치
1. 옵시디언 열기
2. **Settings** (⚙️) 클릭
3. **Community plugins** 클릭
4. "Turn on community plugins" (처음이면)
5. **Browse** 버튼 클릭
6. "**Dataview**" 검색
7. **Install** 클릭
8. **Enable** 클릭

#### 설정
1. Settings → Dataview
2. 다음 옵션 켜기:
   - ✅ **Enable JavaScript Queries**
   - ✅ **Enable Inline Queries**
   - ✅ **Enable Inline JavaScript Queries**

#### 테스트
아무 노트에서 다음 코드 입력:

\`\`\`dataview
TABLE file.name AS "파일명"
FROM "DailyLog"
LIMIT 5
\`\`\`

**결과**: DailyLog 폴더의 파일이 표 형식으로 표시되면 성공!

---

### 2.2 Templater 플러그인

#### 설치
1. Settings → Community plugins → Browse
2. "**Templater**" 검색
3. Install → Enable

#### 설정
1. Settings → Templater
2. **Template folder location**: `_Templates` 입력
3. **Trigger Templater on new file creation**: ON

#### 단축키 설정 (권장)
1. Settings → Hotkeys
2. "Templater: Insert Template" 검색
3. 단축키 설정: `Alt + E` (또는 원하는 키)

#### 테스트
1. DailyLog 폴더에서 새 파일 생성 (`2025-10-22.md`)
2. `Alt + E` 누르기
3. 템플릿 목록이 나타나면 성공!
4. `daily-log` 선택
5. 프롬프트에 따라 입력

---

### 2.3 Calendar 플러그인 (선택)

#### 설치
1. Settings → Community plugins → Browse
2. "**Calendar**" 검색
3. Install → Enable

#### 설정
1. Settings → Calendar
2. **Daily note folder**: `DailyLog`
3. **Daily note format**: `YYYY-MM-DD`

#### 사용
- 우측 사이드바에 달력이 표시됨
- 날짜 클릭으로 DailyLog 빠르게 생성

---

## 🤖 Step 3: 자동화 스크립트 테스트

### 3.1 주간 요약 생성 테스트

```bash
cd /home/y1/repository/career-log
./scripts/generate-weekly-summary.sh
```

**예상 출력**:
```
✅ 설정 파일 로드: /home/y1/repository/career-log/scripts/.env
📊 주간 요약 생성: 2025-W43
📅 기간: 2025-10-20 ~ 2025-10-26
📁 출력: /home/y1/repository/career-log/Summaries/Weekly/2025-W43.md

✅ 주간 요약 생성 완료!
```

**확인**:
1. `Summaries/Weekly/` 폴더 생성됨
2. `2025-Wxx.md` 파일 생성됨
3. 파일 열어서 내용 확인

---

### 3.2 월간 요약 생성 테스트

```bash
./scripts/generate-monthly-summary.sh
```

**예상 출력**:
```
📊 월간 요약 생성: 2025-10
📅 기간: 2025-10-01 ~ 2025-10-31
📁 출력: /home/y1/repository/career-log/Summaries/Monthly/2025-10.md

✅ 월간 요약 생성 완료!
```

**확인**:
1. `Summaries/Monthly/` 폴더 생성됨
2. `2025-10.md` 파일 생성됨

---

### 3.3 면접 질문 생성 테스트

```bash
./scripts/extract-interview-questions.sh
```

**예상 출력**:
```
💼 면접 질문 자동 생성
📂 소스: /home/y1/repository/career-log/ProblemSolving
📁 출력: /home/y1/repository/career-log/Interview/자동생성-면접질문.md

✅ 면접 질문 생성 완료!
📊 총 1개 사례에서 질문 추출
```

**확인**:
1. `Interview/자동생성-면접질문.md` 파일 생성됨
2. STAR 형식 답변이 자동으로 추출됨

---

## 🎓 Step 4: 실전 사용법

### 일일 워크플로우 (5-10분)

#### 퇴근 전
```
1. DailyLog/ 폴더에서 YYYY-MM-DD.md 생성
2. Alt + E → daily-log 템플릿 선택
3. 프롬프트 입력:
   - 프로젝트명: BookMe Backend
   - 주요 작업: [오늘 한 작업]
   - 프로젝트 태그: bookme-backend
   - 기술 태그: java (또는 postgresql, spring-boot 등)
4. 내용 작성 (5-10분)
```

### 주간 워크플로우 (15-20분)

#### 일요일 저녁
```bash
cd /home/y1/repository/career-log
./scripts/generate-weekly-summary.sh
```

#### 옵시디언에서
```
1. Summaries/Weekly/YYYY-Wxx.md 열기
2. 자동 생성된 내용 검토
3. 누락된 성과 추가
4. "다음 주 목표" 섹션 작성
```

### 월간 워크플로우 (30-40분)

#### 월말
```bash
./scripts/generate-monthly-summary.sh
```

#### 옵시디언에서
```
1. Summaries/Monthly/YYYY-MM.md 열기
2. 핵심 성과 숫자 채우기
3. Dashboard 업데이트:
   - 00-Dashboard/Achievements.md
   - 00-Dashboard/Timeline.md
4. Resume 업데이트 고려
```

### 면접 준비 워크플로우 (1-2시간)

#### 면접 2주 전
```bash
./scripts/extract-interview-questions.sh
```

#### 옵시디언에서
```
1. Interview/자동생성-면접질문.md 검토
2. Interview/핵심-성과-5선.md 암기
3. Interview/자기소개.md 연습 (소리 내어)
4. Interview/기술-질문-답변.md 복습
5. Interview/행동-질문-STAR.md 연습
```

---

## 🔧 고급 설정 (선택)

### 자동 실행 (cron)

#### 매주 일요일 저녁 9시 주간 요약 자동 생성

```bash
crontab -e
```

추가:
```
0 21 * * 0 /home/y1/repository/career-log/scripts/generate-weekly-summary.sh
```

#### 매월 말일 월간 요약 자동 생성

```
0 21 28-31 * * [ "$(date -d tomorrow +\%d)" = "01" ] && /home/y1/repository/career-log/scripts/generate-monthly-summary.sh
```

---

## 📚 참고 자료

### 상세 가이드
- [[scripts/README|스크립트 상세 가이드]]
- [[00-Dashboard/Queries/Dataview-Examples|Dataview 쿼리 모음]]
- [[_Templates/README|템플릿 사용 가이드]]
- [[.obsidian/plugins-setup|플러그인 설정 가이드]]

### 공식 문서
- [Dataview 플러그인 문서](https://blacksmithgu.github.io/obsidian-dataview/)
- [Templater 플러그인 문서](https://silentvoid13.github.io/Templater/)
- [Obsidian 공식 문서](https://help.obsidian.md/)

---

## 🐛 문제 해결

### 스크립트 관련
문제 | 해결
---|---
"Vault 디렉토리를 찾을 수 없습니다" | `.env` 파일 생성 및 VAULT_DIR 설정
"Permission denied" | `chmod +x scripts/*.sh` 실행
날짜 형식 오류 | `date` 명령어 버전 확인 (GNU date 필요)

### 플러그인 관련
문제 | 해결
---|---
Dataview 쿼리 작동 안 함 | Settings → Dataview → JavaScript Queries ON
Templater 템플릿 안 보임 | Settings → Templater → Template folder: `_Templates`
단축키 안 먹힘 | Settings → Hotkeys에서 재설정

---

## ✨ 완료 후 다음 단계

### 즉시 (오늘)
- [x] 환경 설정 완료
- [x] 플러그인 설치 완료
- [x] 스크립트 테스트 완료
- [ ] 오늘 DailyLog 작성 (Templater 사용)

### 이번 주
- [ ] 매일 DailyLog 작성
- [ ] 주말에 주간 요약 생성
- [ ] Dataview 쿼리 Dashboard에 추가

### 이번 달
- [ ] 월말에 월간 요약 생성
- [ ] Dashboard 정기 업데이트
- [ ] Resume v2 작성 시작

---

**설정 완료를 축하합니다!** 🎉

이제 자동화된 커리어 로그 시스템을 사용할 준비가 되었습니다.

#setup #automation #phase2 #phase3
