# reservations api

## v1

> 信封、鉴权、`requestId`（UUID，同内容重试复用）、`revision`（乐观锁）、删除 Mutation 见 auth api。时刻是带 `+09:00` 的 ISO-8601。分页 `{ items; page; size; total }`，客户端按 100 一页读完。

### 航线（slot）

- `GET management/slots?from=yyyy-MM-dd&to=yyyy-MM-dd&baseId=` → `Slot[]`
- `POST management/slots`（`reservations.add`）/ `PUT management/slots/{loadId}`（`reservations.modify`），body `SlotForm` → `Slot`
- `GET management/slots/{loadId}/deletion-preview?physical=&deletionFlag=` → `SlotDeletionPreview`
- `DELETE management/slots/{loadId}`，body `{ requestId; revision; token; physical; deletionFlag }`
- `GET management/slots/{loadId}/bookings?page=&size=` → 分页 `BookingSummary`
- `POST management/slots/{loadId}/contact-mail`，body `{ requestId; bookingIds: string[]; subject; body }`

```ts
type Slot = {
  loadId: number; planeNo: string; startAt: string; endAt: string;
  capacity: number; cameraCapacity: number; status: 1 /* 开放 */ | 2 /* 关闭 */;
  pricingDayType: 1 | 2 | 3 | 4 | 5 | 6; // 自动 / 平日 / 节假日 / 特别一~三
  revision: number; bookedPeople: number; bookedCamera: number;
  baseId?: string; aircraftId?: string; baseName?: string; aircraftName?: string;
};
type SlotForm = Omit<Slot, "loadId" | "bookedPeople" | "bookedCamera" | "baseName" | "aircraftName"> & { requestId: string };
type SlotDeletionPreview = { loadId; revision; token; mode: "PHYSICAL" | "LOGICAL"; status; members: { customerName }[] };
```

### 预约（booking）

- `GET management/bookings?from=&to=&name=&page=&size=&baseId=` → 分页 `BookingSummary`
- `GET management/bookings/{id}` → `BookingDetails`
- `PUT management/bookings/{id}`（`reservations.modify`），body `{ requestId; revision; loadId; info: ReserverInfo; changeCount? /* 仅超级管理员 */ }`
- `DELETE management/bookings/{id}`，body 删除 Mutation（scope = cancellation）
- `GET / PUT management/bookings/{id}/remarks`，body `{ content /* ≤10000 */; revision }`
- `PUT management/bookings/{id}/section`，body `{ requestId; revision; section: 1 顾客 | 2 待联系 }`
- `GET management/bookings/overdue?page=&size=` → 分页 `OverdueBooking`
- `POST management/bookings/{id}/no-show`，body `{ requestId; revision }`

```ts
type BookingSummary = {
  bookingId; loadId; planeNo; customerName; birthday?; email?; phone?; weight?;
  bookingStatus: 1 /* 已预约 */ | 2 /* 已完成 */ | 9 /* 爽约 */; changeCount; cameraCount;
  groupId; groupName?; section: 1 | 2; revision; startAt; endAt;
};
type ReserverInfo = {
  course: 1 | 2; cameraNumber: number /* 0–10 */; userName; userNameKana?; phone?; email?;
  gender?: 1 | 2; birthDate?: string; height?; weight?; bloodType?; postalCode?; address?;
  emergencyContactName?; emergencyContactPhone?; emergencyContactRelationship?: 1 | 2 | 3 | 4;
  emergencyContactAddress?; transport?: 1 | 2; otherDisease?;
};
type BookingDetails = { booking: BookingSummary; info: ReserverInfo; billingAmount?; depositAmount?; depositStatus?; cancelDisabled: boolean };
type OverdueBooking = { bookingId; customerName; phone?; planeNo; revision; startAt };
```

### 素材（media）

- `GET management/bookings/{id}/media` → `MediaOverview`
- `POST management/bookings/{id}/media/{assetId}`，body `{ fileName; contentType; byteSize; sha256 }` → `MediaAsset`（同 assetId 重复登记即续传）
- `PUT management/bookings/{id}/media/{assetId}/content?offset=`，`application/octet-stream` 分片 → `MediaAsset`
- `POST management/bookings/{id}/media/{assetId}/{complete|retry|cancel}`，body `{}`
- `POST management/bookings/{id}/media/deliveries`，body `{ requestId; assetIds }`

```ts
type MediaOverview = { customerName; configured: boolean; maximumFileBytes; chunkBytes; assets: MediaAsset[]; deliveries: { deliveryId; state; createdAt? }[] };
type MediaAsset = { assetId; fileName; contentType; byteSize; sha256; receivedBytes; state: "RECEIVING" | "QUEUED" | "UPLOADING" | "READY" | "CANCELLED" | "FAILED" };
// delivery.state：SENT* → 已发送；PENDING / RUNNING / RETRY → 排队中；CANCELLED；其他 → 需人工确认
```

## v2

- `POST management/registration/scan`（`registration.add`），body `{ requestId; content: bookingId }` → `Participation`（手动登记，见 registration api）
