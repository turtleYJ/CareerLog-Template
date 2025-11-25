#!/bin/bash

###############################################################################
# CareerLog 자동 스케줄러 설정 스크립트
###############################################################################
# 용도: 주간/월간 요약 자동 생성을 위한 cron job 설정
# 실행: ./scripts/setup-scheduler.sh
###############################################################################

set -euo pipefail

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 스크립트 디렉토리
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  CareerLog 자동 스케줄러 설정${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

###############################################################################
# 1. OS 감지
###############################################################################
OS="$(uname -s)"
case "$OS" in
    Linux*)     OS_TYPE="Linux";;
    Darwin*)    OS_TYPE="macOS";;
    *)
        echo -e "${RED}❌ 지원하지 않는 OS입니다: $OS${NC}"
        echo "지원 OS: macOS, Linux"
        exit 1
        ;;
esac

echo -e "${GREEN}✓${NC} OS: $OS_TYPE"
echo -e "${GREEN}✓${NC} Vault: $VAULT_DIR"
echo ""

###############################################################################
# 2. 현재 cron 상태 확인
###############################################################################
echo -e "${YELLOW}[1/4] 현재 스케줄러 상태 확인${NC}"
echo ""

EXISTING_CRON=$(crontab -l 2>/dev/null || echo "")

if echo "$EXISTING_CRON" | grep -q "CareerLog"; then
    echo -e "${YELLOW}⚠  CareerLog 스케줄러가 이미 설정되어 있습니다.${NC}"
    echo ""
    echo "현재 설정:"
    echo "$EXISTING_CRON" | grep "CareerLog"
    echo ""
    read -p "기존 설정을 덮어쓰시겠습니까? (y/N): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${BLUE}→${NC} 기존 설정 유지"
        exit 0
    fi
    # 기존 CareerLog 관련 cron 제거
    EXISTING_CRON=$(echo "$EXISTING_CRON" | grep -v "CareerLog")
fi

echo -e "${GREEN}✓${NC} 스케줄러 설정 준비 완료"
echo ""

###############################################################################
# 3. 스케줄 시간 선택
###############################################################################
echo -e "${YELLOW}[2/4] 스케줄 시간 설정${NC}"
echo ""
echo "주간 요약 생성 시간을 선택하세요:"
echo "  1) 일요일 오후 9시 (21:00) - 권장"
echo "  2) 일요일 오후 11시 (23:00)"
echo "  3) 월요일 오전 7시 (07:00)"
echo "  4) 직접 입력"
echo ""
read -p "선택 (1-4): " -n 1 -r WEEKLY_CHOICE
echo ""

case $WEEKLY_CHOICE in
    1) WEEKLY_HOUR=21; WEEKLY_DAY=0;;
    2) WEEKLY_HOUR=23; WEEKLY_DAY=0;;
    3) WEEKLY_HOUR=7; WEEKLY_DAY=1;;
    4)
        read -p "요일 (0=일, 1=월, ..., 6=토): " WEEKLY_DAY
        read -p "시간 (0-23): " WEEKLY_HOUR
        ;;
    *) WEEKLY_HOUR=21; WEEKLY_DAY=0;;
esac

echo ""
echo "월간 요약 생성 시간을 선택하세요:"
echo "  1) 매월 말일 오후 9시 (21:00) - 권장"
echo "  2) 매월 말일 오후 11시 (23:00)"
echo "  3) 매월 1일 오전 7시 (07:00) - 전월 요약"
echo ""
read -p "선택 (1-3): " -n 1 -r MONTHLY_CHOICE
echo ""

case $MONTHLY_CHOICE in
    1) MONTHLY_HOUR=21; MONTHLY_TYPE="last";;
    2) MONTHLY_HOUR=23; MONTHLY_TYPE="last";;
    3) MONTHLY_HOUR=7; MONTHLY_TYPE="first";;
    *) MONTHLY_HOUR=21; MONTHLY_TYPE="last";;
esac

DAY_NAMES=("일" "월" "화" "수" "목" "금" "토")
echo ""
echo -e "${GREEN}✓${NC} 주간 요약: 매주 ${DAY_NAMES[$WEEKLY_DAY]}요일 ${WEEKLY_HOUR}:00"
if [ "$MONTHLY_TYPE" = "last" ]; then
    echo -e "${GREEN}✓${NC} 월간 요약: 매월 말일 ${MONTHLY_HOUR}:00"
else
    echo -e "${GREEN}✓${NC} 월간 요약: 매월 1일 ${MONTHLY_HOUR}:00 (전월 요약)"
fi
echo ""

###############################################################################
# 4. cron job 생성
###############################################################################
echo -e "${YELLOW}[3/4] 스케줄러 등록 중${NC}"
echo ""

# 주간 요약 cron
WEEKLY_CRON="0 $WEEKLY_HOUR * * $WEEKLY_DAY $VAULT_DIR/scripts/generate-weekly-summary.sh >> $VAULT_DIR/logs/weekly.log 2>&1 # CareerLog-Weekly"

# 월간 요약 cron (OS별 분기)
if [ "$MONTHLY_TYPE" = "last" ]; then
    if [ "$OS_TYPE" = "macOS" ]; then
        # macOS: date -v 사용
        MONTHLY_CRON="0 $MONTHLY_HOUR 28-31 * * [ \"\$(date -v+1d +\\%d)\" = \"01\" ] && $VAULT_DIR/scripts/generate-monthly-summary.sh >> $VAULT_DIR/logs/monthly.log 2>&1 # CareerLog-Monthly"
    else
        # Linux: date -d 사용
        MONTHLY_CRON="0 $MONTHLY_HOUR 28-31 * * [ \"\$(date -d tomorrow +\\%d)\" = \"01\" ] && $VAULT_DIR/scripts/generate-monthly-summary.sh >> $VAULT_DIR/logs/monthly.log 2>&1 # CareerLog-Monthly"
    fi
else
    # 매월 1일
    if [ "$OS_TYPE" = "macOS" ]; then
        MONTHLY_CRON="0 $MONTHLY_HOUR 1 * * $VAULT_DIR/scripts/generate-monthly-summary.sh \$(date -v-1m +\\%Y-\\%m) >> $VAULT_DIR/logs/monthly.log 2>&1 # CareerLog-Monthly"
    else
        MONTHLY_CRON="0 $MONTHLY_HOUR 1 * * $VAULT_DIR/scripts/generate-monthly-summary.sh \$(date -d 'last month' +\\%Y-\\%m) >> $VAULT_DIR/logs/monthly.log 2>&1 # CareerLog-Monthly"
    fi
fi

# logs 디렉토리 생성
mkdir -p "$VAULT_DIR/logs"
echo -e "${GREEN}✓${NC} logs 디렉토리 생성: $VAULT_DIR/logs"

# cron 등록
NEW_CRON="$EXISTING_CRON
$WEEKLY_CRON
$MONTHLY_CRON"

echo "$NEW_CRON" | crontab -

echo -e "${GREEN}✓${NC} 스케줄러 등록 완료"
echo ""

###############################################################################
# 5. 설정 확인
###############################################################################
echo -e "${YELLOW}[4/4] 설정 확인${NC}"
echo ""

echo "등록된 CareerLog 스케줄:"
crontab -l | grep "CareerLog" || echo "(없음)"

echo ""

###############################################################################
# 6. 완료 메시지
###############################################################################
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}✅ 자동 스케줄러 설정 완료!${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo "📅 설정된 스케줄:"
echo "   - 주간 요약: 매주 ${DAY_NAMES[$WEEKLY_DAY]}요일 ${WEEKLY_HOUR}:00"
if [ "$MONTHLY_TYPE" = "last" ]; then
    echo "   - 월간 요약: 매월 말일 ${MONTHLY_HOUR}:00"
else
    echo "   - 월간 요약: 매월 1일 ${MONTHLY_HOUR}:00"
fi
echo ""
echo "📁 로그 위치:"
echo "   - 주간: $VAULT_DIR/logs/weekly.log"
echo "   - 월간: $VAULT_DIR/logs/monthly.log"
echo ""
echo "🔧 관리 명령어:"
echo "   - 스케줄 확인: crontab -l | grep CareerLog"
echo "   - 스케줄 삭제: ./scripts/remove-scheduler.sh"
echo "   - 수동 실행: ./scripts/generate-weekly-summary.sh"
echo ""
echo -e "${YELLOW}💡 팁: 컴퓨터가 켜져 있어야 스케줄이 실행됩니다.${NC}"
echo ""
