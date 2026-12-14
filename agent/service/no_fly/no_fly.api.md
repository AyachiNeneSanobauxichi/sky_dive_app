# 禁飞管理（no_fly）接口文档

## v1

| 用途 | 方法 | 路径 | 权限 |
| --- | --- | --- | --- |
| 禁飞名单 | GET | `management/no-fly?activeOnly=true&page&size` | noFly.use |
| 搜索会员 | GET | `management/no-fly/members?query&page&size` | noFly.use |
| 会员禁飞状态 | GET | `management/members/{memberId}/no-fly` | noFly.use |
| 设置 / 修改 | PUT | `management/members/{memberId}/no-fly` `{requestId, revision, effectiveFrom, note}` | add（未生效）/ modify（已生效） |
| 取消 | POST | `management/members/{memberId}/no-fly/revoke` `{requestId, revision}` | noFly.delete |

状态：`{memberId, legacySuspended, rule?: {effectiveFrom, active, note, revision}}`；`effectiveFrom <= 今天` 且 active 即禁飞中。
