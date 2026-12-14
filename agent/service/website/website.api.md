# 网页管理（website）接口文档

## v1

| 用途 | 方法 | 路径 |
| --- | --- | --- |
| 公告列表 | GET | `management/website-notices` → `[{id, date, isVisible, linkURL, chinese/english/japanese:{category, content, linkText}, revision}]` |
| 保存公告 | PUT | `management/website-notices/{id}`（同上去掉 id） |
| 删除公告 | DELETE | `management/website-notices/{id}?revision&physical&deletionFlag` |
| 活动列表 | GET | `management/website-events` → `[{id, isVisible, chinese/english/japanese:{title, posterId, prices:[{id, category, item, price, note}], terms}, revision}]` |
| 保存活动 | PUT | `management/website-events/{id}` |
| 上传海报 | POST | `management/website-events/posters/{uuid}`（octet-stream，≤8MB）→ `{id}` |
| 海报预览 | GET | `management/website-events/posters/{id}`（图片字节） |
| 维护列表 | GET | `management/page-maintenance` → `[{id, pageURL, pagePath, startsAt, endsAt, enabled, revision}]` |
| 保存维护 | PUT | `management/page-maintenance/{id}` `{pageURL, startsAt, endsAt, enabled, revision}` |
| 删除维护 | DELETE | `management/page-maintenance/{id}?revision&physical&deletionFlag` |
