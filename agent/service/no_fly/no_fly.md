# 禁飞管理（no_fly）页面文档

## v1

对齐 CC `RemoteMemberNoFlyListView` / `RemoteMemberNoFlyView` / `NoFlyPersonLayout`。

- 入口：模块 `noFly`（其他业务）；会员详情「禁飞」（需 `noFly.use`）。
- 列表页：默认展示生效中的禁飞（分页 50，加载更多）；搜索框按姓名 / 昵称 / 设施使用号查询（≤100 字，回车提交，清空回到名单）。
- 卡片：头像首字、姓名、昵称、设施使用号；状态 未禁飞 / 禁飞待生效 / 禁飞（红）。
  - 禁飞日期默认今天，备注 ≤1000 字。
  - 未禁飞 →「禁飞」（`noFly.add`）；已设置 →「保存」（`noFly.modify`）+「取消禁飞」（`noFly.delete`）。
  - 设置与取消各持有 requestId，失败重试复用，成功换新；写入带 revision。
  - 旧系统停用标记显示红色提示。
- 说明文案：从所选日期起禁飞，直到手动取消；期间无法扫码登记、添加航班或组队。
