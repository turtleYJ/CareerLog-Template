#!/bin/bash

###############################################################################
# 설치 검증 스크립트
###############################################################################
# 용도: CareerLog 설치 완료 후 모든 설정이 올바른지 자동 검증
# 실행: ./scripts/validate-setup.sh
###############################################################################

set -euo pipefail  # Strict mode: 오류 시 즉시 종료, 미정의 변수 금지, 파이프 오류 전파

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 스크립트 디렉토리
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# config.sh 로드
if [ -f "$SCRIPT_DIR/config.sh" ]; then
    source "$SCRIPT_DIR/config.sh"
else
    VAULT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
fi

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  CareerLog 설치 검증${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 검증 통과/실패 카운터
PASSED=0
FAILED=0
WARNINGS=0

###############################################################################
# 1. 필수 파일 존재 확인
###############################################################################
echo -e "${YELLOW}[1/7] 필수 파일 존재 확인${NC}"
echo ""

check_file() {
    local file=$1
    local description=$2

    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $description"
        ((PASSED++))
        return 0
    else
        echo -e "${RED}✗${NC} $description - 파일 없음: $file"
        ((FAILED++))
        return 1
    fi
}

check_dir() {
    local dir=$1
    local description=$2

    if [ -d "$dir" ]; then
        echo -e "${GREEN}✓${NC} $description"
        ((PASSED++))
        return 0
    else
        echo -e "${RED}✗${NC} $description - 디렉토리 없음: $dir"
        ((FAILED++))
        return 1
    fi
}

# 필수 파일 체크
check_file "$VAULT_DIR/README.md" "README.md"
check_file "$VAULT_DIR/QUICKSTART.md" "QUICKSTART.md"
check_file "$VAULT_DIR/setup.sh" "setup.sh"
check_file "$SCRIPT_DIR/.env" "scripts/.env"
check_file "$SCRIPT_DIR/config.sh" "scripts/config.sh"
check_file "$SCRIPT_DIR/generate-weekly-summary.sh" "주간 요약 스크립트"
check_file "$SCRIPT_DIR/generate-monthly-summary.sh" "월간 요약 스크립트"
check_file "$SCRIPT_DIR/extract-interview-questions.sh" "면접 질문 스크립트"

echo ""

###############################################################################
# 2. 스크립트 실행 권한 확인
###############################################################################
echo -e "${YELLOW}[2/7] 스크립트 실행 권한 확인${NC}"
echo ""

check_executable() {
    local file=$1
    local name=$2

    if [ -x "$file" ]; then
        echo -e "${GREEN}✓${NC} $name 실행 가능"
        ((PASSED++))
        return 0
    else
        echo -e "${YELLOW}⚠${NC} $name 실행 권한 없음"
        echo -e "   ${BLUE}→${NC} chmod +x $file 실행 필요"
        ((WARNINGS++))
        return 1
    fi
}

check_executable "$VAULT_DIR/setup.sh" "setup.sh"
check_executable "$SCRIPT_DIR/generate-weekly-summary.sh" "generate-weekly-summary.sh"
check_executable "$SCRIPT_DIR/generate-monthly-summary.sh" "generate-monthly-summary.sh"
check_executable "$SCRIPT_DIR/extract-interview-questions.sh" "extract-interview-questions.sh"
check_executable "$SCRIPT_DIR/generate-sample-data.sh" "generate-sample-data.sh"

echo ""

###############################################################################
# 3. .env 파일 설정 확인
###############################################################################
echo -e "${YELLOW}[3/7] .env 파일 설정 확인${NC}"
echo ""

if [ -f "$SCRIPT_DIR/.env" ]; then
    source "$SCRIPT_DIR/.env"

    if [ -n "$VAULT_DIR" ]; then
        echo -e "${GREEN}✓${NC} VAULT_DIR 설정됨: $VAULT_DIR"
        ((PASSED++))

        if [ -d "$VAULT_DIR" ]; then
            echo -e "${GREEN}✓${NC} VAULT_DIR 경로 유효"
            ((PASSED++))
        else
            echo -e "${RED}✗${NC} VAULT_DIR 경로 유효하지 않음"
            ((FAILED++))
        fi
    else
        echo -e "${RED}✗${NC} VAULT_DIR 설정 안 됨"
        ((FAILED++))
    fi
else
    echo -e "${RED}✗${NC} .env 파일 없음"
    echo -e "   ${BLUE}→${NC} cp $SCRIPT_DIR/.env.example $SCRIPT_DIR/.env"
    ((FAILED++))
fi

echo ""

###############################################################################
# 4. 폴더 구조 확인
###############################################################################
echo -e "${YELLOW}[4/7] 폴더 구조 확인${NC}"
echo ""

check_dir "$VAULT_DIR/DailyLog" "DailyLog"
check_dir "$VAULT_DIR/Projects" "Projects"
check_dir "$VAULT_DIR/ProblemSolving" "ProblemSolving"
check_dir "$VAULT_DIR/Summaries" "Summaries"
check_dir "$VAULT_DIR/Interview" "Interview"
check_dir "$VAULT_DIR/TechStack" "TechStack"
check_dir "$VAULT_DIR/_Templates" "_Templates"
check_dir "$VAULT_DIR/scripts" "scripts"
check_dir "$VAULT_DIR/.claude" ".claude"

echo ""

###############################################################################
# 5. 샘플 데이터 확인 (선택)
###############################################################################
echo -e "${YELLOW}[5/7] 샘플 데이터 확인 (선택)${NC}"
echo ""

check_samples() {
    local dir=$1
    local name=$2
    local count=$(find "$dir" -name "*SAMPLE*.md" 2>/dev/null | wc -l | tr -d ' ')

    if [ "$count" -gt 0 ]; then
        echo -e "${GREEN}✓${NC} $name: ${count}개 샘플"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} $name: 샘플 없음"
        echo -e "   ${BLUE}→${NC} ./scripts/generate-sample-data.sh 실행 권장"
        ((WARNINGS++))
    fi
}

check_samples "$VAULT_DIR/DailyLog/.examples" "DailyLog"
check_samples "$VAULT_DIR/Projects/.examples" "Projects"
check_samples "$VAULT_DIR/ProblemSolving/.examples" "ProblemSolving"
check_samples "$VAULT_DIR/Summaries/.examples" "Summaries"

echo ""

###############################################################################
# 6. Claude Code 설정 확인 (선택)
###############################################################################
echo -e "${YELLOW}[6/7] Claude Code 설정 확인 (선택)${NC}"
echo ""

if [ -f "$HOME/.claude/CLAUDE.md" ]; then
    echo -e "${GREEN}✓${NC} ~/.claude/CLAUDE.md 존재"
    ((PASSED++))

    if grep -q "CareerLog" "$HOME/.claude/CLAUDE.md" 2>/dev/null; then
        echo -e "${GREEN}✓${NC} CareerLog 경로 설정됨"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} CareerLog 경로 설정 안 됨"
        echo -e "   ${BLUE}→${NC} .claude/deploy-*.sh 실행 필요"
        ((WARNINGS++))
    fi
else
    echo -e "${YELLOW}⚠${NC} ~/.claude/CLAUDE.md 없음 (선택 사항)"
    echo -e "   ${BLUE}→${NC} Claude Code 사용 시: .claude/deploy-*.sh 실행"
    ((WARNINGS++))
fi

echo ""

###############################################################################
# 7. Obsidian 플러그인 확인 (선택)
###############################################################################
echo -e "${YELLOW}[7/7] Obsidian 플러그인 확인 (선택)${NC}"
echo ""

check_plugin() {
    local plugin=$1
    local name=$2

    if [ -d "$VAULT_DIR/.obsidian/plugins/$plugin" ]; then
        echo -e "${GREEN}✓${NC} $name 플러그인 설치됨"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} $name 플러그인 없음 (선택 사항)"
        echo -e "   ${BLUE}→${NC} Obsidian에서 Community Plugins에서 설치"
        ((WARNINGS++))
    fi
}

check_plugin "dataview" "Dataview"
check_plugin "templater-obsidian" "Templater"
check_plugin "calendar" "Calendar"

echo ""

###############################################################################
# 결과 요약
###############################################################################
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  검증 결과${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "${GREEN}✓ 통과:${NC} $PASSED"
echo -e "${YELLOW}⚠ 경고:${NC} $WARNINGS"
echo -e "${RED}✗ 실패:${NC} $FAILED"
echo ""

if [ $FAILED -eq 0 ]; then
    if [ $WARNINGS -eq 0 ]; then
        echo -e "${GREEN}🎉 모든 검증 통과! CareerLog 사용 준비 완료!${NC}"
        echo ""
        echo "다음 단계:"
        echo "  1. Obsidian에서 vault 열기"
        echo "  2. DailyLog 작성 시작"
        echo "  3. 주말에 주간 요약 생성"
        exit 0
    else
        echo -e "${YELLOW}✓ 필수 항목 통과! 경고 항목은 선택 사항입니다.${NC}"
        echo ""
        echo "권장 사항:"
        echo "  - 샘플 데이터: ./scripts/generate-sample-data.sh"
        echo "  - Claude Code: .claude/deploy-*.sh"
        echo "  - Obsidian 플러그인: Community Plugins에서 설치"
        exit 0
    fi
else
    echo -e "${RED}✗ 일부 필수 항목 실패. 위 오류를 수정하세요.${NC}"
    echo ""
    echo "문제 해결:"
    echo "  - 파일 없음: ./setup.sh 재실행"
    echo "  - 경로 오류: scripts/.env 수정"
    echo "  - 권한 없음: chmod +x scripts/*.sh"
    exit 1
fi
