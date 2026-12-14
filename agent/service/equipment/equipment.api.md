# equipment api

## v1

> 信封、鉴权、`requestId`（同内容重试复用）、`revision`、删除策略见 auth api。分页 `{ items; page; size; total }`。

### 主伞池

- `GET management/main-parachutes?all=true` → `MainPoolItem[]`
- `GET management/main-parachutes/today-counts` → `{ accountId; name; count }[]`（叠伞员只返回本人）
- `PUT management/main-parachutes/{id}`，body `{ included; revision; physical; deletionFlag? }`（加入 / 移出）
- `POST management/workspace-files/{uploadId}?module=mainParachutes&name=packing.jpg&type=image/jpeg`，octet-stream 原始字节（同 id 重传幂等）
- `POST management/main-parachutes/{id}/packing`，body `{ requestId; photoId: uploadId; revision }`

### 伞具工程

- `GET management/equipment?query&category=ALL|TANDEM|STUDENT|RENTAL|PERSONAL&page&size` → 分页 `Gear`
- `GET management/equipment/{id}/engineering` → `Gear`
- `GET management/equipment/{id}/engineering/history?page&size` → 分页 `GearHistory`
- `PUT management/equipment/{id}`（新增与修改共用），body 为表单（camelCase；文件以 data URL base64 提交；`removedDocumentSlots`；`sourceHash` / `revision`；`requestId`）
- `POST management/equipment/{id}/engineering/repack`，body `{ requestId; sourceHash; revision; approved: true; confirmedRepackDate; note }`
- `DELETE management/equipment/{id}?sourceHash=`（物理删除，超管）
- `GET management/equipment/{id}/documents/{slot}` → 文件字节（客户端核对大小与 sha256）

```ts
type MainPoolItem = {
  id; brand; size; remarks?; available; included;
  status: "inUse" | "needsPacking" | "ready"; revision; packingToday;
  lastPackedAt?; lastPackedBy?; rigName?; containerPhoto?: GearDocument;
};
type Gear = {
  equipmentId; memberId?; memberName; loginNo?; sourceHash;
  submitted: GearSubmission; authority?: GearAuthority;
  pendingReview: boolean; category?; expiryBlocksFlight: boolean;
};
type GearAuthority = {
  eventId; action; approved; confirmedRepackDate?; repackDurationDays;
  repackValidUntil?; note; revision; engineerName; confirmedAt;
};
type GearDocument = { name; type; byteSize; sha256 };
```
