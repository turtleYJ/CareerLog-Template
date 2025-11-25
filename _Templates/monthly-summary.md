---
created: <% tp.file.creation_date() %>
month: <% tp.date.now("YYYY-MM") %>
tags: [monthly-summary]
---

# 월간 요약: <% tp.date.now("YYYY년 MM월") %>

> <% tp.date.now("YYYY년 MM월 DD일") %> 기준

## 📊 이번 달 요약

### 작업 통계
- 총 작업일: [ ]일
- 주요 프로젝트: <% tp.system.prompt("주요 프로젝트", "BookMe Backend") %>
- 작성 문서: [ ]개
- 해결 문제: [ ]건

### 핵심 성과 (숫자로)
- 🧪 **작성 테스트**: [ ]개
- 🗑️ **정리한 코드**: [ ]줄
- 🚀 **완료 기능**: [ ]개
- 📚 **학습 기술**: [ ]개

---

## 🎯 주요 성과

### 1. [성과 제목]
- **내용**: [무엇을 달성했는가]
- **기술**: [사용한 기술]
- **결과**: [정량적 결과]

### 2. [성과 제목]
- **내용**: [무엇을 달성했는가]
- **기술**: [사용한 기술]
- **결과**: [정량적 결과]

### 3. [성과 제목]
- **내용**: [무엇을 달성했는가]
- **기술**: [사용한 기술]
- **결과**: [정량적 결과]

---

## 📝 작업 로그

### 이번 달 작업 일수
```dataview
TABLE
  file.name AS "날짜"
FROM "DailyLog"
WHERE file.name >= "<% tp.date.now("YYYY-MM") %>-01"
  AND file.name <= "<% tp.date.now("YYYY-MM-DD") %>"
  AND file.name != "README"
SORT file.name ASC
```

---

## 💡 문제 해결 사례

### 이번 달 작성한 사례
```dataview
TABLE
  file.name AS "제목",
  file.ctime AS "작성일"
FROM "ProblemSolving"
WHERE file.ctime >= date("<% tp.date.now("YYYY-MM") %>-01")
  AND file.ctime <= date("<% tp.date.now("YYYY-MM-DD") %>")
SORT file.ctime DESC
```

---

## 🛠️ 기술 스택

### 새로 학습한 기술
- **[기술 1]**: [학습 내용]
- **[기술 2]**: [학습 내용]

### 깊이 이해한 기술
- **[기술 1]**: [이해한 내용]
- **[기술 2]**: [이해한 내용]

---

## 📈 프로젝트 진행 상황

### [프로젝트명]
- **시작일**: YYYY-MM-DD
- **진행률**: [ ]%
- **완료 기능**:
  - [x] [기능 1]
  - [x] [기능 2]
  - [ ] [기능 3]

---

## 🎓 배운 점

### 기술적 학습
1. **[주제 1]**: [배운 내용]
2. **[주제 2]**: [배운 내용]

### 개발 방법론
1. **[방법론]**: [배운 내용]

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
- [[Projects/<% tp.system.prompt("프로젝트명", "BookMe-Backend") %>]]

#monthly-summary #<% tp.date.now("YYYY-MM") %>
