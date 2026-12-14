# 账号管理（accounts）接口文档

## v1

| 用途 | 方法 | 路径 |
| --- | --- | --- |
| 账号分页 | GET | `management/accounts/page?page&size` → `{items:[AccountView], page, size, total}` |
| 保存账号 | PUT | `management/accounts/{id}`（新建 id 用 UUID）→ `AccountView` + 仅新建时 `temporaryPassword` |
| 删除账号 | DELETE | `management/accounts/{id}?revision&physical&deletionFlag` |
| 取消赋权 | PUT | `management/accounts/{id}/authorization/revoke` `{revision}` → `AccountView` |
| 员工头像 | GET | `avatarURL`（仅 `management/staff-profiles/` 或 `staff-profiles/` 前缀） |

`AccountView`：`{accountId, loginName, displayName, nickname, phone, allowsScreenshots, enabled, validFrom, validUntil,
revision, identities[], modulePermissions{module:[op]}, height, weight, gender, jumpCount, biography, avatarURL}`。

保存表单：上述可编辑字段 + `issueInitialPassword`（新建 true）、`password`（已有账号改密，12–72，留空不改）、
`profileFieldsPresent: true`、`publicFieldsPresent`（被编辑账号有官网公开权时 true，才带 `jumpCount / biography / avatarBase64 / removeAvatar`）。
`loginName` 须匹配 `^[A-Za-z0-9._@-]{3,64}$`，`identities` 1–14 个。
