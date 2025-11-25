# 🚀 3분 빠른 시작

> Fork 후 5분 내 CareerLog 사용 시작!

---

## Step 1: 클론 및 자동 설치 (1분)

```bash
git clone <your-forked-repo-url>
cd CareerLog
./setup.sh
```

**setup.sh가 자동으로:**
- ✅ 환경 감지 (OS, 경로)
- ✅ .env 파일 생성
- ✅ 스크립트 실행 권한 부여
- ✅ Claude Code 설정 (선택)
- ✅ 샘플 데이터 생성 (선택)

---

## Step 2: Obsidian에서 Vault 열기 (30초)

1. Obsidian 실행
2. **Open folder as vault** 클릭
3. `CareerLog` 폴더 선택

---

## Step 3: 필수 플러그인 설치 (2분)

Obsidian 내에서:

### 1. Community plugins 활성화
`Settings` (⚙️) → `Community plugins` → `Turn on community plugins`

### 2. Dataview 설치
- `Browse` → "Dataview" 검색 → `Install` → `Enable`
- Settings → Dataview:
  - ✅ Enable JavaScript Queries: ON
  - ✅ Enable Inline Queries: ON

### 3. Templater 설치
- `Browse` → "Templater" 검색 → `Install` → `Enable`
- Settings → Templater:
  - Template folder location: `_Templates`
  - ✅ Trigger Templater on new file creation: ON

### 4. Calendar 설치 (선택)
- `Browse` → "Calendar" 검색 → `Install` → `Enable`
- Daily note folder: `DailyLog`

---

## Step 4: 샘플 데이터 확인 (1분)

Obsidian에서 다음 폴더 확인:

```
DailyLog/.examples/          ← 일일 작업 로그 예제 5개
Projects/.examples/          ← 프로젝트 문서 예제 3개
ProblemSolving/.examples/    ← 문제 해결 사례 예제 3개
Summaries/.examples/         ← 주간/월간 요약 예제 2개
```

**샘플이 없다면?**
```bash
./scripts/generate-sample-data.sh
```

---

## Step 5: 첫 작업 기록 (1분)

### 방법 1: Templater 사용 (권장)

1. `DailyLog/` 폴더에서 새 파일 생성
2. 파일명: `YYYY-MM-DD.md` (예: `2025-11-17.md`)
3. `Alt + E` (또는 Command Palette에서 "Templater: Insert Template")
4. `daily-log` 템플릿 선택
5. 프롬프트에 따라 입력

### 방법 2: 수동 작성

`DailyLog/2025-11-17.md` 파일 생성:

```markdown
---
created: 2025-11-17
tags: [daily-log, your-project, your-tech]
---
# 2025-11-17

## 프로젝트: [프로젝트명]

### 오늘 한 일
- 작업 내용 1
- 작업 내용 2

### 사용 기술
- 기술 1
- 기술 2

### 성과/배운 점
- 구체적 수치 포함
- 배운 점

### 다음 할 일
- TODO 항목

#daily-log #your-project #your-tech
```

---

## 🎉 완료! 이제 사용할 준비 완료

---

## 📅 일상 사용법

### 매일 (5-10분)
DailyLog 작성:
```bash
# Obsidian에서
DailyLog/YYYY-MM-DD.md 생성
Alt+E → daily-log 템플릿 선택
```

### 주말 (15분)
주간 요약 생성:
```bash
./scripts/generate-weekly-summary.sh
# Summaries/Weekly/YYYY-Wxx.md 확인 및 보완
```

### 월말 (30분)
월간 요약 생성:
```bash
./scripts/generate-monthly-summary.sh
# Summaries/Monthly/YYYY-MM.md 확인 및 보완
```

### 면접 2주 전 (1시간)
면접 질문 자동 생성:
```bash
./scripts/extract-interview-questions.sh
# Interview/자동생성-면접질문.md 확인
```

---

## 🔧 Claude Code 자동 정리 (선택)

Claude Code를 사용하면 작업 세션을 자동으로 CareerLog에 정리할 수 있습니다.

### 설정
```bash
# setup.sh 실행 시 선택했다면 이미 설정됨
# 수동 설정:
cd .claude
./deploy-personal.sh      # 개인 노트북
# 또는
./deploy-company.sh       # 회사 개발서버
```

### 사용법
작업 후 Claude Code에서:
```
세션 정리하자
```

Claude Code가 자동으로:
- ✅ 작업 내용 분석
- ✅ DailyLog/YYYY-MM-DD.md 생성/업데이트
- ✅ 프로젝트 태그 추가
- ✅ 기술 태그 추가

---

## 📚 더 알아보기

- **README.md**: 전체 시스템 개요
- **docs/SETUP.md**: 상세 설정 가이드
- **docs/IMPROVEMENT_ROADMAP.md**: 개선 로드맵 (기여자용)
- **scripts/README.md**: 스크립트 상세 설명
- **.claude/README.md**: Claude Code 설정 가이드

---

## 🐛 문제 해결

### 스크립트 실행 안 됨
```bash
chmod +x setup.sh
chmod +x scripts/*.sh
```

### .env 파일 없음
```bash
cd scripts
cp .env.example .env
# VAULT_DIR 경로 확인 및 수정
```

### Obsidian 플러그인 작동 안 함
- Settings → Community plugins → 활성화 확인
- Dataview: JavaScript Queries ON 확인
- Templater: Template folder `_Templates` 확인

### 샘플 데이터 없음
```bash
./scripts/generate-sample-data.sh
```

---

## 💬 피드백 & 기여

- 이슈: [GitHub Issues](https://github.com/your-repo/CareerLog/issues)
- 기여: [CONTRIBUTING.md](./CONTRIBUTING.md) (작성 예정)
- 문의: [Discussions](https://github.com/your-repo/CareerLog/discussions)

---

**Happy Career Logging! 🚀**

#quickstart #setup #guide
