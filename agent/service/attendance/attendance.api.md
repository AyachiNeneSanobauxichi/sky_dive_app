# 出勤（attendance）接口文档

## v1

| 用途 | 方法 | 路径 |
| --- | --- | --- |
| 月内出勤 | GET | `management/attendance?from&to&page&size` → 分页 `{attendanceId, accountId, displayName, businessDate, planned, checkedInAt?, revision}` |
| 预计出勤 | PUT | `management/attendance/{accountId}/{day}` `{requestId, planned, revision}` |
| 今日打卡 | POST | `management/attendance/check-in` `{requestId}` |
| 当日人员 | GET | `management/attendance/daily-records/people?day` → `[{accountId, displayName}]`（review） |
| 工作记录 | GET | `management/attendance/daily-records?accountId&day` → `{accountId, businessDate, counts:[{identity, unit, count}]}` |

`unit` ∈ JUMP / GROUND / FLIGHT / PACK；响应的人、日期或单位不符视为异常。
