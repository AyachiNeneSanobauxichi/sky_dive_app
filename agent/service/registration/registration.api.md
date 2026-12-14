# registration api

## v1

> 信封、鉴权、`requestId`（同内容重试复用）、`revision` 见 auth api。预约资料结构（`BookingDetails` / `ReserverInfo`）见 reservations api。

### 扫码与读取

- `POST management/registration/scan`（`registration.add`），body `{ requestId; content: bookingId }` → `Participation`（扫码、手动登记、退出后继续登记共用；预约不存在 404）
- `POST management/members/scan-action`，body `{ requestId; code }` → `{ action: "ADMITTED" | "CHECK_REQUIRED" | "WITHDRAWN"; eligibility? }`
- `GET management/participations/{id}` → `Participation`
- `GET management/registration/bookings/{bookingId}` → `BookingDetails`（登记权限即可读）
- `GET management/registration/bookings/{bookingId}/gift-card` → `{ giftCard: GiftSettlement | null }`
- `GET management/registration/terms?locale=zh-cn|ja|en` → `{ locale; version /* sha256 */; documents: { privacy; terms; pledge }; revision }`

### 写入（`registration.modify`）

- `PUT management/participations/{id}/weight`，body `{ requestId; revision; weightKg /* 1–500，一位小数 */ }`
- `PUT management/participations/{id}/profile`，body `{ requestId; revision; bookingRevision; info: ReserverInfo }`
- `POST management/bookings/{bookingId}/documents/{documentId}`，multipart `kind`（`IDENTITY` / `SIGNATURE` / `REGISTRATION`）+ `file`（≤5 MiB）
- `PUT management/participations/{id}/documents`，body `{ requestId; revision; locale; termsVersion; identityDocumentId; identityBackDocumentId; signatureDocumentId; pdfDocumentId; signedAt; privacyConfirmed: true; termsConfirmed: true; pledgeConfirmed: true }`
- `PUT management/participations/{id}/payment`，body `{ requestId; revision; paid }`（false = 退款，撤销付款确认并重置登记资料）
- `PUT management/participations/{id}/admission`，body `{ requestId; revision; admit: true }`（已缴 + 书类已确认 + 到场时放行入池）

```ts
type Participation = {
  participationId; bookingId; businessDate; customerName; weight?;
  arrivedAt; paid: boolean; paymentConfirmedAt?;
  state: "ARRIVED" | "READY" | "ASSIGNED" | "COMPLETED" | "WITHDRAWN";
  revision; admittedAt?; documentsConfirmed: boolean; cameraRequired;
  confirmedWeightKg?; weightConfirmedAt?;
};
type GiftSettlement = { valid; reason?: "DELETED" | "OUTSIDE_ORDER_VALIDITY" | string; orderAt; faceAmount; deductedAmount; grossAmount; payableAmount };
```
