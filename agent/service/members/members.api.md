# members api

## v1

> 信封、鉴权、`requestId`（同内容重试复用）见 auth api。分页 `{ items; page; size; total }`。读取需 `registration.use`，写入需 `registration.modify`（缴费另需员工 / 管理员身份）。

### 会员与申请

- `GET management/members?type=funjump|school&query&page&size` → 分页 `MemberSummary`
- `GET management/members/{id}/settlement` → `SettlementPreview`
- `GET management/members/{id}/applications?page&size` → 分页 `{ applicationId; revision; kind: "REGISTER" | …; submittedAt; changedModules; legacyReceipt }`
- `GET management/members/{id}/applications/{applicationId}` → `{ applicationId; memberId; revision; snapshot? /* snake_case 原样 */; legacyReceipt; files: { fileId; category; fileName; contentType; byteSize; sha256 }[] }`
- `GET management/members/{id}/applications/{applicationId}/files/{fileId}` → 文件字节（客户端核对大小与 sha256）
- `GET …/applications/{applicationId}/reviews?page&size` → 分页 `{ eventId; module; decision; reason; actorName; completedAt }`
- `POST …/applications/{applicationId}/reviews`，body `{ requestId; applicationRevision; operationsRevision; module: BASIC_INFO|LICENSE_HISTORY|EQUIPMENT|MEDICAL_INFO|DOCUMENT; decision: APPROVED|REJECTED; reason /* ≤1000 */ }`

### 缴费

- `POST management/members/{id}/settlement`，body `{ requestId; applicationRevision; operationsRevision; facilityPaid; insurancePaid; coursePaid; note }`
- `GET management/members/{id}/settlements?page&size` → 分页 `{ eventId; paidAt; actorName; note; result: { facilityKind? /* "gift" = 赠送成立 */ } }`

### 资格与健康

- `GET management/members/{id}/eligibility` → `Eligibility`
- `PUT management/members/{id}/health`，body `{ requestId; businessDate; applicationRevision; operationsRevision; revision; healthy }`
- `POST management/members/{id}/admissions`，body `{ requestId; applicationRevision; operationsRevision; healthRevision }`
- `POST management/members/scan-action`（登记扫码），返回 `{ action; participation?; eligibility? }`

### 学习评价

- `GET management/members/{id}/school-evaluations?page&size` → 分页 `Evaluation`
- `GET management/members/{id}/school-evaluations/{evaluationId}` → `Evaluation`
- `GET management/members/{id}/school-evaluations/candidates?page&size` → 分页 `{ flightId; businessDate; flightNumber; subject; revision }`
- `POST management/members/{id}/school-evaluations`，body `{ requestId; flightId; flightRevision; subject /* ≤160 */; result /* ≤160 */; lessonMinutes /* 0–1440 */; comments /* ≤6000 */ }`

```ts
type MemberSummary = {
  memberId; loginNo; registrationType: "funjump" | "school"; name; nickname?;
  memberStatus; applicationRevision; operationsRevision; documentReviewedAt?;
};
type SettlementPreview = {
  memberId; registrationType; applicationRevision; operationsRevision;
  documentsApproved; facilityPending; insurancePending; coursePending; giftPending;
  giftCard?: GiftSettlement; payableAmount?;
  facilityOrigin?: Origin; insuranceOrigin?: Origin; courseOrigin?: Origin;
  facility: { establishedEndDate?; legacyReviewRequired; moduleReviews: Record<string, { status: 0 | 1 | 2 }> };
  insurance: { establishedEndDate? };
};
type Eligibility = {
  memberId; loginNo; name; nickname?; registrationType; businessDate;
  applicationRevision; operationsRevision; qualificationPassed; eligibleForPool;
  issues: string[]; health?: { applicationRevision; healthy; revision; confirmedAt };
};
type Evaluation = {
  id; memberId; flightId; businessDate; flightNumber; studentName; loginNo;
  instructorName; subject; result; lessonMinutes; comments; createdAt;
};
```
