# CareerLog Template - 자동화된 커리어 관리 시스템

> **Obsidian + Claude Code + 자동화 스크립트**로 구축한 완전 자동화 커리어 로그
> 일일 작업 로그를 주간/월간 요약, 면접 준비 자료로 자동 변환

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux-lightgrey)
![Shell](https://img.shields.io/badge/shell-bash-green)
![Fork-Ready](https://img.shields.io/badge/Fork--Ready-92%25-brightgreen)

---

## 🎯 이 템플릿은?

개발자의 **일일 작업 기록을 체계적으로 관리**하고, **면접 준비 자료로 자동 변환**해주는 시스템입니다.

### 핵심 기능

- ✅ **완전 자동화 파이프라인**: DailyLog → Weekly → Monthly → Interview
- ✅ **Claude Code 통합**: 작업 세션을 트리거 키워드("작업 기록해줘")로 자동 기록
- ✅ **Obsidian 플러그인**: Dataview, Templater, Calendar
- ✅ **자동 스케줄러**: 주간/월간 요약 자동 생성 (cron)
- ✅ **샘플 데이터 13개**: Fork 후 즉시 사용법 이해

### 워크플로우

```
[매일] DailyLog 작성 (수동 or Claude 자동)
         ↓
[매주 일요일] 주간 요약 자동 생성
         ↓
[매월 말일] 월간 요약 자동 생성
         ↓
[면접 전] 면접 질문 자동 추출
         ↓
      면접 준비 완료! 🎉
```

---

## 🚀 빠른 시작 (5분)

### 1. Fork & Clone

```bash
# 이 레포를 Fork한 후
git clone https://github.com/<your-username>/CareerLog-Template.git
cd CareerLog-Template
```

### 2. 자동 설치

```bash
./setup.sh
```

`setup.sh`가 자동으로:
- ✅ 환경 감지 및 .env 생성
- ✅ 스크립트 권한 부여
- ✅ Claude Code 설정 (선택)
- ✅ 샘플 데이터 생성 (선택)

### 3. Obsidian 설정

1. Obsidian 실행 → **Open folder as vault** → 폴더 선택
2. Community plugins 활성화
3. 필수 플러그인 설치: **Dataview**, **Templater**

### 4. 자동 스케줄러 설정 (선택)

```bash
./scripts/setup-scheduler.sh
```

주간/월간 요약을 자동으로 생성합니다.

---

## 📁 폴더 구조

```
CareerLog-Template/
├── setup.sh                 # 자동 설치 스크립트
├── QUICKSTART.md            # 3분 빠른 시작 가이드
│
├── DailyLog/                # 일일 작업 기록
│   └── .examples/           # 샘플 5개 (Java, PHP, Python 등)
│
├── Projects/                # 프로젝트별 성과
│   └── .examples/           # 샘플 3개
│
├── ProblemSolving/          # 문제 해결 사례 (STAR 형식)
│   └── .examples/           # 샘플 3개
│
├── Summaries/               # 자동 생성 요약
│   ├── Weekly/              # 주간 요약
│   ├── Monthly/             # 월간 요약
│   └── .examples/           # 샘플 2개
│
├── Interview/               # 면접 준비 자료
├── TechStack/               # 기술별 경험 정리
├── _Templates/              # Obsidian 템플릿
│
├── scripts/                 # 자동화 스크립트
│   ├── generate-weekly-summary.sh
│   ├── generate-monthly-summary.sh
│   ├── extract-interview-questions.sh
│   ├── setup-scheduler.sh   # 자동 스케줄러 설정
│   └── validate-setup.sh    # 설치 검증
│
├── .claude/                 # Claude Code 설정
│   └── CLAUDE-template.md   # 환경 독립적 템플릿
│
└── docs/                    # 상세 문서
    ├── SETUP.md             # 상세 설정 가이드
    ├── TROUBLESHOOTING.md   # 문제 해결 FAQ
    └── IMPROVEMENT_ROADMAP.md
```

---

## 📝 사용법

### 일일 기록 (DailyLog)

```markdown
# DailyLog/2025-11-25.md

## 프로젝트: MyProject

### 오늘 한 일
- API 성능 최적화
- Redis 캐싱 적용

### 성과
- 🚀 API 응답 300ms → 50ms (83% 개선)

### 사용 기술
- Java, Spring Boot, Redis

#daily-log #myproject #java #redis
```

### Claude Code로 자동 기록

다른 프로젝트에서 작업 후:
```
"작업 기록해줘"
```
→ Claude가 git log 분석 후 DailyLog 자동 작성

### 자동화 스크립트

```bash
# 주간 요약 생성
./scripts/generate-weekly-summary.sh

# 월간 요약 생성
./scripts/generate-monthly-summary.sh

# 면접 질문 추출
./scripts/extract-interview-questions.sh
```

---

## 🔧 주요 기능

### 1. 설치 검증
```bash
./scripts/validate-setup.sh
```
30개 이상 항목 자동 검증

### 2. 자동 스케줄러
```bash
./scripts/setup-scheduler.sh
```
- 매주 일요일 21:00 → 주간 요약 자동 생성
- 매월 말일 21:00 → 월간 요약 자동 생성

### 3. 샘플 데이터
```bash
./scripts/generate-sample-data.sh
```
13개 샘플로 사용법 즉시 이해

---

## 📚 문서

| 문서 | 설명 |
|------|------|
| [QUICKSTART.md](QUICKSTART.md) | 3분 빠른 시작 |
| [docs/SETUP.md](docs/SETUP.md) | 상세 설정 가이드 |
| [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) | 문제 해결 FAQ |
| [scripts/README.md](scripts/README.md) | 스크립트 사용법 |

---

## 🎯 STAR 기법

ProblemSolving 폴더는 **STAR 형식**으로 작성합니다:

- **S**ituation: 어떤 상황이었는지
- **T**ask: 해결해야 할 과제
- **A**ction: 어떻게 해결했는지
- **R**esult: 구체적 성과 (수치 포함)

면접 시 바로 활용 가능한 형태로 정리됩니다.

---

## 📊 성과 지표

이 템플릿 사용 시:

| 항목 | Before | After |
|------|--------|-------|
| 설치 시간 | 30분+ | 5분 |
| 주간 정리 | 1시간 | 자동 (0분) |
| 면접 준비 | 3시간 | 30분 |

---

## 🤝 기여

버그 리포트, 기능 제안, PR 환영합니다!

1. Fork
2. Feature branch 생성 (`git checkout -b feature/amazing`)
3. Commit (`git commit -m 'Add amazing feature'`)
4. Push (`git push origin feature/amazing`)
5. Pull Request

---

## 📄 License

MIT License - 자유롭게 사용, 수정, 배포 가능합니다.

---

## ⭐ Star & Fork

유용하셨다면 **Star**와 **Fork** 부탁드립니다!

**Happy Career Logging! 🚀**
