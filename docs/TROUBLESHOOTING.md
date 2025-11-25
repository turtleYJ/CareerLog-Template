# CareerLog 문제 해결 가이드

> **오류가 발생했나요? 이 가이드에서 해결 방법을 찾아보세요.**

---

## 📋 목차

1. [설치 관련 문제](#1-설치-관련-문제)
2. [스크립트 실행 오류](#2-스크립트-실행-오류)
3. [Obsidian 관련 문제](#3-obsidian-관련-문제)
4. [Claude Code 관련 문제](#4-claude-code-관련-문제)
5. [Git 관련 문제](#5-git-관련-문제)
6. [자주 묻는 질문 (FAQ)](#6-자주-묻는-질문-faq)

---

## 1. 설치 관련 문제

### ❌ 문제: `setup.sh` 실행 시 "Permission denied"

**증상**:
```bash
$ ./setup.sh
bash: ./setup.sh: Permission denied
```

**원인**: 실행 권한이 없음

**해결**:
```bash
chmod +x setup.sh
./setup.sh
```

---

### ❌ 문제: `.env` 파일 생성 실패

**증상**:
```
❌ 오류: scripts/.env 파일을 찾을 수 없습니다.
```

**원인**: `setup.sh` 실행 안됨 또는 실패

**해결**:
```bash
# 수동 .env 생성
echo 'VAULT_DIR="/Users/your-username/path/to/CareerLog"' > scripts/.env

# 또는 setup.sh 재실행
./setup.sh
```

**확인**:
```bash
cat scripts/.env
# 출력: VAULT_DIR="/your/path/to/CareerLog"
```

---

### ❌ 문제: 설치 검증 실패

**증상**:
```bash
$ ./scripts/validate-setup.sh
✗ 일부 필수 항목 실패
```

**해결 순서**:
1. 오류 메시지 확인 (어떤 항목이 실패했는지)
2. 해당 항목 수정
3. 재검증

**예시**:
```bash
# 1. 검증 실행
./scripts/validate-setup.sh

# 2. 오류 확인
# ✗ README.md - 파일 없음
# ✗ scripts/.env - 파일 없음

# 3. 해결
./setup.sh  # 재설치

# 4. 재검증
./scripts/validate-setup.sh
```

---

## 2. 스크립트 실행 오류

### ❌ 문제: `generate-weekly-summary.sh` 실행 시 "command not found"

**증상**:
```bash
$ ./scripts/generate-weekly-summary.sh
bash: ./scripts/generate-weekly-summary.sh: No such file or directory
```

**원인**: 경로가 잘못됨

**해결**:
```bash
# CareerLog 루트 디렉토리에서 실행
cd /path/to/CareerLog
./scripts/generate-weekly-summary.sh

# 또는 절대 경로 사용
/full/path/to/CareerLog/scripts/generate-weekly-summary.sh
```

---

### ❌ 문제: 스크립트 실행 시 "config.sh not found"

**증상**:
```
❌ 오류: config.sh 파일을 찾을 수 없습니다.
위치: /path/to/scripts/config.sh
해결: CareerLog 루트 디렉토리에서 실행하세요.
```

**원인**: 잘못된 위치에서 실행

**해결**:
```bash
# 현재 위치 확인
pwd
# /some/wrong/path

# CareerLog 루트로 이동
cd /Users/your-username/Desktop/Repository/CareerLog

# 다시 실행
./scripts/generate-weekly-summary.sh
```

---

### ❌ 문제: 주간 요약 생성 시 DailyLog가 없다고 나옴

**증상**:
```
❌ 오류: DailyLog 디렉토리를 찾을 수 없습니다.
```

**원인**: `scripts/.env`의 `VAULT_DIR` 경로가 잘못됨

**해결**:
```bash
# 1. .env 확인
cat scripts/.env
# VAULT_DIR="/wrong/path"

# 2. 올바른 경로로 수정
nano scripts/.env
# VAULT_DIR="/Users/your-username/Desktop/Repository/CareerLog"

# 3. 저장 후 재실행
./scripts/generate-weekly-summary.sh
```

---

### ❌ 문제: 면접 질문 추출 시 ProblemSolving 파일이 없음

**증상**:
```
💼 면접 질문 자동 생성
📊 총 0개 사례에서 질문 추출
```

**원인**: ProblemSolving 폴더에 실제 파일이 없음

**해결**:
```bash
# 1. 샘플 데이터 생성
./scripts/generate-sample-data.sh

# 2. 또는 실제 ProblemSolving 파일 작성
# ProblemSolving/my-problem.md 생성

# 3. 재실행
./scripts/extract-interview-questions.sh
```

---

## 3. Obsidian 관련 문제

### ❌ 문제: Obsidian에서 Vault 열기 실패

**증상**: "This folder is not a valid vault"

**원인**: 잘못된 폴더 선택

**해결**:
```
1. Obsidian 실행
2. "Open folder as vault" 선택
3. CareerLog 폴더 선택 (setup.sh 실행한 위치)
4. "Trust author and enable plugins" 클릭
```

---

### ❌ 문제: Dataview 쿼리가 작동하지 않음

**증상**: Dashboard에서 DailyLog 목록이 안 보임

**원인**: Dataview 플러그인 미설치 또는 비활성화

**해결**:
```
1. Obsidian Settings (⚙️) → Community plugins
2. "Browse" 클릭 → "Dataview" 검색
3. Install → Enable
4. Settings → Dataview
   - Enable JavaScript Queries: ON
   - Enable Inline Queries: ON
5. Obsidian 재시작
```

**확인**:
```markdown
# 아무 노트에서 테스트
```dataview
TABLE file.ctime as Created
FROM ""
LIMIT 5
```
```

---

### ❌ 문제: Templater 템플릿이 실행되지 않음

**증상**: `Alt+E` 눌러도 아무 일도 안 일어남

**원인**: Templater 플러그인 설정 오류

**해결**:
```
1. Settings → Templater
2. Template folder location: "_Templates"로 설정
3. Trigger Templater on new file creation: OFF
4. Hotkey 확인:
   - "Insert Template" → Alt+E (macOS: Option+E)
5. Obsidian 재시작
```

---

### ❌ 문제: Calendar 플러그인에서 DailyLog가 생성 안됨

**증상**: Calendar에서 날짜 클릭 시 새 파일이 안 만들어짐

**원인**: Daily notes 설정 오류

**해결**:
```
1. Settings → Daily notes
   - Date format: YYYY-MM-DD
   - New file location: DailyLog
   - Template file location: _Templates/daily-log.md (있으면)
2. Calendar 플러그인 설정
   - Settings → Calendar
   - Start week on Monday (선택)
```

---

## 4. Claude Code 관련 문제

### ❌ 문제: "작업 기록해줘" 트리거가 작동하지 않음

**증상**: Claude Code에서 반응 없음

**원인**: Claude 설정 파일 배포 안됨

**해결**:
```bash
# 1. 환경 확인
cat ~/.claude/CLAUDE.md | head -20

# 2. 파일 없으면 배포
cd /path/to/CareerLog/.claude
./deploy-personal.sh  # 환경에 맞게 선택

# 3. 확인
cat ~/.claude/CLAUDE.md | grep "CareerLog"
# 출력: /Users/your-username/.../CareerLog
```

---

### ❌ 문제: CareerLog 경로가 잘못 설정됨

**증상**: Claude Code가 다른 경로에 파일 생성

**원인**: ~/.claude/CLAUDE.md의 경로가 잘못됨

**해결**:
```bash
# 1. 현재 설정 확인
grep "VAULT_PATH" ~/.claude/CLAUDE.md | head -5

# 2. 잘못된 경로 발견 시 재배포
cd /correct/path/to/CareerLog/.claude
./deploy-personal.sh

# 3. 확인
grep "/Users" ~/.claude/CLAUDE.md | head -1
```

---

### ❌ 문제: Claude Code에서 Git 커밋이 안됨

**증상**: DailyLog 작성 후 Git 커밋/푸시 안됨

**원인**: Claude Code가 Git 명령 실행하지 않도록 설정됨 (의도된 동작)

**해결**:
```
이것은 정상입니다!

CareerLog는 auto-sync.sh 스크립트가 자동으로 커밋/푸시합니다.
Claude Code는 파일 작성만 하고, Git은 자동화 스크립트가 처리합니다.

확인:
1. DailyLog 파일이 생성되었는지 확인
2. auto-sync.sh가 실행 중인지 확인
3. Git 상태 확인: git status
```

---

## 5. Git 관련 문제

### ❌ 문제: Git conflict 발생 (같은 날짜 다중 작업)

**증상**:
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

**원인**: 다른 PC에서 같은 날짜에 작업

**해결**:
```markdown
# Conflict 마커 제거하고 두 프로젝트 모두 유지

# 2025-10-24

## 프로젝트: mp-external
[mp-external 작업 내용 전체]

#daily-log #mp-external #php

---

## 프로젝트: bookme-backend
[bookme-backend 작업 내용 전체]

#daily-log #bookme-backend #java #spring-boot
```

**주의**: 두 프로젝트 내용 모두 유지하세요!

---

### ❌ 문제: `.gitignore`에서 샘플 파일이 무시됨

**증상**: 샘플 파일이 Git에 추가 안됨

**원인**: `.gitignore` 설정 오류

**해결**:
```bash
# .gitignore 확인
cat .gitignore | grep examples

# 올바른 설정:
# DailyLog/*
# !DailyLog/.examples/

# 샘플 파일 강제 추가
git add -f DailyLog/.examples/*.md

# 커밋
git commit -m "docs: Add sample files"
```

---

## 6. 자주 묻는 질문 (FAQ)

### Q1: CareerLog를 여러 PC에서 사용할 수 있나요?

**A**: 네, 가능합니다!

```bash
# PC 1 (macOS)
git clone <your-fork-url>
cd CareerLog
./setup.sh
# 환경 선택: 1) 개인 노트북

# PC 2 (Linux)
git clone <your-fork-url>
cd career-log
./setup.sh
# 환경 선택: 2) 회사 개발서버

# PC 3 (macOS)
git clone <your-fork-url>
cd career-log
./setup.sh
# 환경 선택: 3) 회사 office-local
```

각 PC에서 `./setup.sh` 실행 시 환경에 맞게 설정됩니다.

---

### Q2: 샘플 데이터를 삭제해도 되나요?

**A**: 네, 삭제해도 됩니다.

```bash
# .examples 폴더 전체 삭제
rm -rf DailyLog/.examples
rm -rf Projects/.examples
rm -rf ProblemSolving/.examples
rm -rf Summaries/.examples

# Git에서도 삭제
git rm -r DailyLog/.examples
git commit -m "chore: Remove sample data"
```

단, `.examples/README.md`는 남겨두는 것을 권장합니다.

---

### Q3: DailyLog 파일명을 다른 형식으로 바꿀 수 있나요?

**A**: 가능하지만 스크립트 수정 필요

```bash
# 현재 형식: YYYY-MM-DD.md
# 원하는 형식: YYYY_MM_DD.md

# 수정 필요한 파일:
# 1. scripts/generate-weekly-summary.sh
#    - line 79: if [ -f "$DAILY_LOG_DIR/${CURRENT_DATE}.md" ]
#    →  if [ -f "$DAILY_LOG_DIR/${CURRENT_DATE//-/_}.md" ]

# 2. scripts/generate-monthly-summary.sh
#    - line 89: for LOG_FILE in $(find "$DAILY_LOG_DIR" -name "${TARGET_MONTH}-*.md" ...)
#    →  find 패턴 수정

# 3. Obsidian Daily notes 설정
#    - Date format: YYYY_MM_DD
```

**권장**: 기본 형식(YYYY-MM-DD) 유지

---

### Q4: 주간/월간 요약을 자동으로 실행할 수 있나요?

**A**: 네, cron job으로 자동화 가능

```bash
# crontab 편집
crontab -e

# 매주 일요일 오후 11시에 주간 요약
0 23 * * 0 /path/to/CareerLog/scripts/generate-weekly-summary.sh

# 매월 말일 오후 11시에 월간 요약
0 23 28-31 * * [ $(date -d tomorrow +\%d) -eq 1 ] && /path/to/CareerLog/scripts/generate-monthly-summary.sh

# 로그 확인
tail -f /var/log/syslog | grep generate
```

---

### Q5: Obsidian 없이 사용할 수 있나요?

**A**: 네, Markdown 편집기로도 가능

```
CareerLog는 순수 Markdown 파일입니다.

대체 에디터:
- VSCode + Markdown Preview Enhanced
- Typora
- MarkText
- vim + markdown-preview.nvim

단, Dataview 쿼리는 작동하지 않습니다.
대신 스크립트로 요약 생성하세요:
- ./scripts/generate-weekly-summary.sh
- ./scripts/generate-monthly-summary.sh
```

---

### Q6: 다른 사람과 공유하고 싶어요

**A**: GitHub Private Repository 사용 권장

```bash
# 1. GitHub에서 Private Repository 생성

# 2. 원격 저장소 추가
git remote add origin https://github.com/your-username/CareerLog.git

# 3. 푸시
git push -u origin main

# 4. 협업자 초대
# GitHub → Settings → Collaborators → Add people

# 주의: 개인 정보 포함 가능하므로 Public은 피하세요
```

---

### Q7: 특정 기술 스택만 필터링하고 싶어요

**A**: Obsidian Dataview 쿼리 활용

```markdown
# Java 관련 DailyLog만 보기
```dataview
TABLE file.ctime as Created
FROM "DailyLog"
WHERE contains(tags, "java")
SORT file.ctime DESC
LIMIT 10
```

# 성능 개선 관련 문서만 보기
```dataview
TABLE file.ctime as Created
FROM "ProblemSolving"
WHERE contains(tags, "performance")
SORT file.ctime DESC
```
```

---

### Q8: 스크립트 실행 속도가 느려요

**A**: 대량 파일 처리 시 정상

```bash
# DailyLog 파일이 100개 이상이면 느릴 수 있음

# 속도 개선 방법:
# 1. 오래된 DailyLog 아카이브
mkdir DailyLog/archive
mv DailyLog/2024-*.md DailyLog/archive/

# 2. 스크립트에서 제외
# scripts/generate-weekly-summary.sh 수정
# find "$DAILY_LOG_DIR" -name "*.md" ! -path "*/archive/*"

# 3. SSD 사용 (HDD는 느림)
```

---

## 🆘 여전히 해결되지 않나요?

### 진단 체크리스트

```bash
# 1. 설치 검증
./scripts/validate-setup.sh

# 2. 환경 확인
echo "VAULT_DIR: $(cat scripts/.env)"
echo "OS: $(uname -s)"
echo "Shell: $SHELL"

# 3. Git 상태
git status
git log --oneline -5

# 4. 파일 권한
ls -la scripts/*.sh

# 5. Obsidian 플러그인
ls -la .obsidian/plugins/
```

### 문제 리포트 작성

다음 정보를 포함하여 GitHub Issue 등록:

```
# 문제 설명
[무엇을 하려고 했는지]

# 증상
[오류 메시지 또는 스크린샷]

# 환경
- OS: macOS 14.0 / Ubuntu 22.04 / etc
- Shell: bash 5.1 / zsh 5.8
- Obsidian: v1.4.16
- CareerLog version: [git log --oneline -1]

# 재현 방법
1. ...
2. ...
3. ...

# 시도한 해결 방법
- ...
- ...
```

---

**Last Updated**: 2025-11-21
**문서 버전**: 1.0
