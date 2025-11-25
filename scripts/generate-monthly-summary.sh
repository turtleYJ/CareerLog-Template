#!/bin/bash

###############################################################################
# 월간 요약 자동 생성 스크립트
###############################################################################
# 용도: DailyLog에서 월간 요약 자동 생성
# 사용법: ./scripts/generate-monthly-summary.sh [YYYY-MM]
# 예: ./scripts/generate-monthly-summary.sh 2025-10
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
if [ ! -d "$DAILY_LOG_DIR" ]; then
    echo "❌ 오류: DailyLog 디렉토리를 찾을 수 없습니다."
    echo "위치: $DAILY_LOG_DIR"
    echo "해결: CareerLog vault 경로를 확인하세요."
    exit 1
fi

# Summaries/Monthly 디렉토리 생성
mkdir -p "$MONTHLY_DIR"

# 파라미터로 월 지정 가능, 없으면 현재 월
if [ -n "$1" ]; then
    TARGET_MONTH="$1"
else
    TARGET_MONTH=$(date +%Y-%m)
fi

YEAR=$(echo $TARGET_MONTH | cut -d'-' -f1)
MONTH=$(echo $TARGET_MONTH | cut -d'-' -f2)

# 해당 월의 첫날과 마지막 날 (macOS 호환)
FIRST_DAY="${TARGET_MONTH}-01"
# 다음 달 첫날을 구한 후 하루 빼기
NEXT_MONTH_FIRST=$(date -j -v +1m -f "%Y-%m-%d" "$FIRST_DAY" +%Y-%m-01)
LAST_DAY=$(date -j -v -1d -f "%Y-%m-%d" "$NEXT_MONTH_FIRST" +%Y-%m-%d)

OUTPUT_FILE="$MONTHLY_DIR/${TARGET_MONTH}.md"

echo "📊 월간 요약 생성: $TARGET_MONTH"
echo "📅 기간: $FIRST_DAY ~ $LAST_DAY"
echo "📁 출력: $OUTPUT_FILE"
echo ""

# 파일 생성
cat > "$OUTPUT_FILE" <<EOF
---
created: $(date +%Y-%m-%d)
month: $TARGET_MONTH
tags: [monthly-summary]
---

# 월간 요약: ${YEAR}년 ${MONTH}월

> $(date +%Y년\ %m월\ %d일) 기준
> 기간: $FIRST_DAY ~ $LAST_DAY

## 📊 이번 달 요약

### 작업 통계
EOF

# 이번 달 작업 일수 계산
WORK_DAYS=$(find "$DAILY_LOG_DIR" -name "${TARGET_MONTH}-*.md" -type f 2>/dev/null | wc -l | tr -d ' ')

# 작성 문서 수 (macOS 호환 - 임시 파일 사용)
# 기간 범위 확인용 임시 파일 생성
touch -t $(echo $FIRST_DAY | tr -d '-')0000 /tmp/month_start 2>/dev/null || touch /tmp/month_start
touch -t $(echo $LAST_DAY | tr -d '-')2359 /tmp/month_end 2>/dev/null || touch /tmp/month_end

TOTAL_DOCS=$(find "$VAULT_DIR" -name "*.md" -type f -newer /tmp/month_start ! -newer /tmp/month_end 2>/dev/null | wc -l | tr -d ' ')

# 문제 해결 사례 수
PROBLEM_COUNT=$(find "$PROBLEM_SOLVING_DIR" -name "*.md" -type f -newer /tmp/month_start ! -newer /tmp/month_end 2>/dev/null | wc -l | tr -d ' ')

# 임시 파일 삭제
rm -f /tmp/month_start /tmp/month_end

cat >> "$OUTPUT_FILE" <<EOF
- 총 작업일: ${WORK_DAYS}일
- 주요 프로젝트: BookMe Backend
- 작성 문서: ${TOTAL_DOCS}개
- 해결 문제: ${PROBLEM_COUNT}건

### 핵심 성과 (숫자로)
- 🧪 **작성 테스트**: [ ]개
- 🗑️ **정리한 코드**: [ ]줄
- 🚀 **완료 기능**: [ ]개
- 📚 **학습 기술**: [ ]개

---

## 🎯 주요 성과

### DailyLog에서 추출한 성과

EOF

# DailyLog에서 "성과" 섹션 추출 (개선 버전)
for LOG_FILE in $(find "$DAILY_LOG_DIR" -name "${TARGET_MONTH}-*.md" -type f 2>/dev/null | sort); do
  DATE=$(basename "$LOG_FILE" .md)

  # 여러 패턴으로 성과 추출
  CONTENT=$(awk '
    /^### 성과\/배운 점/,/^(###|##) / { if ($0 !~ /^(###|##) /) print }
    /^## 📊 성과 지표/,/^## / { if ($0 !~ /^## /) print }
    /^\*\*정량적 성과 요약\*\*:/,/^$/ { print }
  ' "$LOG_FILE" | grep -v "^$" | head -10)

  if [ -n "$CONTENT" ]; then
    echo "#### 📅 $DATE" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo "$CONTENT" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
  fi
done

cat >> "$OUTPUT_FILE" <<EOF

---

## 📝 작업 로그

### 이번 달 작업일 목록
EOF

# 일별 로그 링크 생성
for LOG_FILE in $(find "$DAILY_LOG_DIR" -name "${TARGET_MONTH}-*.md" -type f 2>/dev/null | sort); do
  DATE=$(basename "$LOG_FILE" .md)
  DAY_NAME=$(date -j -f "%Y-%m-%d" "$DATE" +%A)
  echo "- [x] [[DailyLog/${DATE}|${DATE} (${DAY_NAME})]]" >> "$OUTPUT_FILE"
done

cat >> "$OUTPUT_FILE" <<EOF

---

## 💡 문제 해결 사례

### 이번 달 작성한 사례
EOF

# ProblemSolving 폴더에서 이번 달 작성 파일 찾기 (macOS 호환)
# 임시 파일 재생성
touch -t $(echo $FIRST_DAY | tr -d '-')0000 /tmp/month_start 2>/dev/null || touch /tmp/month_start
touch -t $(echo $LAST_DAY | tr -d '-')2359 /tmp/month_end 2>/dev/null || touch /tmp/month_end

for PROBLEM_FILE in $(find "$PROBLEM_SOLVING_DIR" -name "*.md" -type f -newer /tmp/month_start ! -newer /tmp/month_end 2>/dev/null | sort); do
  TITLE=$(basename "$PROBLEM_FILE" .md)
  # macOS stat 명령어 사용
  CREATED=$(stat -f "%Sm" -t "%Y-%m-%d" "$PROBLEM_FILE")
  echo "- [[ProblemSolving/${TITLE}|${TITLE}]] (${CREATED})" >> "$OUTPUT_FILE"
done

# 임시 파일 삭제
rm -f /tmp/month_start /tmp/month_end

cat >> "$OUTPUT_FILE" <<EOF

---

## 🛠️ 기술 스택

### 이번 달 사용한 기술 (빈도순)
EOF

# 기술 태그 집계 (개선 버전 - 주간 요약과 동일)
TEMP_TAGS="/tmp/monthly_tags_$$.txt"
> "$TEMP_TAGS"

for LOG_FILE in $(find "$DAILY_LOG_DIR" -name "${TARGET_MONTH}-*.md" -type f 2>/dev/null | sort); do
  # 마지막 줄에서 #태그 추출
  tail -3 "$LOG_FILE" | grep "^#" | tr ' ' '\n' | grep "^#" | sed 's/^#//' >> "$TEMP_TAGS"
done

if [ -s "$TEMP_TAGS" ]; then
  # Backend 기술
  BACKEND_TAGS=$(grep -i "java\|php\|spring\|slim\|laravel\|codeigniter\|nodejs\|python" "$TEMP_TAGS" 2>/dev/null | \
    sort | uniq -c | sort -rn | awk '{print "- **" $2 "**: " $1 "회"}')

  # Database 기술
  DB_TAGS=$(grep -i "postgresql\|mysql\|redis\|mongodb\|sqlite\|tibero\|sql" "$TEMP_TAGS" 2>/dev/null | \
    sort | uniq -c | sort -rn | awk '{print "- **" $2 "**: " $1 "회"}')

  # 기타 기술
  OTHER_TAGS=$(grep -iv "java\|php\|spring\|slim\|laravel\|codeigniter\|nodejs\|python\|postgresql\|mysql\|redis\|mongodb\|sqlite\|tibero\|sql\|daily-log\|monthly-summary" "$TEMP_TAGS" 2>/dev/null | \
    sort | uniq -c | sort -rn | head -10 | awk '{print "- **" $2 "**: " $1 "회"}')

  # Backend 섹션
  if [ -n "$BACKEND_TAGS" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "#### Backend" >> "$OUTPUT_FILE"
    echo "$BACKEND_TAGS" >> "$OUTPUT_FILE"
  fi

  # Database 섹션
  if [ -n "$DB_TAGS" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "#### Database" >> "$OUTPUT_FILE"
    echo "$DB_TAGS" >> "$OUTPUT_FILE"
  fi

  # 기타 섹션
  if [ -n "$OTHER_TAGS" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "#### 기타" >> "$OUTPUT_FILE"
    echo "$OTHER_TAGS" >> "$OUTPUT_FILE"
  fi
else
  echo "" >> "$OUTPUT_FILE"
  echo "*(사용한 기술 정보 없음)*" >> "$OUTPUT_FILE"
fi

rm -f "$TEMP_TAGS"

cat >> "$OUTPUT_FILE" <<EOF

---

## 📈 프로젝트 진행 상황

### BookMe Backend
- **시작일**: 2024-09-01
- **진행률**: [ ]%
- **완료 기능**:
  - [x] User Domain
  - [x] Location Domain
  - [x] Book Domain
  - [x] Message Domain
  - [x] Exchange Domain
  - [x] Social Domain
  - [ ] User Profile 시스템
  - [ ] Payment Domain

---

## 🎓 배운 점

### 이번 달 배운 주요 내용

EOF

# DailyLog에서 "배운 점" 추출 (개선 버전)
for LOG_FILE in $(find "$DAILY_LOG_DIR" -name "${TARGET_MONTH}-*.md" -type f 2>/dev/null | sort); do
  DATE=$(basename "$LOG_FILE" .md)

  # 여러 패턴으로 배운 점 추출
  CONTENT=$(awk '
    /^## 💡 학습 포인트/,/^## / {
      if ($0 !~ /^## 💡 학습 포인트/ && $0 !~ /^## [^💡]/) print
    }
    /^### 주요 인사이트/,/^### / {
      if ($0 !~ /^### 주요 인사이트/ && $0 !~ /^### [^주]/) print
    }
    /^## 💭 회고/,/^(##|---) / {
      if ($0 !~ /^## 💭 회고/ && $0 !~ /^(##|---) /) print
    }
    /^#### [0-9]+\. \[배운 점/,/^####/ {
      if ($0 ~ /^####/) {
        sub(/^####/, "###", $0)
        print $0
      } else if ($0 !~ /^###/) {
        print $0
      }
    }
  ' "$LOG_FILE" | grep -v "^$" | head -10)

  if [ -n "$CONTENT" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "### 📅 $DATE" >> "$OUTPUT_FILE"
    echo "$CONTENT" >> "$OUTPUT_FILE"
  fi
done

cat >> "$OUTPUT_FILE" <<EOF

---

## 📊 다음 달 목표

### 단기 목표 (1개월)
- [ ] [목표 1]
- [ ] [목표 2]
- [ ] [목표 3]

### 학습 목표
- [ ] [학습할 기술 1]
- [ ] [학습할 기술 2]

---

## 🔗 관련 문서
- [[00-Dashboard/Timeline|커리어 타임라인]]
- [[00-Dashboard/Achievements|정량적 성과 모음]]
- [[Projects/BookMe-Backend|BookMe Backend]]

#monthly-summary #${TARGET_MONTH}
EOF

echo "✅ 월간 요약 생성 완료!"
echo "📂 파일: $OUTPUT_FILE"
