---
created: <% tp.file.creation_date() %>
tags: [daily-log]
---

# <% tp.file.title %>

## 프로젝트: <% tp.system.prompt("프로젝트명", "BookMe Backend") %>

### 작업 내용
- **<% tp.system.prompt("주요 작업 1") %>**
  - 상세 내용
  - 구현 사항

- **[주요 작업 2]**
  - 상세 내용

### 사용 기술
- **Backend**: [예: Java 17, Spring Boot 3.x]
- **Database**: [예: PostgreSQL 15]
- **Testing**: [예: JUnit 5, Mockito]
- **Tools**: [예: Git, Docker]

### 성과/배운 점

#### 1. [성과 제목]
- **성과**: [무엇을 달성했는가]
- **기술**: [어떤 기술을 사용했는가]
- **결과**: [정량적 결과]

#### 2. [배운 점 제목]
- **배경**: [왜 이것을 배웠는가]
- **내용**: [무엇을 배웠는가]
- **적용**: [어떻게 적용했는가]

### 다음 할 일
- [ ] [작업 1]
- [ ] [작업 2]
- [ ] [작업 3]

---

## 관련 문서
- [[Projects/<% tp.system.prompt("프로젝트명", "BookMe-Backend") %>]]

#daily-log #<% tp.system.prompt("프로젝트 태그", "bookme-backend") %> #<% tp.system.prompt("기술 태그", "java") %>
