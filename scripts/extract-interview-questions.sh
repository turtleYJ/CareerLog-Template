#!/bin/bash

###############################################################################
# 면접 질문 자동 생성 스크립트
###############################################################################
# 용도: ProblemSolving 폴더에서 STAR 형식 면접 질문 자동 추출
# 사용법: ./scripts/extract-interview-questions.sh
###############################################################################

set -euo pipefail  # Strict mode: 오류 시 즉시 종료, 미정의 변수 금지, 파이프 오류 전파

# 설정 파일 로드
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -f "$SCRIPT_DIR/config.sh" ]; then
    echo "❌ 오류: config.sh 파일을 찾을 수 없습니다."
    echo "위치: $SCRIPT_DIR/config.sh"
    echo "해결: CareerLog 루트 디렉토리에서 실행하세요."
    exit 1
fi

source "$SCRIPT_DIR/config.sh"

# 필수 디렉토리 확인
if [ ! -d "$PROBLEM_SOLVING_DIR" ]; then
    echo "❌ 오류: ProblemSolving 디렉토리를 찾을 수 없습니다."
    echo "위치: $PROBLEM_SOLVING_DIR"
    echo "해결: CareerLog vault 경로를 확인하세요."
    exit 1
fi

# Interview 디렉토리 생성
mkdir -p "$INTERVIEW_DIR"

OUTPUT_FILE="$INTERVIEW_DIR/자동생성-면접질문.md"

echo "💼 면접 질문 자동 생성"
echo "📂 소스: $PROBLEM_SOLVING_DIR"
echo "📁 출력: $OUTPUT_FILE"
echo ""

# 파일 생성
cat > "$OUTPUT_FILE" <<EOF
---
created: $(date +%Y-%m-%d)
tags: [interview, auto-generated]
---

# 자동 생성 면접 질문

> 이 문서는 ProblemSolving 폴더에서 자동으로 생성되었습니다.
> 생성일: $(date +%Y년\ %m월\ %d일)

## 📌 사용 방법

각 문제 해결 사례를 기반으로 면접 질문과 답변을 추출했습니다.
- **S (Situation)**: 상황 설명
- **T (Task)**: 과제/목표
- **A (Action)**: 실제 행동/해결 과정
- **R (Result)**: 결과 및 성과

---

EOF

# ProblemSolving 폴더의 모든 .md 파일 처리
PROBLEM_COUNT=0

for PROBLEM_FILE in $(find "$PROBLEM_SOLVING_DIR" -name "*.md" -type f ! -name "README.md" | sort); do
  ((PROBLEM_COUNT++))
  TITLE=$(basename "$PROBLEM_FILE" .md)

  echo "## ${PROBLEM_COUNT}. ${TITLE}" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  # 파일 링크
  echo "**원본 문서**: [[ProblemSolving/${TITLE}]]" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  # 추천 면접 질문 생성
  echo "### 추천 면접 질문" >> "$OUTPUT_FILE"

  # 제목 기반 키워드 추출로 질문 생성
  if [[ "$TITLE" =~ "BoundingBox" ]] || [[ "$TITLE" =~ "페이징" ]]; then
    echo "- \"페이징 처리 시 주의할 점은 무엇인가요?\"" >> "$OUTPUT_FILE"
    echo "- \"성능 최적화 경험이 있나요?\"" >> "$OUTPUT_FILE"
  fi

  if [[ "$TITLE" =~ "레거시" ]] || [[ "$TITLE" =~ "리팩터링" ]]; then
    echo "- \"레거시 코드를 개선한 경험이 있나요?\"" >> "$OUTPUT_FILE"
    echo "- \"대규모 리팩터링을 어떻게 진행했나요?\"" >> "$OUTPUT_FILE"
  fi

  if [[ "$TITLE" =~ "TDD" ]] || [[ "$TITLE" =~ "테스트" ]]; then
    echo "- \"TDD 방법론을 적용한 경험이 있나요?\"" >> "$OUTPUT_FILE"
    echo "- \"테스트 코드 작성 경험은?\"" >> "$OUTPUT_FILE"
  fi

  echo "" >> "$OUTPUT_FILE"

  # STAR 요약 추출 (파일에서 직접 추출)
  echo "### STAR 답변" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  # Situation 추출
  echo "**Situation (상황)**" >> "$OUTPUT_FILE"
  awk '/^## Situation/,/^## Task/ {
    if ($0 !~ /^##/) print $0
  }' "$PROBLEM_FILE" | head -10 >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  # Task 추출
  echo "**Task (과제)**" >> "$OUTPUT_FILE"
  awk '/^## Task/,/^## Action/ {
    if ($0 !~ /^##/) print $0
  }' "$PROBLEM_FILE" | head -10 >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  # Action 요약 (첫 부분만)
  echo "**Action (행동)**" >> "$OUTPUT_FILE"
  awk '/^## Action/,/^## Result/ {
    if ($0 !~ /^##/) print $0
  }' "$PROBLEM_FILE" | head -15 >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  # Result 추출
  echo "**Result (결과)**" >> "$OUTPUT_FILE"
  awk '/^## Result/,/^---/ {
    if ($0 !~ /^##/ && $0 !~ /^---/) print $0
  }' "$PROBLEM_FILE" | head -20 >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"

  echo "---" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
done

cat >> "$OUTPUT_FILE" <<EOF

## 📊 통계

- 총 문제 해결 사례: ${PROBLEM_COUNT}개
- 생성된 면접 질문: 약 $((PROBLEM_COUNT * 2))개

---

## 💡 활용 팁

1. **면접 전**: 각 사례를 2-3분 분량으로 연습
2. **핵심 강조**: Result의 정량적 성과를 암기
3. **변형 대응**: 비슷한 질문에도 대응 가능하도록 준비
4. **상세 준비**: Action 부분을 더 자세히 설명할 수 있도록 원본 문서 숙지

---

**마지막 업데이트**: $(date +%Y-%m-%d\ %H:%M:%S)

#interview #auto-generated #star-method
EOF

echo "✅ 면접 질문 생성 완료!"
echo "📊 총 ${PROBLEM_COUNT}개 사례에서 질문 추출"
echo "📂 파일: $OUTPUT_FILE"
