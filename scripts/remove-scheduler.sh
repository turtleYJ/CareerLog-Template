#!/bin/bash

###############################################################################
# CareerLog 스케줄러 제거 스크립트
###############################################################################
# 용도: 설정된 cron job 제거
# 실행: ./scripts/remove-scheduler.sh
###############################################################################

set -euo pipefail

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  CareerLog 스케줄러 제거${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 현재 CareerLog cron 확인
EXISTING=$(crontab -l 2>/dev/null | grep "CareerLog" || echo "")

if [ -z "$EXISTING" ]; then
    echo -e "${YELLOW}⚠  설정된 CareerLog 스케줄러가 없습니다.${NC}"
    exit 0
fi

echo "현재 설정된 스케줄:"
echo "$EXISTING"
echo ""

read -p "스케줄러를 제거하시겠습니까? (y/N): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${BLUE}→${NC} 취소됨"
    exit 0
fi

# CareerLog 관련 cron 제거
crontab -l 2>/dev/null | grep -v "CareerLog" | crontab - || crontab -r 2>/dev/null || true

echo ""
echo -e "${GREEN}✅ CareerLog 스케줄러가 제거되었습니다.${NC}"
echo ""
echo "다시 설정하려면:"
echo "  ./scripts/setup-scheduler.sh"
echo ""
