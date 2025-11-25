#!/bin/bash

###############################################################################
# CareerLog 자동 설치 스크립트
###############################################################################
# 용도: Fork 후 5분 내 사용 시작 가능하도록 환경 자동 설정
# 실행: ./setup.sh
###############################################################################

set -euo pipefail  # Strict mode: 오류 시 즉시 종료, 미정의 변수 금지, 파이프 오류 전파

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 현재 스크립트 위치 (VAULT_DIR)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_DIR="$SCRIPT_DIR"

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  CareerLog 자동 설치 스크립트${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

###############################################################################
# 1. 환경 감지
###############################################################################
echo -e "${YELLOW}[1/6] 환경 감지 중...${NC}"

# OS 감지
OS="$(uname -s)"
case "$OS" in
    Linux*)     OS_TYPE="Linux";;
    Darwin*)    OS_TYPE="macOS";;
    *)          OS_TYPE="Unknown";;
esac

echo -e "${GREEN}✓${NC} OS: $OS_TYPE"
echo -e "${GREEN}✓${NC} Home: $HOME"
echo -e "${GREEN}✓${NC} Vault: $VAULT_DIR"
echo ""

###############################################################################
# 2. .env 파일 생성
###############################################################################
echo -e "${YELLOW}[2/6] .env 파일 생성 중...${NC}"

ENV_FILE="$VAULT_DIR/scripts/.env"

if [ -f "$ENV_FILE" ]; then
    echo -e "${YELLOW}⚠  .env 파일이 이미 존재합니다.${NC}"
    read -p "덮어쓰시겠습니까? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${BLUE}→${NC} 기존 .env 파일 유지"
    else
        echo "VAULT_DIR=\"$VAULT_DIR\"" > "$ENV_FILE"
        echo -e "${GREEN}✓${NC} .env 파일 생성 완료: $ENV_FILE"
    fi
else
    echo "VAULT_DIR=\"$VAULT_DIR\"" > "$ENV_FILE"
    echo -e "${GREEN}✓${NC} .env 파일 생성 완료: $ENV_FILE"
fi
echo ""

###############################################################################
# 3. 스크립트 실행 권한 부여
###############################################################################
echo -e "${YELLOW}[3/6] 스크립트 실행 권한 부여 중...${NC}"

chmod +x "$VAULT_DIR"/scripts/*.sh 2>/dev/null || true
chmod +x "$VAULT_DIR"/setup.sh 2>/dev/null || true
chmod +x "$VAULT_DIR"/.claude/*.sh 2>/dev/null || true

echo -e "${GREEN}✓${NC} 스크립트 실행 권한 부여 완료"
echo ""

###############################################################################
# 4. Claude Code 설정 배포 (선택)
###############################################################################
echo -e "${YELLOW}[4/6] Claude Code 설정 배포 (선택)${NC}"
echo ""
echo "Claude Code를 사용하여 자동으로 작업을 CareerLog에 기록하시겠습니까?"
echo -e "${BLUE}→${NC} 'y' 입력 시 Claude Code 설정을 ~/.claude/CLAUDE.md로 배포합니다."
echo -e "${BLUE}→${NC} 'n' 입력 시 건너뜁니다 (나중에 수동으로 .claude/deploy-*.sh 실행 가능)."
echo ""
read -p "Claude Code 설정을 배포하시겠습니까? (y/N): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    echo "환경을 선택하세요:"
    echo "  1) 개인 노트북 (macOS) - 경로: ~/Desktop/Repository/CareerLog"
    echo "  2) 회사 개발서버 (Linux) - 경로: /home/y1/repository/career-log"
    echo "  3) 회사 office-local (macOS) - 경로: /Users/dev1/Desktop/Repository/career-log"
    echo "  4) 직접 설정 (skip)"
    echo ""
    read -p "선택 (1-4): " -n 1 -r ENV_CHOICE
    echo ""

    case "$ENV_CHOICE" in
        1)
            if [ -f "$VAULT_DIR/.claude/deploy-personal.sh" ]; then
                bash "$VAULT_DIR/.claude/deploy-personal.sh"
            else
                echo -e "${YELLOW}⚠  deploy-personal.sh 파일을 찾을 수 없습니다.${NC}"
            fi
            ;;
        2)
            if [ -f "$VAULT_DIR/.claude/deploy-company.sh" ]; then
                bash "$VAULT_DIR/.claude/deploy-company.sh"
            else
                echo -e "${YELLOW}⚠  deploy-company.sh 파일을 찾을 수 없습니다.${NC}"
            fi
            ;;
        3)
            if [ -f "$VAULT_DIR/.claude/deploy-office-local.sh" ]; then
                bash "$VAULT_DIR/.claude/deploy-office-local.sh"
            else
                echo -e "${YELLOW}⚠  deploy-office-local.sh 파일을 찾을 수 없습니다.${NC}"
            fi
            ;;
        4|*)
            echo -e "${BLUE}→${NC} Claude Code 설정 건너뜀"
            echo -e "${BLUE}→${NC} 나중에 .claude/deploy-*.sh 스크립트를 직접 실행하세요."
            ;;
    esac
else
    echo -e "${BLUE}→${NC} Claude Code 설정 건너뜀"
fi
echo ""

###############################################################################
# 5. 샘플 데이터 생성 제안
###############################################################################
echo -e "${YELLOW}[5/6] 샘플 데이터 생성 제안${NC}"
echo ""
echo "샘플 데이터를 생성하시겠습니까?"
echo -e "${BLUE}→${NC} 샘플 데이터를 확인하면 CareerLog 사용법을 쉽게 이해할 수 있습니다."
echo -e "${BLUE}→${NC} DailyLog, Projects, ProblemSolving, Summaries 예제가 생성됩니다."
echo ""
read -p "샘플 데이터를 생성하시겠습니까? (Y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Nn]$ ]]; then
    if [ -f "$VAULT_DIR/scripts/generate-sample-data.sh" ]; then
        echo -e "${GREEN}✓${NC} 샘플 데이터 생성 시작..."
        bash "$VAULT_DIR/scripts/generate-sample-data.sh"
    else
        echo -e "${YELLOW}⚠  generate-sample-data.sh 파일을 찾을 수 없습니다.${NC}"
        echo -e "${BLUE}→${NC} 나중에 ./scripts/generate-sample-data.sh를 직접 실행하세요."
    fi
else
    echo -e "${BLUE}→${NC} 샘플 데이터 생성 건너뜀"
    echo -e "${BLUE}→${NC} 나중에 ./scripts/generate-sample-data.sh를 실행하세요."
fi
echo ""

###############################################################################
# 6. 검증
###############################################################################
echo -e "${YELLOW}[6/6] 설치 검증 중...${NC}"

# .env 파일 확인
if [ -f "$ENV_FILE" ]; then
    echo -e "${GREEN}✓${NC} .env 파일 존재"
else
    echo -e "${RED}✗${NC} .env 파일 없음"
fi

# VAULT_DIR 확인
if [ -d "$VAULT_DIR" ]; then
    echo -e "${GREEN}✓${NC} VAULT_DIR 유효: $VAULT_DIR"
else
    echo -e "${RED}✗${NC} VAULT_DIR 유효하지 않음"
fi

# 스크립트 실행 권한 확인
if [ -x "$VAULT_DIR/scripts/generate-weekly-summary.sh" ]; then
    echo -e "${GREEN}✓${NC} 스크립트 실행 권한 확인"
else
    echo -e "${YELLOW}⚠${NC} 일부 스크립트 실행 권한 없음 (자동 부여 시도)"
    chmod +x "$VAULT_DIR"/scripts/*.sh 2>/dev/null || true
fi

echo ""

###############################################################################
# 완료 메시지
###############################################################################
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}✓ CareerLog 설치 완료!${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo "다음 단계:"
echo ""
echo "1. Obsidian에서 Vault 열기"
echo -e "   ${BLUE}→${NC} Obsidian 실행 → Open folder as vault → $VAULT_DIR 선택"
echo ""
echo "2. Obsidian 플러그인 설치 (필수)"
echo -e "   ${BLUE}→${NC} Settings → Community plugins"
echo -e "   ${BLUE}→${NC} Dataview, Templater, Calendar 설치"
echo -e "   ${BLUE}→${NC} 상세: docs/SETUP.md 참조"
echo ""
echo "3. 샘플 데이터 확인"
echo -e "   ${BLUE}→${NC} DailyLog/.examples/ 폴더 확인"
echo -e "   ${BLUE}→${NC} Projects/.examples/ 폴더 확인"
echo -e "   ${BLUE}→${NC} Summaries/.examples/ 폴더 확인"
echo ""
echo "4. 첫 작업 기록"
echo -e "   ${BLUE}→${NC} DailyLog/YYYY-MM-DD.md 파일 생성"
echo -e "   ${BLUE}→${NC} Alt+E → daily-log 템플릿 선택"
echo ""
echo "5. 주간/월간 요약"
echo -e "   ${BLUE}→${NC} ./scripts/generate-weekly-summary.sh"
echo -e "   ${BLUE}→${NC} ./scripts/generate-monthly-summary.sh"
echo ""
echo "문서:"
echo -e "   ${BLUE}→${NC} QUICKSTART.md - 3분 빠른 시작"
echo -e "   ${BLUE}→${NC} README.md - 전체 개요"
echo -e "   ${BLUE}→${NC} docs/SETUP.md - 상세 설정 가이드"
echo -e "   ${BLUE}→${NC} docs/IMPROVEMENT_ROADMAP.md - 개선 로드맵"
echo ""
echo -e "${GREEN}Happy Career Logging! 🚀${NC}"
echo ""
