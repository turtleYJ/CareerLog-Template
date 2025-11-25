#!/bin/bash

# 개인 노트북용 Claude Code 설정 배포 스크립트
# 사용법: ./deploy-personal.sh

set -e  # 에러 발생 시 중단

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 개인 노트북용 Claude Code 설정 배포"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# 1. 백업
if [ -f ~/.claude/CLAUDE.md ]; then
    echo "📦 기존 CLAUDE.md 백업 중..."
    cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.backup.$(date +%Y%m%d_%H%M%S)
    echo "   ✅ 백업 완료: ~/.claude/CLAUDE.md.backup.$(date +%Y%m%d_%H%M%S)"
else
    echo "ℹ️  기존 CLAUDE.md 없음 (신규 배포)"
fi

echo ""

# 2. 디렉토리 생성
echo "📁 ~/.claude 디렉토리 확인..."
mkdir -p ~/.claude
echo "   ✅ 디렉토리 준비 완료"

echo ""

# 3. 개인용 설정 배포
echo "📝 개인 노트북용 설정 파일 배포 중..."
cp "$SCRIPT_DIR/CLAUDE-personal.md" ~/.claude/CLAUDE.md
cp "$SCRIPT_DIR/obsidian-auto-log-guide.md" ~/.claude/
echo "   ✅ CLAUDE-personal.md → ~/.claude/CLAUDE.md"
echo "   ✅ obsidian-auto-log-guide.md → ~/.claude/obsidian-auto-log-guide.md"

echo ""

# 4. 배포 검증
echo "🔍 배포 검증 중..."
if grep -q "/Users/tutleJ/Desktop/Repository/CareerLog" ~/.claude/CLAUDE.md; then
    echo "   ✅ Vault 경로 확인: /Users/tutleJ/Desktop/Repository/CareerLog"
else
    echo "   ❌ 경로 검증 실패!"
    exit 1
fi

if grep -q "Career Log Recording Instructions" ~/.claude/CLAUDE.md; then
    echo "   ✅ 파일 형식 확인: Career Log Recording Instructions"
else
    echo "   ❌ 파일 형식 검증 실패!"
    exit 1
fi

echo ""

# 5. 완료 메시지
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 개인 노트북용 설정 배포 완료!"
echo ""
echo "📂 배포된 파일:"
ls -lh ~/.claude/CLAUDE.md ~/.claude/obsidian-auto-log-guide.md
echo ""
echo "🎯 다음 단계:"
echo "   1. Claude Code에서 '작업 기록해줘' 트리거 테스트"
echo "   2. DailyLog 자동 생성 확인"
echo ""
echo "💡 문제 발생 시:"
echo "   - 백업 복원: mv ~/.claude/CLAUDE.md.backup.* ~/.claude/CLAUDE.md"
echo "   - 재배포: ./deploy-personal.sh"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
