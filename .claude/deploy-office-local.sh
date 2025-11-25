#!/bin/bash

# 회사 office-local용 Claude Code 설정 배포 스크립트
# 사용법: ./deploy-office-local.sh

set -e  # 에러 발생 시 중단

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 회사 office-local용 Claude Code 설정 배포"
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

# 3. office-local용 설정 배포
echo "📝 회사 office-local용 설정 파일 배포 중..."
cp "$SCRIPT_DIR/CLAUDE-office-local.md" ~/.claude/CLAUDE.md
cp "$SCRIPT_DIR/obsidian-auto-log-guide.md" ~/.claude/
echo "   ✅ CLAUDE-office-local.md → ~/.claude/CLAUDE.md"
echo "   ✅ obsidian-auto-log-guide.md → ~/.claude/obsidian-auto-log-guide.md"

echo ""

# 4. 배포 검증
echo "🔍 배포 검증 중..."
if grep -q "/Users/dev1/Desktop/Repository/career-log" ~/.claude/CLAUDE.md; then
    echo "   ✅ Vault 경로 확인: /Users/dev1/Desktop/Repository/career-log"
else
    echo "   ❌ 경로 검증 실패!"
    exit 1
fi

if grep -q "회사 Office 로컬" ~/.claude/CLAUDE.md; then
    echo "   ✅ 파일 형식 확인: 회사 office-local 가이드"
else
    echo "   ❌ 파일 형식 검증 실패!"
    exit 1
fi

echo ""

# 5. 완료 메시지
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 회사 office-local용 설정 배포 완료!"
echo ""
echo "📂 배포된 파일:"
ls -lh ~/.claude/CLAUDE.md ~/.claude/obsidian-auto-log-guide.md
echo ""
echo "🎯 다음 단계:"
echo "   1. Claude Code에서 '세션 정리하자' 트리거 테스트"
echo "   2. DailyLog 자동 생성 확인"
echo "   3. Career log vault: /Users/dev1/Desktop/Repository/career-log"
echo ""
echo "💡 문제 발생 시:"
echo "   - 백업 복원: mv ~/.claude/CLAUDE.md.backup.* ~/.claude/CLAUDE.md"
echo "   - 재배포: ./deploy-office-local.sh"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
