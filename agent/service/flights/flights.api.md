# flights api

## v1

> 信封、鉴权、`requestId`（UUID，同内容重试复用）、`revision`（乐观锁）、删除 Mutation 见 auth api。时刻是带 `+09:00` 的 ISO-8601。

### 航班

- `GET management/flights?from=yyyy-MM-dd&to=yyyy-MM-dd` → `Flight[]`
- `GET management/flights/{id}` → `Flight`
- `POST management/flights`（`flights.add`）/ `PUT management/flights/{id}`（`flights.modify`），body `FlightForm` → `Flight`
- `DELETE management/flights/{id}`（`flights.delete`），body 删除 Mutation

```ts
type Flight = {
  id: string; flightNumber: number; businessDate: string;
  baseId: string; baseName: string; aircraftId: string; aircraftName: string;
  movementAt?: string; departureAt?: string; expectedReturnAt?: string;
  flightHeight: number; maximumPeople: number; maximumLoadKg: number; requiredPilots: number;
  includesPilotWeight: boolean; includesEquipmentWeight: boolean; equipmentWeightKg: number;
  phase: "PLANNED" | "BOARDING" | "AIRBORNE" | "COMPLETED" | "NOT_FLOWN";
  cancellationStatus: number; revision: number;
};
type FlightForm = Omit<Flight, "id" | "flightNumber" | "baseName" | "aircraftName" | "phase" | "cancellationStatus"> & { requestId: string };
```

### 选项

`GET management/options/{locations|aircraft}` → `{ id; name; shortCode?; enabled; revision }[]`

### 名单

- `GET management/flights/{id}/roster` → `Roster`
- `PUT management/flights/{id}/roster`，body `{ requestId; revision; members: MemberInput[]; tandemPairs; cameraPairs }` → `Roster`（整体写，其他成员原样带回）
- `PUT management/flights/{id}/teams`，body `{ requestId; revision; memberIds: string[] }` → `Roster`
- `PUT management/flights/{id}/teams/{teamId}/dissolve`，body `{ requestId; revision }` → `Roster`
- `DELETE management/flights/{id}/members/{memberId}`，body 删除 Mutation → `Roster`
- `PUT management/flights/{id}/phase`，body `{ requestId; revision; phase; reason: null }` → `Roster`
- `PUT management/flights/{id}/reopen`，body `{ requestId; revision }` → `Roster`

```ts
type Roster = {
  flightId: string; revision: number; phase: string;
  members: RosterMember[];
  tandemPairs: { visitorMemberId; instructorMemberId }[];
  cameraPairs: { visitorMemberId; cameraMemberId }[];
  validation: { boardingCount: number; loadKg: number; pilotCount: number; issues: string[] /* FL002 载重, FL004 飞行员, FL005 双人伞, FL006 摄像, FL012 主伞 */ };
  refundReviewRequired: boolean;
  teams?: { id; number; memberIds: string[] }[];
};
type RosterMember = {
  memberId; kind: "VISITOR" | "STAFF" | "PLACEHOLDER" | "FUNJUMP" | "SCHOOL";
  bookingId?; participationId?; accountId?; placeholderId?; displayName; identity?;
  boarding: boolean; weightKg: number; cameraRequired: number; equipmentId?;
  height?; gender? /* 1 男 2 女 3 其他 */; groupName?; paid?; fsId?; fsParticipationId?; nickname?; avatarURL?;
};
type MemberInput = Pick<RosterMember, "memberId" | "kind" | "bookingId" | "accountId" | "placeholderId" | "identity" | "boarding" | "weightKg" | "equipmentId" | "fsId" | "fsParticipationId">;
```

### 准备池

- `GET management/flight-staff?day=` → `{ id; displayName; identities: string[]; checkedIn; height?; weight?; gender?; nickname?; avatarURL? }[]`
- `GET management/flights/{id}/main-parachutes` → `{ id; brand; available; included; status /* ready 可选 */ }[]`
- `GET management/participations?day=&readyOnly=true&page=&size=100` → 分页游客参与；能入池 = `READY` 且已缴费、已确认付款、已确认文件、已入场。
- `GET management/member-participations?day=&page=&size=` → 分页会员参与 `{ id; memberId; registrationType; name; weightKg?; nickname? }`
