# Claude Code 설정 파일 배포 가이드

이 디렉토리에는 **환경별 Claude Code 설정 파일**이 포함되어 있습니다.

---

## 📁 파일 구조

```
.claude/
├── CLAUDE-template.md           # 🆕 템플릿 파일 ({{VAULT_PATH}} 플레이스홀더)
├── CLAUDE-personal.md           # [Deprecated] 개인 노트북용 (macOS)
├── CLAUDE-company.md            # [Deprecated] 회사 개발서버용 (Linux)
├── CLAUDE-office-local.md       # [Deprecated] 회사 office-local용 (macOS)
├── obsidian-auto-log-guide.md  # 공통 (환경 독립적)
├── deploy-personal.sh           # 개인 노트북 배포 스크립트
├── deploy-company.sh            # 회사 개발서버 배포 스크립트
├── deploy-office-local.sh       # 회사 office-local 배포 스크립트
└── README.md                    # 이 파일
```

**Note**: `CLAUDE-template.md`를 사용하면 모든 환경에서 동일한 파일을 사용하고 `{{VAULT_PATH}}`만 치환됩니다. 기존 CLAUDE-*.md 파일들은 호환성을 위해 유지되지만, 새로운 설치는 템플릿을 사용하는 것을 권장합니다.

---

## 🚀 빠른 배포

### 개인 노트북 (macOS)

```bash
cd ~/Desktop/Repository/CareerLog/.claude
./deploy-personal.sh
```

**배포 내용**:
- `CLAUDE-personal.md` → `~/.claude/CLAUDE.md`
- `obsidian-auto-log-guide.md` → `~/.claude/obsidian-auto-log-guide.md`
- Vault 경로: `/Users/tutleJ/Desktop/Repository/CareerLog`

### 회사 개발서버 (Linux)

```bash
cd /home/y1/repository/career-log/.claude
./deploy-company.sh
```

**배포 내용**:
- `CLAUDE-company.md` → `~/.claude/CLAUDE.md`
- `obsidian-auto-log-guide.md` → `~/.claude/obsidian-auto-log-guide.md`
- Vault 경로: `/home/y1/repository/career-log`

### 회사 office-local (macOS)

```bash
cd /Users/dev1/Desktop/Repository/career-log/.claude
./deploy-office-local.sh
```

**배포 내용**:
- `CLAUDE-office-local.md` → `~/.claude/CLAUDE.md`
- `obsidian-auto-log-guide.md` → `~/.claude/obsidian-auto-log-guide.md`
- Vault 경로: `/Users/dev1/Desktop/Repository/career-log`

---

## 📝 환경별 차이점

| 항목 | 개인 노트북 | 회사 개발서버 | 회사 office-local |
|------|------------|--------------|------------------|
| **설정 파일** | CLAUDE-personal.md | CLAUDE-company.md | CLAUDE-office-local.md |
| **OS** | macOS | Linux | macOS |
| **Vault 경로** | `/Users/tutleJ/Desktop/Repository/CareerLog` | `/home/y1/repository/career-log` | `/Users/dev1/Desktop/Repository/career-log` |
| **프로젝트 경로** | `~/Desktop/Repository/` | `/home/revision/` | `/home/revision/` (SSH), 로컬 프로젝트 |
| **프로젝트 태그** | `#bookme-backend`, `#careerlog` | `#mp-external-api`, `#gw-member`, `#wm60` | `#mp-external-api`, `#mcp-atlassian` |
| **기술 스택 예시** | Java, Spring Boot, PostgreSQL | PHP, Slim, CodeIgniter, Tibero | PHP, Python, TypeScript |
| **특징** | 개인 프로젝트 중심 | 개발서버 직접 작업 | 로컬 개발 + SSH 연결 |

---

## 🔧 수동 배포

자동 스크립트 대신 수동 배포하려면:

### 개인 노트북

```bash
# 1. 기존 파일 백업 (있다면)
[ -f ~/.claude/CLAUDE.md ] && cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.backup

# 2. 개인용 설정 배포
cp ~/Desktop/Repository/CareerLog/.claude/CLAUDE-personal.md ~/.claude/CLAUDE.md
cp ~/Desktop/Repository/CareerLog/.claude/obsidian-auto-log-guide.md ~/.claude/

# 3. 배포 확인
grep "CareerLog" ~/.claude/CLAUDE.md | head -3
# 예상 출력: /Users/tutleJ/Desktop/Repository/CareerLog
```

### 회사 개발서버

```bash
# 1. 기존 파일 백업 (있다면)
[ -f ~/.claude/CLAUDE.md ] && cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.backup

# 2. 회사용 설정 배포
cp /home/y1/repository/career-log/.claude/CLAUDE-company.md ~/.claude/CLAUDE.md
cp /home/y1/repository/career-log/.claude/obsidian-auto-log-guide.md ~/.claude/

# 3. 배포 확인
grep "career-log" ~/.claude/CLAUDE.md | head -3
# 예상 출력: /home/y1/repository/career-log
```

### 회사 office-local

```bash
# 1. 기존 파일 백업 (있다면)
[ -f ~/.claude/CLAUDE.md ] && cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.backup

# 2. office-local용 설정 배포
cp /Users/dev1/Desktop/Repository/career-log/.claude/CLAUDE-office-local.md ~/.claude/CLAUDE.md
cp /Users/dev1/Desktop/Repository/career-log/.claude/obsidian-auto-log-guide.md ~/.claude/

# 3. 배포 확인
grep "office-local" ~/.claude/CLAUDE.md | head -3
# 예상 출력: 회사 Office 로컬 (macOS) 가이드
```

---

## ✅ 배포 검증

배포 후 다음 명령어로 환경 확인:

```bash
# 개인 노트북인지 확인
grep -q "/Users/tutleJ" ~/.claude/CLAUDE.md && echo "✅ 개인 노트북용 설정" || echo "❌ 잘못된 설정"

# 회사 개발서버인지 확인
grep -q "/home/y1" ~/.claude/CLAUDE.md && echo "✅ 회사 개발서버용 설정" || echo "❌ 잘못된 설정"

# 회사 office-local인지 확인
grep -q "/Users/dev1" ~/.claude/CLAUDE.md && grep -q "office-local" ~/.claude/CLAUDE.md && echo "✅ 회사 office-local용 설정" || echo "❌ 잘못된 설정"
```

---

## 🔄 업데이트

설정 파일 업데이트 시:

1. **CareerLog repository에서 수정**
   ```bash
   # 개인용 수정
   vim ~/Desktop/Repository/CareerLog/.claude/CLAUDE-personal.md

   # 회사 개발서버용 수정
   vim /home/y1/repository/career-log/.claude/CLAUDE-company.md

   # 회사 office-local용 수정
   vim /Users/dev1/Desktop/Repository/career-log/.claude/CLAUDE-office-local.md
   ```

2. **재배포**
   ```bash
   # 개인 노트북
   cd ~/Desktop/Repository/CareerLog/.claude && ./deploy-personal.sh

   # 회사 개발서버
   cd /home/y1/repository/career-log/.claude && ./deploy-company.sh

   # 회사 office-local
   cd /Users/dev1/Desktop/Repository/career-log/.claude && ./deploy-office-local.sh
   ```

3. **Git 커밋**
   ```bash
   git add .claude/
   git commit -m "docs: Update Claude Code configuration"
   git push
   ```

---

## 🐛 트러블슈팅

### 문제: "배포 안된거 같다"

**증상**: Claude Code 트리거가 작동하지 않음

**확인**:
```bash
# 파일 존재 확인
ls -lh ~/.claude/CLAUDE.md
ls -lh ~/.claude/obsidian-auto-log-guide.md

# 내용 확인 (처음 몇 줄)
head -15 ~/.claude/CLAUDE.md
```

**해결**:
```bash
# 올바른 배포 스크립트 재실행
cd ~/Desktop/Repository/CareerLog/.claude
./deploy-personal.sh  # 또는 ./deploy-company.sh
```

### 문제: 잘못된 환경 설정 배포됨

**증상**: 개인 노트북인데 회사 경로(`/home/revision/`)가 보임

**확인**:
```bash
grep -E "revision|CareerLog" ~/.claude/CLAUDE.md | head -5
```

**해결**:
```bash
# 올바른 환경 파일 재배포
cd ~/Desktop/Repository/CareerLog/.claude
./deploy-personal.sh
```

---

## 🆕 새 환경 추가하기

미래에 새로운 환경(예: 개인 노트북에 개발서버 추가)이 필요한 경우:

### 1. 새 설정 파일 생성
```bash
# 기존 유사 환경 복사
cp .claude/CLAUDE-office-local.md .claude/CLAUDE-personal-dev.md

# 경로 수정
vim .claude/CLAUDE-personal-dev.md
# - Vault 경로 변경
# - 프로젝트 경로 변경
# - 환경 설명 변경
```

### 2. 배포 스크립트 생성
```bash
# 기존 스크립트 복사
cp .claude/deploy-office-local.sh .claude/deploy-personal-dev.sh

# 검증 로직 수정
vim .claude/deploy-personal-dev.sh
# - 파일명 변경 (CLAUDE-personal-dev.md)
# - 경로 검증 로직 수정
# - 완료 메시지 수정
```

### 3. README.md 업데이트
이 파일(`.claude/README.md`)에 새 환경 추가:
- 파일 구조 섹션에 추가
- 빠른 배포 섹션에 추가
- 환경별 차이점 표에 컬럼 추가
- 배포 검증에 확인 명령어 추가

### 4. obsidian-auto-log-guide.md 업데이트
```bash
vim .claude/obsidian-auto-log-guide.md
# "Career Log Vault 경로" 섹션에 새 환경 추가
```

### 5. 테스트 및 커밋
```bash
# 배포 테스트
./deploy-personal-dev.sh

# 확인
grep "personal-dev" ~/.claude/CLAUDE.md

# 커밋
git add .claude/
git commit -m "feat: Add personal-dev environment configuration"
git push
```

---

## 📚 관련 문서

- **메인 README**: `../README.md` - 전체 CareerLog 시스템 설명
- **상세 가이드**: `../docs/SETUP.md` - 설정 및 플러그인 가이드
- **문제 해결 사례**: `../ProblemSolving/careerlog-claude-md-deployment-confusion.md`

---

**Last Updated**: 2025-11-07
**Version**: 3.0 (3가지 환경 지원: 개인 노트북, 회사 개발서버, 회사 office-local)
