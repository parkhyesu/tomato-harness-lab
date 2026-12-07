# 알림 메일

- 마감 알림은 마감 하루 전에 보낸다. 「기한 지남」 메일의 기준은 @docs/tasks.md 를 따른다. 완료(`done`)한 할 일에는 보내지 않는다.
- `notify/Mailer.java` 는 실제로 보내지 않는다. 보낸 메일을 메모리 outbox 에 쌓고 콘솔에 `[mail]` 로 찍는다. `Mailer.sentMails()` 로 확인한다.
- 받는 사람은 `TEAM_MAIL` 하나다.
- 매일 아침 알림을 돌리는 스케줄러는 없다. `POST /api/notify/run` 이 그 자리를 대신한다.
- `GET /api/notify/preview?date=YYYY-MM-DD` 는 보내지 않고 그날 아침 9시 기준 결과만 보여 준다.
- 상태 변경 메일은 `TaskService.updateStatus` 가 `NotifyService.notifyStatusChange` 를 불러 보낸다. 상태가 실제로 바뀐 때만 보낸다.
- `.env` 의 `NOTIFY_ENABLED=false` 면 일일 알림과 상태 변경 알림이 모두 꺼진다.
