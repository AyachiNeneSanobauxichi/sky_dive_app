# 选项设置（option_settings）接口文档

## v1

| 用途 | 方法 | 路径 |
| --- | --- | --- |
| 地点 / 机型列表 | GET | `management/options/{locations\|aircraft}?includeDisabled=true` → `[{optionId, name, shortCode, enabled, revision, photoURL}]` |
| 保存选项 | PUT | `management/options/{kind}/{id}` `{requestId, name≤100, shortCode≤20, enabled, revision, photoBase64}`（仅地点可带照片；新建地点必须带） |
| 删除选项 | DELETE | `management/options/{kind}/{id}`，**请求体** `{requestId, revision, physical, deletionFlag}` |
| 地点照片 | GET | `photoURL`（`/calendar/locations/{id}/photo?v=`，去掉前导 `/` 后请求） |
| 商品列表 | GET | `management/products` → `[{id, itemCode, itemName, itemType, itemVariant, priceExclTax, taxRate, priceInclTax, revision}]` |
| 保存商品 | PUT | `management/products/{id}`（新建 id=0）`{itemCode, itemName≤200, itemType 1–3, itemVariant 1–5, priceExclTax(2位小数), taxRate 0–1(4位小数), revision}` |
| 删除商品 | DELETE | `management/products/{id}?revision&physical&deletionFlag` |
| 读取文书 | GET | `management/document-publications/{zh-cn\|en\|ja}` → `{locale, version, documents:{privacy, terms, pledge}, revision}` |
| 发布文书 | PUT | 同上 `{requestId, revision, privacy, terms, pledge}`（各 ≤100000）→ 新版本 |
| 保存身份 | PUT | `management/identities/{code}` `{labels:{zh-cn, en, ja}, revision}`（新建 code 用 UUID） |
| 删除身份 | DELETE | `management/identities/{code}?revision&physical&deletionFlag` |

身份列表来自 `management/rules` 的 `staffIdentities[]`（含 `revision`），修改后刷新会话。
