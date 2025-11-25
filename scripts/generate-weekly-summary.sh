#!/bin/bash

###############################################################################
# 주간 요약 자동 생성 스크립트
###############################################################################
# 용도: DailyLog에서 주간 요약 자동 생성
# 사용법: ./scripts/generate-weekly-summary.sh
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

# Summaries/Weekly 디렉토리 생성
mkdir -p "$WEEKLY_DIR"

# 현재 주 번호 (ISO 8601)
YEAR=$(date +%Y)
WEEK=$(date +%V)
WEEK_NAME="${YEAR}-W${WEEK}"

# 이번 주 월요일/일요일 날짜 (macOS 호환)
# 현재 요일 (1=월, 2=화, ..., 7=일)
day_of_week=$(date +%u)

# 월요일까지 빼야할 일수
days_since_monday=$((day_of_week - 1))

# 일요일까지 더해야할 일수
days_to_sunday=$((7 - day_of_week))

# 이번 주 월요일
if [ "$days_since_monday" -eq 0 ]; then
  MONDAY=$(date +%Y-%m-%d)
else
  MONDAY=$(date -v -${days_since_monday}d +%Y-%m-%d)
fi

# 이번 주 일요일
if [ "$days_to_sunday" -eq 0 ]; then
  SUNDAY=$(date +%Y-%m-%d)
else
  SUNDAY=$(date -v +${days_to_sunday}d +%Y-%m-%d)
fi

OUTPUT_FILE="$WEEKLY_DIR/${WEEK_NAME}.md"

echo "📊 주간 요약 생성: $WEEK_NAME"
echo "📅 기간: $MONDAY ~ $SUNDAY"
echo "📁 출력: $OUTPUT_FILE"
echo ""

# 파일 생성
cat > "$OUTPUT_FILE" <<EOF
---
created: $(date +%Y-%m-%d)
week: $WEEK_NAME
tags: [weekly-summary]
---

# 주간 요약: $WEEK_NAME

> $(date +%Y년\ %m월\ %d일) 기준
> 기간: $MONDAY ~ $SUNDAY

## 📊 이번 주 요약

### 작업 통계
EOF

# 날짜 계산 함수 (macOS 호환)
add_days_to_date() {
  local base_date=$1
  local days=$2
  if [ "$days" -eq 0 ]; then
    echo "$base_date"
  else
    date -j -v +${days}d -f "%Y-%m-%d" "$base_date" +%Y-%m-%d
  fi
}

# 이번 주 작업 일수 계산
WORK_DAYS=0
for i in {0..6}; do
  CURRENT_DATE=$(add_days_to_date "$MONDAY" $i)
  if [ -f "$DAILY_LOG_DIR/${CURRENT_DATE}.md" ]; then
    ((WORK_DAYS++))
  fi
done

cat >> "$OUTPUT_FILE" <<EOF
- 총 작업일: ${WORK_DAYS}일
- 주요 프로젝트: BookMe Backend

### 핵심 성과
EOF

# DailyLog에서 "성과" 섹션 추출 (개선 버전)
TEMP_ACHIEVEMENTS="/tmp/weekly_achievements_$$.txt"
> "$TEMP_ACHIEVEMENTS"

for i in {0..6}; do
  CURRENT_DATE=$(add_days_to_date "$MONDAY" $i)
  LOG_FILE="$DAILY_LOG_DIR/${CURRENT_DATE}.md"

  if [ -f "$LOG_FILE" ]; then
    # 여러 패턴으로 성과 추출
    CONTENT=$(awk '
      /^### 성과\/배운 점/,/^(###|##) / { if ($0 !~ /^(###|##) /) print }
      /^## 📊 성과 지표/,/^## / { if ($0 !~ /^## /) print }
      /^### 사용 기술/,/^### / { next }
      /^\*\*정량적 성과 요약\*\*:/,/^$/ { print }
    ' "$LOG_FILE" | grep -v "^$" | head -10)

    if [ -n "$CONTENT" ]; then
      echo "#### 📅 $CURRENT_DATE" >> "$TEMP_ACHIEVEMENTS"
      echo "$CONTENT" | sed 's/^/  /' >> "$TEMP_ACHIEVEMENTS"
      echo "" >> "$TEMP_ACHIEVEMENTS"
    fi
  fi
done

if [ -s "$TEMP_ACHIEVEMENTS" ]; then
  cat "$TEMP_ACHIEVEMENTS" >> "$OUTPUT_FILE"
else
  echo "" >> "$OUTPUT_FILE"
  echo "*(이번 주 작성된 성과 없음)*" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
fi

rm -f "$TEMP_ACHIEVEMENTS"

cat >> "$OUTPUT_FILE" <<EOF

---

## 📝 일별 작업 로그

### DailyLog 목록
EOF

# 일별 로그 링크 생성
for i in {0..6}; do
  CURRENT_DATE=$(add_days_to_date "$MONDAY" $i)
  DAY_NAME=$(date -j -f "%Y-%m-%d" "$CURRENT_DATE" +%A)

  if [ -f "$DAILY_LOG_DIR/${CURRENT_DATE}.md" ]; then
    echo "- [x] [[DailyLog/${CURRENT_DATE}|${CURRENT_DATE} (${DAY_NAME})]]" >> "$OUTPUT_FILE"
  else
    echo "- [ ] ${CURRENT_DATE} (${DAY_NAME}) - 작업 없음" >> "$OUTPUT_FILE"
  fi
done

cat >> "$OUTPUT_FILE" <<EOF

---

## 🎯 사용한 기술
EOF

# 기술 태그 집계 (개선 버전 - 마지막 줄의 태그만)
TEMP_TAGS="/tmp/weekly_tags_$$.txt"
> "$TEMP_TAGS"

for i in {0..6}; do
  CURRENT_DATE=$(add_days_to_date "$MONDAY" $i)
  LOG_FILE="$DAILY_LOG_DIR/${CURRENT_DATE}.md"

  if [ -f "$LOG_FILE" ]; then
    # 마지막 줄에서 #태그 추출
    tail -3 "$LOG_FILE" | grep "^#" | tr ' ' '\n' | grep "^#" | sed 's/^#//' >> "$TEMP_TAGS"
  fi
done

# 태그 분류 및 집계
if [ -s "$TEMP_TAGS" ]; then
  # Backend 기술
  BACKEND_TAGS=$(grep -i "java\|php\|spring\|slim\|laravel\|codeigniter\|nodejs\|python" "$TEMP_TAGS" 2>/dev/null | \
    sort | uniq -c | sort -rn | awk '{print "- **" $2 "**: " $1 "회"}')

  # Database 기술
  DB_TAGS=$(grep -i "postgresql\|mysql\|redis\|mongodb\|sqlite\|tibero\|sql" "$TEMP_TAGS" 2>/dev/null | \
    sort | uniq -c | sort -rn | awk '{print "- **" $2 "**: " $1 "회"}')

  # 기타 기술
  OTHER_TAGS=$(grep -iv "java\|php\|spring\|slim\|laravel\|codeigniter\|nodejs\|python\|postgresql\|mysql\|redis\|mongodb\|sqlite\|tibero\|sql\|daily-log\|weekly-summary" "$TEMP_TAGS" 2>/dev/null | \
    sort | uniq -c | sort -rn | head -5 | awk '{print "- **" $2 "**: " $1 "회"}')

  # Backend 섹션
  if [ -n "$BACKEND_TAGS" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "### Backend" >> "$OUTPUT_FILE"
    echo "$BACKEND_TAGS" >> "$OUTPUT_FILE"
  fi

  # Database 섹션
  if [ -n "$DB_TAGS" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "### Database" >> "$OUTPUT_FILE"
    echo "$DB_TAGS" >> "$OUTPUT_FILE"
  fi

  # 기타 섹션
  if [ -n "$OTHER_TAGS" ]; then
    echo "" >> "$OUTPUT_FILE"
    echo "### 기타" >> "$OUTPUT_FILE"
    echo "$OTHER_TAGS" >> "$OUTPUT_FILE"
  fi
else
  echo "" >> "$OUTPUT_FILE"
  echo "*(사용한 기술 정보 없음)*" >> "$OUTPUT_FILE"
fi

rm -f "$TEMP_TAGS"

cat >> "$OUTPUT_FILE" <<EOF

---

## 💡 배운 점
EOF

# DailyLog에서 "배운 점" 추출 (개선 버전)
TEMP_LEARNINGS="/tmp/weekly_learnings_$$.txt"
> "$TEMP_LEARNINGS"

for i in {0..6}; do
  CURRENT_DATE=$(add_days_to_date "$MONDAY" $i)
  LOG_FILE="$DAILY_LOG_DIR/${CURRENT_DATE}.md"

  if [ -f "$LOG_FILE" ]; then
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
    ' "$LOG_FILE" | grep -v "^$" | head -15)

    if [ -n "$CONTENT" ]; then
      echo "" >> "$TEMP_LEARNINGS"
      echo "### 📅 $CURRENT_DATE" >> "$TEMP_LEARNINGS"
      echo "$CONTENT" >> "$TEMP_LEARNINGS"
      echo "" >> "$TEMP_LEARNINGS"
    fi
  fi
done

if [ -s "$TEMP_LEARNINGS" ]; then
  echo "" >> "$OUTPUT_FILE"
  cat "$TEMP_LEARNINGS" >> "$OUTPUT_FILE"
else
  echo "" >> "$OUTPUT_FILE"
  echo "*(이번 주 기록된 학습 내용 없음)*" >> "$OUTPUT_FILE"
  echo "" >> "$OUTPUT_FILE"
fi

rm -f "$TEMP_LEARNINGS"

cat >> "$OUTPUT_FILE" <<EOF

---

## 📈 다음 주 목표

- [ ] [목표 1]
- [ ] [목표 2]
- [ ] [목표 3]

---

## 🔗 관련 문서
- [[00-Dashboard/Timeline|커리어 타임라인]]
- [[Projects/BookMe-Backend|BookMe Backend]]

#weekly-summary #${WEEK_NAME}
EOF

echo "✅ 주간 요약 생성 완료!"
echo "📂 파일 열기: $OUTPUT_FILE"
