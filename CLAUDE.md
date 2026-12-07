# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

사내 「할 일 게시판」 — Java 21 · Spring Boot 4.2 API(Gradle 래퍼) + React 19(Vite) 화면. 클로드 코드 기반 개발 자동화 실습 저장소다.

## 명령

```bash
npm install          # 화면(web) 패키지 — 처음 1번
npm run dev          # API(3000, gradlew bootRun) + 화면(5173) 동시 실행
./gradlew bootRun    # API 만
npm run dev:web      # 화면만
npm run build:web    # web/dist 로 빌드
./gradlew test       # 전체 테스트 (Windows: gradlew.bat test)
./gradlew compileJava compileTestJava   # 컴파일만 (린터 없음)

./gradlew test --tests 'tomato.DueTest'                      # 테스트 클래스 1개
./gradlew test --tests 'tomato.DueTest.yesterdayIsOverdue'   # 테스트 1개 (@DisplayName 이 아니라 메서드 이름)
```

Gradle toolchain 은 정확히 Java 21 을 요구한다(더 높은 버전으로 대신하지 않는다).

## 항상 지킬 규칙

- 코드 주석 · 테스트 이름(`@DisplayName`) · 오류 메시지 · 커밋 메시지는 한국어로 쓴다.
- 마감일은 `'YYYY-MM-DD'` 문자열로 저장하고, 판정은 로컬 날짜 기준이다.
- 상태는 `todo` · `doing` · `done` 3개뿐이다.
- 문서와 코드가 다르면 조용히 한쪽에 맞추지 말고 어느 쪽이 맞는지 먼저 확인한다.

## 상세 문서

- 구조 — 모듈, 메모리 저장소, 기동 순서 · 환경 변수, 마감일 판정 공유, 오류 처리: @docs/architecture.md
- 할 일 규칙 — 제목 길이, 「기한 지남」 기준: @docs/tasks.md
- 알림 메일 — 하루 전 알림, outbox, 수동 실행, 끄는 법: @docs/notify.md
- 테스트 작성 규칙: @docs/testing.md
