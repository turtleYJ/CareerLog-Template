---
created: <% tp.file.creation_date() %>
week: <% tp.date.now("YYYY-[W]ww") %>
tags: [weekly-summary]
---

# 주간 요약: <% tp.date.now("YYYY-[W]ww") %>

> <% tp.date.now("YYYY년 MM월 DD일") %> 기준

## 📊 이번 주 요약

### 작업 일수
- 총 작업일: [ ]일
- 주요 프로젝트: <% tp.system.prompt("주요 프로젝트", "BookMe Backend") %>

### 핵심 성과
1. **[성과 1]**: [간단한 설명]
2. **[성과 2]**: [간단한 설명]
3. **[성과 3]**: [간단한 설명]

---

## 📝 일별 작업 로그

### DailyLog 자동 조회
```dataview
TABLE
  file.name AS "날짜"
FROM "DailyLog"
WHERE file.name >= "<% tp.date.now("YYYY-MM-DD", -7) %>"
  AND file.name <= "<% tp.date.now("YYYY-MM-DD") %>"
  AND file.name != "README"
SORT file.name ASC
```

---

## 🎯 완료한 작업

### [프로젝트명]
- [ ] [작업 1]
- [ ] [작업 2]
- [ ] [작업 3]

---

## 💡 배운 점

### 기술적 학습
- **[기술/개념]**: [배운 내용]

### 문제 해결
- **[문제]**: [해결 방법]

---

## 📈 진행 상황

### 진행률
- **[도메인/기능]**: [ ]%
- **[도메인/기능]**: [ ]%

### 다음 주 목표
- [ ] [목표 1]
- [ ] [목표 2]
- [ ] [목표 3]

---

## 🔗 관련 문서
- [[DailyLog/<% tp.date.now("YYYY-MM-DD", -7) %>]] ~ [[DailyLog/<% tp.date.now("YYYY-MM-DD") %>]]

#weekly-summary #<% tp.date.now("YYYY-[W]ww") %>
