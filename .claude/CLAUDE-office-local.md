# Claude Code - 회사 Office 로컬 (macOS) 가이드

## 🏗️ 전체 프로젝트 구조

### 주요 프로젝트 위치
```
/home/revision/ (개발서버)
├── mp-external-api/    # API Gateway & Middleware (Slim 4)
├── gw-member/          # 부가서비스 존 - 회원/조직 관리 (CodeIgniter 4)
├── wm60/               # Legacy Webmail (CodeIgniter 3)
├── wm70/               # New Webmail (미래 버전)
├── setting-dev/        # 공통 설정 파일 저장소
└── etc/                # 설정 파일 심볼릭 링크
```

**참고**: office-local에서는 개발서버에 SSH로 접속하여 작업하거나, 로컬 프로젝트를 사용합니다.

### 프로젝트 간 관계
```
Client Request
    ↓
nginx (localhost:80)
    ↓
mp-external-api (Gateway, :8081)
    ↓
├─→ gw-member (부가서비스 존, :9000)
└─→ wm60 (Legacy, :8082, fallback)
```

---

## 🔐 공통 설정 관리 (CRITICAL)

### Screw 암호화 시스템
모든 프로젝트는 보안을 위해 **암호화된 설정 파일(.screw)**을 사용합니다.

#### 구조
```
/home/revision/setting-dev/DEV/app/etc/
├── mail.config.php              # 원본 (편집용)
├── mail.config.php.screw        # 암호화 (실제 사용)
├── member.config.php
├── member.config.php.screw
├── mp-external.config.php
├── mp-external.config.php.screw
└── ...
```

#### 심볼릭 링크
```
/home/revision/etc/ → /home/revision/setting-dev/DEV/app/etc/
```

#### 작업 프로세스
1. **편집**: 원본 파일(`*.config.php`) 수정
2. **암호화**: `screwim *.config.php` 실행 → `.screw` 파일 생성
3. **적용**: 애플리케이션이 `.screw` 파일을 자동으로 로드

#### 주요 상수 (공통)
```php
// HMAC 인증
HMAC_SECRET_TO_MAIL       // Mail 서버 인증용
HMAC_SECRET_TO_MEMBER     // gw-member 인증용
HMAC_API_KEY              // API 키 (기본: middleware)

// Fallback 설정
FALLBACK_WM60_URL         // wm60 fallback 엔드포인트
FALLBACK_WM60_API_KEY     // wm60 API 인증키

// 기타
MP_USER_AGENT             // HTTP User-Agent
```

#### 주의사항 ⚠️
- `.screw` 파일은 직접 읽을 수 없음 (바이너리)
- 원본 파일 수정 후 **반드시 재암호화** 필요
- Git에는 `.screw` 파일만 커밋 (원본은 .gitignore)

---

## 🌐 개발 환경 공통 설정

### PHP 버전
- **PHP 7.4** 사용 중 (개발서버)
- 서비스 재시작: `sudo systemctl restart php7.4-fpm` (Linux 개발서버)

### nginx 설정
- **메인 설정**: `/etc/nginx/conf.d/webmail.conf`
- **확장 설정**: `/etc/nginx/conf.d/webmail_fx.conf` (프록시 규칙)
- 재시작: `sudo systemctl reload nginx` (Linux 개발서버)

### 개발 서버 정보
- **호스트명**: dev59 (_HOST = 'dev59')
- **테스트 도메인**: w59.wiro.kr

### 포트 할당 (개발 서버)
| 포트 | 서비스 | 용도 |
|------|--------|------|
| 80   | nginx  | 메인 웹서버 |
| 8081 | mp-external-api | API Gateway |
| 8082 | wm60   | Legacy fallback |
| 9000 | gw-member | 부가서비스 존 |

### 로그 위치
```bash
# mp-external-api
/home/revision/mp-external-api/logs/app.log

# gw-member
/tmp/log/log-YYYY-MM-DD.log

# nginx
/var/log/nginx/error.log
/var/log/nginx/access.log

# PHP-FPM
/var/log/php7.4-fpm.log
```

---

## 🔑 HMAC 인증 시스템 (공통)

### 개요
서버 간(S2S) 통신에 **AWS Signature V4 스타일** HMAC 인증 사용

### 인증 흐름
```
Client → Gateway (mp-external-api)
            ↓ HMAC 서명 생성
         Target Server (gw-member, mail)
            ↓ HMAC 검증
         Response
```

### 필수 헤더
```
MP-Api-Key: middleware
MP-Timestamp: 1759300757
MP-Nonce: abc123def456
MP-Signature: sha256=...
```

### Secret 관리
- **mp-external-api → gw-member**: `HMAC_SECRET_TO_MEMBER`
- **mp-external-api → mail**: `HMAC_SECRET_TO_MAIL`
- **gw-member 검증**: `HMAC_SECRET_FROM['middleware']` (member.config.php)

### 구현 위치
- **생성**: `mp-external-api/src/Infrastructure/Auth/`
  - `HmacSigner.php` - 서명 생성/검증
  - `HmacAuthStrategy.php` - 인증 전략
- **검증**: `gw-member/app/Filters/HmacAuthorization.php`

---

## 🗄️ 데이터베이스 구조

### wm60 (Legacy)
- **타입**: SQLite
- **위치**: `/home/mail/domaindir/{DOMAIN}/_DBS/accounts.dbs`
- **주요 테이블**:
  - `organ` - 조직도
  - `user` - 사용자
  - `mail` - 메일 데이터

### gw-member (부가서비스 존)
- **타입**: MySQL/MariaDB
- **주요 테이블**:
  - `organization` - 조직도
  - `member` - 회원
  - `sync_*` - 동기화 관련

### 조회 예시
```bash
# wm60 SQLite
sqlite3 /home/mail/domaindir/w59.wiro.kr/_DBS/accounts.dbs \
  "SELECT or_id, or_name FROM organ LIMIT 5;"

# gw-member MySQL
mysql -u [user] -p -h [host] gw_member \
  -e "SELECT id, displayName FROM organization LIMIT 5;"
```

---

## 🛠️ 공통 개발 워크플로우

### 1. 환경 확인
```bash
# PHP 버전
php -v

# 실행 중인 PHP 프로세스
ps aux | grep "php -S"

# nginx 설정 테스트 (개발서버)
sudo nginx -t
```

### 2. 개발 서버 시작
```bash
# mp-external-api
cd /home/revision/mp-external-api && php -S localhost:8081 -t public &

# wm60 (fallback 테스트용)
cd /home/revision/wm60 && php -S localhost:8082 &
```

### 3. 설정 파일 수정 시
```bash
# 1. 원본 파일 편집
vi /home/revision/etc/mp-external.config.php

# 2. 암호화
screwim /home/revision/etc/mp-external.config.php

# 3. PHP-FPM 재시작 (opcache 초기화) - Linux 개발서버
sudo systemctl restart php7.4-fpm
```

### 4. 테스트
```bash
# API 호출 테스트
curl -X POST http://localhost/mail_api/set \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -H "X-MP-API-KEY: test-key" \
  -d "type=group&host_domain=test.domain.com&data=[...]"

# 로그 확인
tail -f /home/revision/mp-external-api/logs/app.log
tail -f /tmp/log/log-$(date +%Y-%m-%d).log
```

### 5. 디버깅
```bash
# 프로세스 확인
ps aux | grep php

# 포트 사용 확인
lsof -i :8081  # macOS

# nginx 에러 로그
tail -50 /var/log/nginx/error.log
```

---

## 🎨 코딩 스타일 & 컨벤션

### PHP Standards
- **PSR-12** 코딩 스타일
- **PSR-7** HTTP 메시지 인터페이스 (mp-external-api)
- **PHP 7.4** 타입 힌트 사용

### 네이밍 컨벤션
```php
// 클래스: PascalCase
class GroupGatewayHandler {}

// 메서드: camelCase
public function transformRequest() {}

// 상수: UPPER_SNAKE_CASE
define('HMAC_SECRET_TO_MEMBER', '...');

// 변수: camelCase
$requestTransformer = new RequestTransformer();
```

### 테스트 작성
- **TDD (Test-Driven Development)** 권장
- **PHPUnit** 사용
- 테스트 위치: `tests/Unit/`, `tests/Integration/`

---

## 🚨 Critical Rules (변경 금지)

### 1. LLM 모델 변경 금지
> **중요**: Do not change the version of LLM you are using to resolve a problem. If you need to change something, stop working and check with the user.

### 2. 메모리 업데이트 원칙
> If accepted, update the memory CLAUDE.md with short and concise change and don't update the critical rules.

### 3. 보안 설정 변경
- HMAC Secret 변경 시 **반드시 사용자 확인**
- `.screw` 파일은 직접 수정 금지
- API Key 노출 방지

### 4. 프로덕션 배포
- 개발 환경 설정을 프로덕션에 그대로 적용 금지
- 포트 번호, URL, Secret은 환경별로 다름
- 배포 전 사용자와 체크리스트 확인

---

## 📚 프로젝트별 상세 문서

각 프로젝트의 구체적인 구조와 작업 내역은 프로젝트별 문서 참조:

- **mp-external-api**: `/home/revision/mp-external-api/CLAUDE.md`
- **mp-external-api (로컬 작업)**: `/home/revision/mp-external-api/CLAUDE.local.md`

---

## 🔍 Troubleshooting Checklist

### 서비스가 응답하지 않을 때
1. ✅ PHP 프로세스 실행 중? (`ps aux | grep php`)
2. ✅ 포트가 열려있는가? (`lsof -i :8081` - macOS)
3. ✅ nginx 설정 오류 없음? (`sudo nginx -t`)
4. ✅ 로그에 에러? (`tail -50 /var/log/nginx/error.log`)

### 설정 변경이 적용 안 될 때
1. ✅ `.screw` 파일 재생성? (`screwim *.config.php`)
2. ✅ PHP-FPM 재시작? (`sudo systemctl restart php7.4-fpm`)
3. ✅ Opcache 초기화됨?

### HMAC 인증 실패 시
1. ✅ Secret 일치? (mp-external vs. gw-member)
2. ✅ API Key 올바름? (기본: `middleware`)
3. ✅ Timestamp 허용 범위? (±5분 이내)
4. ✅ 로그 확인: `grep -i hmac /home/revision/mp-external-api/logs/app.log`

### DB 연결 실패 시
1. ✅ SQLite 파일 경로 확인 (`/home/mail/domaindir/...`)
2. ✅ 파일 권한 확인 (`ls -la`)
3. ✅ MySQL 서비스 실행 중?

---

## 🤝 협업 가이드

### 코드 리뷰 포인트
- [ ] PSR-12 준수
- [ ] 타입 힌트 사용
- [ ] 에러 처리 적절한가?
- [ ] 로그 남기고 있는가?
- [ ] 테스트 코드 작성됨?

### 문서화 원칙
- **CLAUDE.md**: 프로젝트 전체 구조 및 아키텍처
- **CLAUDE.local.md**: 현재 작업 중인 세션 정보
- **README.md**: 사용자 대상 사용법 (생성 자제)
- 코드 주석: 복잡한 로직만 간결하게

### Git 커밋 메시지
```
feat: 새 기능 추가
fix: 버그 수정
refactor: 리팩토링
docs: 문서 변경
test: 테스트 코드
chore: 기타 (설정 등)
```

---

## 📝 Obsidian Career Log 자동 정리

### 트리거 키워드
다음 표현 감지 시 **자동으로 career log에 정리**:
- "세션 정리하자" / "obsidian에 정리해줘" / "오늘 작업 기록해줘"
- "문제 해결 사례 정리해줘" / "STAR 형식으로 정리해줘"
- "프로젝트 성과 추가해줘"

### Vault 경로
- **회사 office-local** (현재 환경): `/Users/dev1/Desktop/Repository/career-log`
- **회사 개발서버**: `/home/y1/repository/career-log`
- **개인 노트북**: `~/Desktop/repository/CareerLog`

### 작업 흐름
1. 트리거 감지
2. **상세 가이드 로드**: `.claude/obsidian-auto-log-guide.md` 읽기
3. 가이드에 따라 정리 실행 (DailyLog/ProblemSolving/Projects)
4. **Git 커밋 & 푸시** (필수)
5. 사용자에게 알림

### 프로젝트 태그 (자동 감지)
| 프로젝트 경로 | 태그 |
|--------------|------|
| `*/mp-external-api/` | #mp-external-api #slim #php |
| `*/gw-member/` | #gw-member #codeigniter #php |
| `*/wm60/` | #wm60 #codeigniter3 #php |
| `*/bookme-backend/` | #bookme-backend #java #spring-boot |
| `*/mcp-atlassian/` | #mcp-atlassian #typescript #nodejs |

**기술 태그**: 편집한 파일 확장자 기반 (.java, .php, .sql, .sh, .ts, .js 등)

### 핵심 규칙
- ✅ 정량적 성과 필수 (예: "150+ 테스트", "850+ 라인 정리")
- ✅ STAR 형식 준수 (문제 해결 사례)
- ✅ 파일 존재 확인 후 작성/업데이트
- ✅ 작업 완료 후 파일 경로 알림
- ✅ **정리 후 반드시 Git 커밋 & 푸시** (현재 컨텍스트 활용)

**상세 가이드**: `.claude/obsidian-auto-log-guide.md` (트리거 시 자동 로드)

---

**Last Updated**: 2025-11-07
**Environment**: 회사 office-local (macOS)
