# 待办（pending_items）接口文档

## v1

| 用途 | 方法 | 路径 |
| --- | --- | --- |
| 工作区 | GET | `management/workspace?includeApplications=false` → `{memos, dependencies, pins, …}` |
| 通知分页 | GET | `management/workspace/notices/page` |
| 申请分页 | GET | `management/workspace/applications/page` |
| 移除本人展示 | DELETE | `management/workspace/pending/{NOTICE|MEMO|DEPENDENCY|APPLICATION|MAIL}/{id}` |
| 通知已读 | PUT | `management/workspace/notices/{id}/read` `{value}` |
| 发布通知 | PUT | `management/workspace/notices/{id}` `{title, content, revision:0}` |
| 置顶 | PUT | `management/workspace/pins/{id}` `{value}` |
| 个人事项 | PUT | `management/workspace/memos/{id}` `{title, content, revision}` |
| 依赖 | PUT | `management/workspace/dependencies/{id}` `{title, content, recipientIds, revision}` |
| 依赖完成 | PUT | `management/workspace/dependencies/{id}/completion` `{value}` |
| 接收人 | GET | `management/workspace/recipients` |
| 邮件分页 / 单封 | GET | `management/contact-inbox/page`、`management/contact-inbox/{id}` |
| 收件同步 | POST / GET | `management/contact-inbox/sync-jobs` `{requestId}` → `{id, status, errorMessage}`；`…/sync-jobs/{id}` |
| 已读 / 已处理 | PUT | `…/{id}/read` `{value}`；`…/{id}/handled` `{value, revision}` |
| 转个人事项 | POST | `…/{id}/memo` |
| 回复 / 记录 | POST / GET | `…/{id}/reply` `{requestId, body}` → `{id, status}`；`…/{id}/replies` |
