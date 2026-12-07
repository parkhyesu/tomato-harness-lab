# 구조

자바 코드는 `src/main/java/tomato/` 아래에 있고, 패키지 하나가 모듈이다.

## 모듈

| 패키지 | 맡는 일 |
|---|---|
| `server/` | 조립 — `TomatoApplication`(main), `EnvLoader`(`.env`), `Seed`(예시 데이터), `RequestLogFilter`(요청 로그), `ErrorHandler`(500), `ServerLog`(`logs/server.log`) |
| `tasks/` | 할 일 저장 · 상태 변경(`TaskService`), 마감일 판정(`Due`), 목록 응답(`TaskView`), `TasksController` |
| `notify/` | 알림 메일 — @docs/notify.md |
| `comments/` | 댓글 — `CommentService` 만 있고 HTTP 로 노출되지 않는다 |
| `files/` | 첨부파일 — `/api/tasks/{id}/files` 로 base64 JSON 본문을 받아 `data/uploads/` 에 쓴다 |
| `web/`(저장소 루트) | Vite 루트. 화면은 `web/src/App.tsx` 한 파일. `/api` 는 3000 으로 프록시한다 |

`tasks` ↔ `notify` 는 서로 의존한다. `TaskService.updateStatus` 가 `NotifyService` 를 부르고, `NotifyService` 는 `TaskService` · `Due` 를 쓴다.

## 서비스와 저장소

`TaskService` · `NotifyService` · `CommentService` · `UploadService` · `Mailer` 는 스프링 빈이 아니라 `static` 메서드 모음이다. 저장소도 각 클래스의 `static` 메모리 리스트라 서버를 끄면 사라진다. 스프링이 관리하는 것은 컨트롤러 · `RequestLogFilter` · `ErrorHandler` 뿐이다.

## 기동 순서와 환경 변수

`TomatoApplication.main`:

1. `EnvLoader` 가 `.env` 를 읽어 시스템 속성에 넣는다(이미 있는 환경 변수는 덮어쓰지 않는다).
2. `ServerLog`(파일 로그)와 `Mailer` 콘솔 출력을 켠다.
3. `Seed` 가 오늘 기준 예시 할 일 6개를 넣는다.
4. Spring 을 띄운다(`PORT`, 기본 3000). `tomato` 아래 전체를 스캔한다.

설정 값은 환경 변수 → `.env` → 기본값 순서로 읽는다.

## 마감일 판정 공유

마감일 판정은 `tasks/Due` 한 곳에 있다. `GET /api/tasks` 응답(`TaskView`)의 `daysLeft` · `overdue` 와 알림 메일이 같은 판정을 쓴다.

- 화면은 날짜를 직접 계산하지 않고 `daysLeft` · `overdue` 를 그대로 표시한다.
- 판정을 바꾸면 화면 표시와 메일이 함께 바뀐다.
- 화면에 마감 관련 표시를 더하려면 `App.tsx` 에서 계산하지 말고 `TaskView` 에 필드를 더한다.

## 오류 처리

- 입력 오류: `tasks/ValidationError` 를 던지면 `TasksController` 의 `@ExceptionHandler` 가 400 `{ "error": … }` 로 바꾼다.
- 그 밖의 예외: `server/ErrorHandler`(`@RestControllerAdvice`)가 `logs/server.log` 에 스택을 남기고 500 `{ "error": "서버 오류" }`.
- 없는 경로(404) 같은 스프링 기본 응답은 그대로 둔다.
