#!/bin/bash

# 공통 설정 파일
# 모든 스크립트에서 이 파일을 source하여 사용

# 1. .env 파일이 있으면 로드
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"

if [ -f "$ENV_FILE" ]; then
    source "$ENV_FILE"
    echo "✅ 설정 파일 로드: $ENV_FILE"
else
    # 2. .env 파일이 없으면 자동 감지
    # 스크립트가 scripts/ 폴더에 있다고 가정
    VAULT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
    echo "⚠️  .env 파일 없음. 자동 감지된 경로 사용: $VAULT_DIR"
    echo "💡 팁: 'scripts/.env' 파일을 생성하면 고정 경로를 사용할 수 있습니다."
    echo ""
fi

# 필수 디렉토리 정의
DAILY_LOG_DIR="$VAULT_DIR/DailyLog"
SUMMARIES_DIR="$VAULT_DIR/Summaries"
WEEKLY_DIR="$SUMMARIES_DIR/Weekly"
MONTHLY_DIR="$SUMMARIES_DIR/Monthly"
PROBLEM_SOLVING_DIR="$VAULT_DIR/ProblemSolving"
PROJECTS_DIR="$VAULT_DIR/Projects"
INTERVIEW_DIR="$VAULT_DIR/Interview"

# 경로 유효성 검사
if [ ! -d "$VAULT_DIR" ]; then
    echo "❌ 오류: Vault 디렉토리를 찾을 수 없습니다: $VAULT_DIR"
    echo "💡 해결 방법:"
    echo "   1. 'scripts/.env' 파일을 생성하고 VAULT_DIR을 설정하세요"
    echo "   2. 또는 vault 루트 디렉토리에서 스크립트를 실행하세요"
    exit 1
fi

# 필요한 폴더 자동 생성
mkdir -p "$SUMMARIES_DIR"
mkdir -p "$WEEKLY_DIR"
mkdir -p "$MONTHLY_DIR"

# 색상 코드 (선택)
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color
