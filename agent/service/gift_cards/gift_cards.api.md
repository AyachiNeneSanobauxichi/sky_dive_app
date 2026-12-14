# 礼品券（gift_cards）接口文档

## v1

字段为 snake_case；原始 / 修正口径由服务端按本人操作模式决定。

| 用途 | 方法 | 路径 | 权限 |
| --- | --- | --- | --- |
| 官网开关 | GET / PUT | `management/gift-cards/feature`（PUT `{requestId, revision, enabled}`） | use / modify |
| 分页列表 | GET | `management/gift-cards/page?page&size` | use |
| 合计 | GET | `management/gift-cards/totals` | use |
| 导出未售出 | GET | `management/gift-cards/export-unsold` → `{filename, content}` | use |
| 记录 | GET | `management/gift-cards/{id}/history` | use |
| 批量生成 | POST | `management/gift-cards/batch` `{requestId, quantity(1–100), card}` | add |
| 编辑 | PUT | `management/gift-cards/{id}` `card` | modify |
| 确认售出 | POST | `management/gift-cards/{id}/sold?revision=` | modify |
| 删除 | DELETE | `management/gift-cards/{id}?revision&physical&deletionFlag` | delete |

`card` = `{faceAmount, saleAmount（整数 0–9999999999）, validFrom, expiresAt（排他上界）, platform ≤50, note ≤1000, enabled, revision}`。
