# statistics api

## v1

> 信封、鉴权、`requestId` 见 auth api。日期均为东京营业日 `yyyy-MM-dd`。

- `GET management/statistics/mode` / `PUT management/statistics/mode`，body `{ corrected }` → `{ corrected; managementEnabled; managementAvailable }`
- `GET management/statistics?from&to` → `{ summary: Summary; staff: StaffLine[]; … }`
- `PUT management/statistics/display-values`，body `{ requestId; accountId; identity /* 出勤行为 "" */; from; to; attendanceDays; workJumps; benefitJumps; drivingCount; flightDays /* 0–999999 */; revision }`
- `GET management/statistics/finance?from&to` → `FinanceReport`
- `GET management/statistics/finance/comparison?from&to` → `{ original: FinanceReport; corrected: FinanceReport; absoluteDifference }`
- `PUT management/statistics/finance/items/{id}`，body `{ name /* ≤100 */; direction: INCOME | EXPENSE }`
- `PUT management/statistics/finance/items/{itemId}/{day}`，body `{ amount /* ≥0 */; fileId?; revision }`
- `PUT management/statistics/finance/rates/{TANDEM|CAMERA|PACKING}`，body `{ amount; revision }`
- `GET management/statistics/export?from&to` → `{ filename; content /* CSV */ }`
- `GET management/statistics/unify-preview?auditFrom&auditTo` → `SyncPreview`
- `POST management/statistics/unify`，body `{ requestId; from; to; previewToken; reason: ""; auditFrom?; auditTo? }`
- `POST management/workspace-files/{uploadId}?module=statistics&name&type`（octet-stream）→ `{ id; name; contentType; byteSize; sha256 }`
- `GET management/workspace-files/{id}/content` → 文件字节

```ts
type Summary = { plannedCustomers; completedCustomers; totalFlights; completedFlights; workJumps; benefitJumps; completionPercent };
type StaffLine = { accountId; name; identity?; attendanceDays; workJumps; benefitJumps; drivingCount; flightDays; overridden?; adjustmentRevision? };
type FinanceCell = { day; amount; fileId?; fileName?; submittedBy?; revision };
type FinanceReport = {
  days: string[];
  metrics: { key; itemId? /* 自定义项 */; title; direction; cells: FinanceCell[] }[];
  total: FinanceCell[]; totalAmount; rates: { code; amount; revision }[];
  missingPriceSnapshots; original: boolean;
};
type SyncPreview = {
  from; to; token; retainedCancelledSlots;
  records: { kind: "BOOKING" | "FLIGHT" | "MEMBER" | "GIFT_CARD" | "SLOT"; id; day; label; identity? }[];
  ordinary: Summary; original: Summary;
  auditFrom?; auditTo?; administratorRecordCount?;
};
```
