# Career Log Recording Instructions

**이 파일은 모든 프로젝트의 Claude Code가 읽습니다.**
사용자가 "작업 기록해줘" 또는 "커리어 로그 업데이트" 요청 시 이 지침을 따라 자동으로 기록하세요.

---

## 📍 CareerLog Vault 위치
```
{{VAULT_PATH}}
```

### Vault 구조
```
CareerLog/
├── Projects/          # 프로젝트별 성과 기록
├── TechStack/         # 기술별 경험 정리
├── DailyLog/          # 일일 작업 로그 (YYYY-MM-DD.md)
├── ProblemSolving/    # STAR 기법 문제 해결 사례
├── Interview/         # 면접 준비 자료
├── Summaries/         # 자동 생성된 요약
│   ├── Weekly/        # 주간 요약 (YYYY-Wxx.md)
│   └── Monthly/       # 월간 요약 (YYYY-MM.md)
├── _Templates/        # Templater 템플릿
└── scripts/           # 자동화 스크립트
```

---

## 🤖 자동 실행 워크플로우

사용자가 "작업 기록해줘" 또는 "오늘 작업 정리" 요청 시:

### Step 1: 현재 프로젝트 컨텍스트 수집

```bash
# 1. 프로젝트 루트의 claude.md 읽기 (있으면)
cat claude.md

# 2. 오늘 커밋 로그 확인
git log --since="today" --pretty=format:"%h - %s (%ar)"

# 3. 최근 변경 파일 확인
git diff --name-only HEAD~5..HEAD

# 4. (선택) 최근 일주일 요약이 필요하면
git log --since="1 week ago" --oneline --stat
```

### Step 2: 정보 분석 및 추출

다음을 파악하세요:
- **프로젝트명**: claude.md 또는 git remote에서 추출
- **기술 스택**: claude.md 또는 package.json/composer.json 등에서 확인
- **작업 내용**: 커밋 메시지와 변경 파일에서 추출
- **성과**: 성능 개선, 버그 수정, 신규 기능 등

### Step 3: CareerLog에 기록

#### 3-1. DailyLog 작성
```bash
# 오늘 날짜 파일 생성 또는 업데이트
# 파일 경로: {{VAULT_PATH}}/DailyLog/YYYY-MM-DD.md
```

**템플릿:**
```markdown
# YYYY-MM-DD

## 프로젝트: [프로젝트명]

### 작업 내용
- [커밋 메시지 기반 요약]
- [주요 변경사항]

### 사용 기술
- [기술 스택 나열]

### 성과/배운 점
- [구체적 성과 - 수치 포함]
- [기술적 인사이트]

### 다음 할 일
- [TODO 항목]

#daily-log #[프로젝트태그] #[기술태그]
```

#### 3-2. Projects 업데이트
```bash
# 파일 경로: {{VAULT_PATH}}/Projects/[프로젝트명].md
```

**프로젝트 파일이 없으면 생성:**
```markdown
# [프로젝트명]

## 개요
- 기간: YYYY-MM ~
- 역할: [역할]
- 기술스택: [기술들]
- 목적: [프로젝트 목적]

## 주요 성과
### YYYY-MM-DD: [성과 제목]
- 내용: [상세 설명]
- 기술: [사용 기술]
- 결과: [구체적 수치/성과]

## 기술적 도전과 해결
### [문제 제목]
- 상황:
- 해결:
- 결과:

## 배운 점
-

#project #[기술태그들]
```

**프로젝트 파일이 있으면:** "주요 성과" 섹션에 추가

#### 3-3. 문제 해결 사례가 있으면 ProblemSolving에 추가

중요한 버그 수정, 성능 개선, 아키텍처 변경 등이 있을 때:

```bash
# 파일 경로: {{VAULT_PATH}}/ProblemSolving/[문제-요약-제목].md
```

**템플릿 (STAR 기법):**
```markdown
# [문제 요약 제목]

## Situation (상황)
- [어떤 상황이었는지]

## Task (과제)
- [해결해야 할 문제]

## Action (행동)
- [어떻게 접근했는지]
- [사용한 기술/방법]
- [코드 예시 또는 아키텍처 설명]

## Result (결과)
- 성과 지표: [구체적 수치 - 성능 X% 개선, 에러율 Y% 감소 등]
- 부가 효과:
- 배운 점:

## 기술 스택
- [기술들]

#problem-solving #[기술태그]
```

---

## 📋 기록 시 필수 원칙

### ✅ 반드시 포함해야 할 것
1. **구체적 수치**
   - "성능 개선함" ❌
   - "API 응답 속도 300ms → 50ms로 83% 개선" ✅

2. **기술 스택 명시**
   - "캐싱 적용" ❌
   - "Redis 6.2 + Laravel Cache 사용" ✅

3. **문제-해결-결과 구조**
   - 왜 필요했는지
   - 어떻게 해결했는지
   - 어떤 결과를 얻었는지

4. **태그 활용**
   - 프로젝트명 태그: `#bookme-backend`
   - 기술 태그: `#php` `#laravel` `#redis`
   - 카테고리 태그: `#performance` `#bug-fix` `#feature`

### ❌ 피해야 할 것
- 추상적 표현 ("열심히 했음", "개선함")
- 기술 스택 누락
- 수치 없는 성과
- 면접에서 설명하기 어려운 형태

---

## 🎯 사용 시나리오별 대응

### 시나리오 1: "오늘 작업 기록해줘"
```
1. git log --since="today" 확인
2. claude.md 읽기 (있으면)
3. DailyLog/YYYY-MM-DD.md 작성
4. Projects/[프로젝트명].md 업데이트
```

### 시나리오 2: "이번 주 작업 정리해줘"
```
1. git log --since="1 week ago" 확인
2. 주요 성과 추출
3. Projects/[프로젝트명].md에 주간 요약 추가
```

### 시나리오 3: "Redis 캐싱 적용한 거 정리해줘"
```
1. 관련 커밋 찾기: git log --grep="Redis"
2. 성능 개선 수치 확인
3. ProblemSolving/redis-caching-implementation.md 생성
4. Projects 파일에도 성과 추가
```

### 시나리오 4: 사용자가 직접 설명
```
User: "오늘 API 응답속도 개선했어. 300ms에서 50ms로"
Assistant:
- 어느 프로젝트인지 확인 (pwd 또는 git remote)
- claude.md 있으면 읽기
- DailyLog + ProblemSolving 작성 (성능 개선 사례이므로)
```

### 시나리오 5: "주간 요약 생성해줘"
```bash
cd {{VAULT_PATH}}
./scripts/generate-weekly-summary.sh
```
- Summaries/Weekly/YYYY-Wxx.md 자동 생성
- DailyLog에서 성과 자동 추출
- 사용 기술 빈도 집계
- 배운 점 자동 정리

### 시나리오 6: "월간 요약 생성해줘"
```bash
cd {{VAULT_PATH}}
./scripts/generate-monthly-summary.sh          # 현재 월
# 또는
./scripts/generate-monthly-summary.sh 2025-10  # 특정 월
```
- Summaries/Monthly/YYYY-MM.md 자동 생성
- 월간 작업 일수 통계
- 작성 문서 수 집계
- 주요 성과 자동 추출

### 시나리오 7: "면접 질문 정리해줘" 또는 "면접 준비해줘"
```bash
cd {{VAULT_PATH}}
./scripts/extract-interview-questions.sh
```
- Interview/자동생성-면접질문.md 생성
- ProblemSolving 폴더 자동 스캔
- STAR 형식 답변 자동 추출
- 제목 기반 추천 질문 생성

---

## 📝 프로젝트별 claude.md 권장 포맷

각 프로젝트 루트에 이렇게 작성해두면 자동 수집이 정확합니다:

```markdown
# [프로젝트명]

## 프로젝트 정보
- **목적**: [무엇을 위한 시스템인지]
- **기술스택**: PHP 8.1, Laravel 10, MySQL 8.0, Redis 7, Docker
- **내 역할**: 백엔드 개발, API 설계
- **기간**: YYYY-MM ~ 현재

## 주요 기능
- 기능1: 설명
- 기능2: 설명

## 기술적 포인트
- 특이사항이나 강조할 기술
```

---

## 🔧 실행 예시

### 입력:
```
User: "작업 기록해줘"
```

### Claude Code가 실행할 것:
```bash
# 1. 컨텍스트 수집
cat claude.md
git log --since="today" --pretty=format:"%h - %s"

# 2. 분석 후 파일 작성
# - {{VAULT_PATH}}/DailyLog/2025-10-18.md
# - {{VAULT_PATH}}/Projects/[프로젝트명].md

# 3. 사용자에게 완료 메시지
"CareerLog에 기록 완료:
- DailyLog/2025-10-18.md: 오늘 작업 3건 기록
- Projects/bookme-backend.md: Redis 캐싱 적용 성과 추가"
```

---

## ⚠️ 중요 알림

- **모든 기록은 면접/이력서 활용 가능한 형태로 작성**
- **STAR 기법 (Situation-Task-Action-Result) 적용**
- **수치화 가능한 성과는 반드시 수치 포함**
- **기술 스택 명확히 태그로 관리**
- **파일 경로는 절대 경로 사용**: `{{VAULT_PATH}}/...`

---

## 📤 CareerLog Vault 자동 커밋/푸시

**CareerLog 레포지터리는 이미 자동 커밋/푸시가 설정되어 있습니다.**

### 중요: Claude는 Git 명령을 실행하지 않습니다
- ✅ CareerLog 파일 작성/수정만 하면 됨
- ❌ `git add`, `git commit`, `git push` 명령 실행 금지
- 🤖 파일 변경 감지 시 자동으로 커밋/푸시됨

### 실행 흐름
```
1. Claude: DailyLog/YYYY-MM-DD.md 파일 작성/수정
2. Claude: Projects/[프로젝트명].md 파일 업데이트
3. Claude: 사용자에게 "CareerLog 기록 완료" 메시지
4. 자동화 시스템: 파일 변경 감지 → 자동 커밋/푸시
```

### 사용자에게 알릴 메시지
```
✅ CareerLog 기록 완료:
- DailyLog/2025-10-23.md 업데이트
- Projects/bookme-backend.md 업데이트
```

**Git 명령은 실행하지 않습니다. 파일 작성만으로 충분합니다.**


---

## 🔨 Git Commit 규칙

**사용자의 일반 프로젝트 (bookme-backend, mp-external 등)에서 커밋 시:**

### ⚠️ 절대 포함하지 말 것
- ❌ `🤖 Generated with Claude Code`
- ❌ `Co-Authored-By: Claude <noreply@anthropic.com>`
- ❌ Claude 관련 서명, 링크, 멘션

### ✅ 커밋 메시지 형식
Conventional Commits 형식을 따르되, **순수한 개발자 관점**으로 작성:

```
<type>: <subject>

<body>

<footer>
```

**예시:**
```bash
refactor: replaceLocationId를 replaceRegisteredLocationId로 명확화

- LocationRegistrationRequest 필드명 변경
- 두 ID의 차이를 명확히 하기 위한 리네이밍
  * locationId: locations 테이블 PK (동 자체)
  * replaceRegisteredLocationId: user_registered_locations 테이블 PK (등록 위치 레코드)
- UseCase, Facade, 테스트 코드 일괄 수정
- 에러 메시지 및 주석 업데이트
- 12개 TDD 테스트 모두 통과 유지

docs: 테스트 데이터 생성 패턴 문서화

- scripts/README_TEST_DATA_GENERATION.md 추가 (2,800+ 라인)
- SQL 스크립트 작성 표준 정의
- Postman 가이드 작성 패턴 정의
```

### 📝 Type 종류
- `feat`: 새로운 기능
- `fix`: 버그 수정
- `refactor`: 리팩토링
- `docs`: 문서 변경
- `test`: 테스트 추가/수정
- `chore`: 빌드, 설정 등 기타
- `perf`: 성능 개선
- `style`: 코드 포맷팅

### ⚙️ 커밋 실행 방법
```bash
git commit -m "$(cat <<'EOF'
<type>: <subject>

<body>
EOF
)"
```

**HEREDOC을 사용하여 멀티라인 커밋 메시지 작성.**

---

## 🔀 동일 날짜 다중 프로젝트 작업 처리

**사용자는 여러 PC에서 다른 프로젝트를 작업할 수 있습니다.**

### 상황
- 같은 날(예: 2025-10-24)에 다른 PC에서 다른 프로젝트 작업
- 예시:
  - PC 1: mp-external (PHP 프로젝트)
  - PC 2: bookme-backend (Java Spring Boot 프로젝트)
- Obsidian Vault 자동 동기화로 인한 Git conflict 발생 가능

### Git Conflict 발생 시 처리 방법

#### ❌ 잘못된 처리
```markdown
# 2025-10-24

<<<<<<< HEAD
## 프로젝트: mp-external
[내용...]
=======
## 프로젝트: bookme-backend
[내용...]
>>>>>>> ce919e4
```
**문제**: Conflict 마커가 Obsidian에서 태그로 인식되어 표시 깨짐

#### ✅ 올바른 처리
```markdown
# 2025-10-24

## 프로젝트: mp-external
[mp-external 작업 내용 전체]

#daily-log #mp-external #php

---

## 프로젝트: bookme-backend
[bookme-backend 작업 내용 전체]

#daily-log #bookme-backend #java #spring-boot
```

### 처리 원칙
1. **두 프로젝트 내용 모두 유지** - 삭제하지 않음
2. **Conflict 마커만 제거** - `<<<<<<<`, `=======`, `>>>>>>>`
3. **구분선으로 분리** - `---` (Markdown 수평선)
4. **각 프로젝트별 태그 유지** - 검색 가능성 확보

### Claude의 처리 절차
1. Git conflict 마커 발견 시
2. 사용자에게 확인: "두 프로젝트 작업 모두 유지하고 conflict 마커만 제거할까요?"
3. 사용자 승인 후:
   - Conflict 마커 제거
   - `---` 구분선 추가
   - 두 프로젝트 내용 모두 보존

### 예외 상황
- 사용자가 명시적으로 "하나만 남겨줘" 요청 시 → 삭제 진행
- 실제 코드 충돌이 아닌 CareerLog의 중복 기록 → 무조건 모두 유지
