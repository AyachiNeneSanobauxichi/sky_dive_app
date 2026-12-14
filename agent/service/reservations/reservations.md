# reservations

## v1

> 对齐 CC `RemoteReservationsView` / `RemoteSlotRosterView` / `RemoteBookingDetailView` / `RemoteBookingEditView` / `RemoteOverdueBookingsView` / `RemoteBookingMediaView`。时刻按东京营业日解释与显示（24 小时制）。

- **预约页**（底栏 `/reservations`，或「其他业务」`/profile/modules/reservations`），需 `reservations` 权限：
  - 顶部搜索顾客姓名（250ms 防抖）；有关键字时只显示顾客结果（可滑动取消 / 删除，点进详情）。
  - 筛选：开放 / 关闭切换、地点（全部 + 各地点）、开始 / 结束日期；「添加航线」需 `reservations.add`。
  - 「未到场顾客」入口卡（有数量时显示）。
  - 航线卡：时刻、机号、已订 / 容量、摄像已订 / 容量、价格类型；铅笔进修改。滑动删除航线时先进删除确认页（显示受影响顾客），不在列表上二次确认。
  - 四态：骨架、错误（重试）、空（"没有航线" + 添加引导）、有数据。
- **新建 / 修改航线**（`…/slots/new`、`…/slots/:loadId/edit`）：开放开关、地点、日期、时刻（已有预约时锁定）、人数（1–500）、摄像（0–1000）、机型、价格类型（显示当天实际生效的类型）。无 `unlimited` 权限只能选今天前后 7 天。新建机号 = 机型 id 前 8 位。同内容重试复用请求号；未保存离开要确认。
- **航线名单**（`…/slots/:loadId`）：可折叠航线信息；顾客区 / 待联系区；长按已预约顾客在两区间移动；「选择」→ 多选 / 全选 → 发联系邮件（主题 + 正文）；滑动取消 / 删除预约；点顾客进详情。
- **删除航线确认**（`…/slots/:loadId/delete?mode=`）：先取预览（受影响顾客名单 + token），确认后删除。
- **顾客详情**（`…/bookings/:bookingId`）：摘要卡（点开看小组、取消标志、变更次数、航线、日期、应付金额；滑动取消 / 删除）、课程、个人信息、紧急联系人、交通与备注、人员备注（`reservations.modify` 可改，≤10000 字）、已完成且有 `flights.executedUse` 时进入素材交付；已预约且可修改时右上角「编辑」。
- **修改预约**（`…/bookings/:bookingId/edit`）：变更次数（仅超级管理员）、航线（今天起 7 天）、摄像数量 0–10（决定课程）、个人信息、紧急联系人、交通、备注。冲突时提示服务端原因。
- **未到场**（`…/overdue`）：超时未签到的预约；「选择」后批量标记爽约（逐条提交，遇错停止，已成功的保留）。
- **素材交付**（`…/bookings/:bookingId/media`，航班名单里是 `…/:flightId/media/:bookingId`）：
  - 选 JPEG / PNG / MP4 / MOV → 存为本机草稿（按账号隔离，校验大小 / 格式 / 数量 ≤100）；「上传」按服务端分片大小续传，完成后通知服务端转存云盘。
  - 服务端进度：接收中（进度条）、等待转存、转存中、就绪、已取消、失败（可重试）；可取消。
  - 有处理中的素材 / 排队邮件时每 4 秒刷新。全部就绪且无草稿才可发交付邮件（需确认，同次发送重试复用请求号）。

## v2

- **顾客详情 · 手动登记**：有 `registration.add` 时显示「手动登记」+ 说明；仅当天、已预约或爽约的预约可点。成功后进入现场登记详情（`…/bookings/:bookingId/participations/:participationId`，见 registration v1）；失败重试复用请求号。
- 修改预约与现场资料修正共用资料字段组件。
