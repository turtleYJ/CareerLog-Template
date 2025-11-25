# Obsidian 자동 정리 가이드

> 이 파일을 ~/.claude/CLAUDE.md에 복사하여 사용하세요.

## 📍 Career Log Vault 경로

### 회사 개발서버 (Linux)
```
/home/y1/repository/career-log
```

### 회사 office-local (macOS)
```
/Users/dev1/Desktop/Repository/career-log
```

### 개인 노트북 (macOS)
```
~/Desktop/repository/CareerLog
```

---

## 🤖 자동 정리 트리거 키워드

다음 표현을 사용하면 자동으로 obsidian에 정리:
- "세션 정리하자"
- "obsidian에 정리해줘"
- "오늘 작업 기록해줘"
- "career log에 저장해줘"
- "문제 해결 사례 정리해줘"
- "프로젝트 성과 추가해줘"

---

## 📋 정리 형식 가이드

### 1. DailyLog 작성 (일일 작업 로그)

**트리거**: "오늘 작업 기록해줘", "세션 정리하자"

**파일 위치**: `DailyLog/YYYY-MM-DD.md`

**작성 템플릿**:
```markdown
# YYYY-MM-DD

## 프로젝트: [현재 프로젝트명]

### 작업 내용
- **[주요 작업 1]**
  - [상세 내용]
  - [구현 사항]

### 사용 기술
- **Backend**: [예: Java 17, Spring Boot 3.x]
- **Database**: [예: PostgreSQL 15]
- **Tools**: [예: Git, Docker]

### 성과/배운 점

#### 1. [성과 제목]
- **성과**: [무엇을 달성했는가]
- **기술**: [어떤 기술을 사용했는가]
- **결과**: [정량적 결과]

### 다음 할 일
- [ ] [작업 1]

#daily-log #[프로젝트태그] #[기술태그]
```

**자동 추가 정보**:
- 날짜 (자동)
- 프로젝트명 (현재 디렉토리 기반)
- 기술 스택 (파일 확장자 기반)

---

### 2. ProblemSolving 작성 (문제 해결 사례)

**트리거**: "문제 해결 사례 정리해줘", "STAR 형식으로 정리해줘"

**파일 위치**: `ProblemSolving/[문제-제목-kebab-case].md`

**작성 템플릿**: `_Templates/problem-solving.md` 참조

**필수 포함**:
- STAR 형식 (Situation, Task, Action, Result)
- 정량적 결과
- 기술 스택
- 관련 프로젝트 링크

---

### 3. Projects 업데이트 (프로젝트 성과 추가)

**트리거**: "프로젝트 성과 추가해줘", "주요 성과 기록해줘"

**파일 위치**: `Projects/[프로젝트명].md`

**업데이트 방식**: 기존 파일의 "주요 성과" 섹션에 추가

**추가 형식**:
```markdown
### YYYY-MM-DD: [성과 제목]
- **내용**: [무엇을 했는가]
- **기술**: [사용한 기술]
- **결과**: [정량적 결과]
```

---

## 🏷️ 프로젝트별 태그 매핑

| 프로젝트 경로 | 프로젝트 태그 | 기술 태그 |
|--------------|-------------|---------|
| `/home/revision/mp-external-api/` | #mp-external-api | #slim #php #api-gateway |
| `/home/revision/gw-member/` | #gw-member | #codeigniter #php #mysql |
| `/home/revision/wm60/` | #wm60 | #codeigniter3 #php #sqlite |
| `*/bookme-backend/` | #bookme-backend | #java #spring-boot #postgresql |

**자동 감지 규칙**:
- 현재 작업 디렉토리 경로에서 프로젝트명 추출
- Git 루트 디렉토리명 사용

---

## 🎨 기술 스택 자동 감지

세션에서 편집한 파일 확장자 기반:

| 확장자 | 태그 |
|--------|------|
| `.java` | #java #spring-boot |
| `.php` | #php |
| `.js`, `.ts` | #javascript #typescript |
| `.py` | #python |
| `.sql` | #postgresql #mysql |
| `.sh` | #bash |
| `.yml`, `.yaml` | #docker |

**추가 감지**:
- `pom.xml` → #java #maven
- `composer.json` → #php #composer
- `package.json` → #nodejs #npm

---

## 📌 작성 규칙

### 필수 포함 사항

1. **정량적 성과** (숫자로 증명)
   - ✅ "150+ 테스트 작성"
   - ✅ "850+ 라인 코드 정리"
   - ✅ "100% 테스트 통과율"
   - ❌ "많은 테스트 작성"

2. **구체적인 기술 스택**
   - ✅ "Java 17, Spring Boot 3.x, PostgreSQL 15"
   - ❌ "Java, Spring, DB"

3. **STAR 형식** (문제 해결 사례)
   - Situation: 구체적인 상황
   - Task: 해결해야 할 과제
   - Action: 실제로 취한 행동
   - Result: 정량적 결과

4. **관련 문서 링크**
   - `[[Projects/프로젝트명]]`
   - `[[DailyLog/YYYY-MM-DD]]`

### 자동 생성 항목
- ✅ 날짜: `YYYY-MM-DD`
- ✅ 프로젝트명: Git 루트 디렉토리
- ✅ 태그: 프로젝트 + 기술
- ✅ 관련 문서 링크

---

## 🚨 정리 전후 체크리스트

### 정리 전 확인
- [ ] vault 경로가 올바른가?
- [ ] 오늘 날짜 DailyLog 파일이 이미 존재하는가?
- [ ] 프로젝트명을 올바르게 감지했는가?

### 정리 후 확인
- [ ] 파일 생성/업데이트 완료
- [ ] 태그 자동 추가 완료
- [ ] 관련 문서 링크 생성 완료
- [ ] 사용자에게 파일 경로 알림

### 정리 후 필수 작업: Git 커밋 & 푸시

**중요**: Career Log 정리 후 **반드시 Git 커밋 및 푸시**를 수행해야 합니다.

**이유**:
- 현재 프로젝트 컨텍스트에서 작업 내용이 있으므로 바로 커밋하는 것이 효율적
- Career Log vault는 Git으로 관리되므로 즉시 동기화 필요
- 회사 개발서버 ↔ 개인 노트북 간 동기화 보장

**자동 수행 절차**:
1. DailyLog/ProblemSolving/Projects 파일 생성/업데이트
2. Git 상태 확인
3. 변경사항 add
4. 커밋 메시지 자동 생성
5. 푸시

**커밋 메시지 형식**:
```bash
# DailyLog 작성 시
docs: Update career log: YYYY-MM-DD

# ProblemSolving 작성 시
docs: Add problem solving case: [문제 제목]

# Projects 업데이트 시
docs: Update project: [프로젝트명]
```

**Bash 명령어 예시**:
```bash
cd /home/y1/repository/career-log
git add DailyLog/2025-10-22.md
git commit -m "docs: Update career log: 2025-10-22

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>"
git push
```

### 알림 형식
```
✅ Obsidian Career Log에 정리 완료!

📂 파일: DailyLog/2025-10-21.md
📝 프로젝트: mp-external-api
🏷️ 태그: #mp-external-api #slim #php

🔄 Git 커밋 및 푸시 완료!
   커밋: abc1234 - docs: Update career log: 2025-10-21
   → GitHub 동기화 완료
```

---

## 💡 고급 기능 (선택)

### A. 자동 통계 업데이트
DailyLog 작성 시 Dashboard 자동 업데이트 고려:
- `00-Dashboard/Achievements.md`
- `00-Dashboard/Timeline.md`

### B. Git 커밋 정보 포함
최근 커밋 정보 자동 추가:
```markdown
### Git 커밋 정보
- 커밋: abc1234 - feat: Add new feature
- 변경: 5 files changed, 150 insertions(+), 20 deletions(-)
```

### C. 주간 요약 자동 제안
금요일/일요일 세션 정리 시:
```
💡 이번 주 DailyLog가 5개입니다. 주간 요약을 생성할까요?
명령어: ./scripts/generate-weekly-summary.sh
```

---

**마지막 업데이트**: 2025-10-21
**작성**: Claude Code 자동 정리 시스템
