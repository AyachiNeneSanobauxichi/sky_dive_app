# members

## v1

> 对齐 CC `RemoteMembersView` / `RemoteMemberDetailView` / `RemoteMemberApplicationView` / `RemoteMemberPaymentView` / `RemoteMemberEligibilityView` / `RemoteSchoolEvaluationsView`。挂在登记模块下。

- **入口**：登记扫码页右上角「会员查询」→ 独立跳伞员 / 学员（`…/members/:memberType`）；会员扫码 `ADMITTED` / `CHECK_REQUIRED` → 资格页（`…/member/:memberId/eligibility`，需核对时带 `?admit=true`）。待办里的会员申请（第四期）也进会员详情。
- **会员查询**：姓名或会员编号搜索（提交生效，≤100 字）；卡片：昵称优先、设施使用号、书类审核状态；服务端分页「加载更多」，按 id 去重。
- **会员详情**（`…/:memberId`）：姓名、设施使用号、会员类型；「会员资格与当天健康」「学习评价」入口（学员转独立跳伞员后学习历史仍可看）；已成立权益（设施 / 保险截止日、历史回执提示）；最新申请就是当前结算版本时显示「查看申请资料」「前台缴费确认」；申请历史（新增 / 更新 · 版本、提交时间）。
- **申请详情**（`…/applications/:applicationId`）：版本、历史回执 / 历史版本只读提示；快照分组（基础信息、执照与履历〔学员无〕、紧急联系与医疗）；附件点开查看（图片缩放、PDF 预览）；审核记录。
  - 人工审核：当前版本 + `registration.modify`。模块（学员：基础 / 医疗 / 整份书类；独立跳伞员另有执照、装备）；整份书类只能通过；驳回须填备注（≤1000）；显示该模块当前结果；二次确认。改任何一项换请求号。
- **前台缴费**（`…/payment`）：说明；礼品券（抵扣前金额、有效性 / 无效原因、本单抵扣、应付）；已成立权益；有 `registration.modify` 时可勾设施费（独立跳伞员且待缴）/ 课程（首次课程赠送提示）/ 保险，各自显示原收费版本或"快照缺失不能确认"；备注；书类未审完 / 礼品券无效 / 未勾选时不能确认；缴费记录（操作人、时间、赠送成立、备注）。
- **资格与当天健康**（`…/eligibility`）：业务日（服务器）、可否入池及逐项原因；当天健康（良好 / 不适、确认时间、旧申请版本需重确认）；`registration.modify` 可确认良好 / 记录不适（二次确认）。扫码需核对时，良好确认后重新核对资格并自动放行入池。
- **学习评价**（`…/evaluations`）：科目、日期 · 航班号、结果、教练；全部打印（重新读全量后生成 PDF 预览 / 打印）；AFF 教练 / 教练 + `registration.modify` 可添加。
  - 详情（`…/evaluations/:evaluationId`）：可单条打印。
  - 添加（`…/evaluations/new`）：只列本人担任教练、学员参加且已完成的航班（默认第一班，选航班带出科目）；科目 / 结果 ≤160、学时 0–1440 分钟、评价 ≤6000；保存后永久保留。

会员服务中「禁飞」（需 `noFly.use`）进入单人禁飞页，见 `agent/service/no_fly/no_fly.md`。
