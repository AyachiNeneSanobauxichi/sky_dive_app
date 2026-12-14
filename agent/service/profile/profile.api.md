# profile api

## v1

### 修改本人资料

`PUT management/profile`

```ts
{
  profileFieldsPresent: true;   // 身高 / 体重 / 性别随本次保存（null 即清空）
  displayName: string;          // 必填，≤100
  nickname: string;             // ≤100
  phone: string;                // ≤30
  revision: number;             // 账号版本号，不一致返回 409 MG003
  height: number | null;        // 1–300
  weight: number | null;        // 1–500
  gender: 1 | 2 | 3 | null;
  publicFieldsPresent: bool;    // 有官网公开权时 true，并带 jumpCount / biography / avatarBase64 / removeAvatar
  removeAvatar: false;
  managementEnabled: bool?;     // 可用管理模式时提交开关，否则 null（不动）
}
```

- 读取本人资料见 `agent/service/auth/auth.api.md` v3（`GET management/profile`）。
