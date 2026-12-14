# 业务交流（communication）接口文档

## v1

| 用途 | 方法 | 路径 |
| --- | --- | --- |
| 消息分页 | GET | `management/communication/messages/page?group&page&size` |
| 群成员 | GET | `management/communication/people?group` → `[{id, name}]` |
| 发送 | PUT | `management/communication/messages/{requestId}` `{group, content ≤2000, fileIds ≤10, mentionIds ≤100}` |
| 撤回 | DELETE | `management/communication/messages/{id}?revision` |
| 上传附件 | POST | `management/workspace-files/{id}?module=communication&name&type`（octet-stream）→ `{id, name, contentType, byteSize, sha256}` |
| 下载附件 | GET | `management/workspace-files/{id}/content` |

消息：`{id, senderId, senderName, group, content, recalled, revision, createdAt, files}`。
