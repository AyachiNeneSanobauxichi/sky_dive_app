# 选项设置（option_settings，模块 optionSettings）页面文档

## v1

对齐 CC `OptionsSettingsView`。全部子页共用 `optionSettings` 的 use / add / modify / delete 权限。

- 母页：业务选项（跳伞地点、飞机、商品、现场文书）+ 人员与权限（身份设置、创建账号与赋权）。
- 跳伞地点 / 飞机（`drop-zones` / `aircraft`）：含停用项（标「不可用」）；地点显示照片圆图与简写。
  点按编辑（`modify`），滑动删除（`delete`，地点用 location 删除口径），右上角新增（`add`）。
  编辑（全屏对话框）：地点简写 ≤20、名称 ≤100、可用开关；地点照片相册选取后压到 512px JPEG ≤300KB，随保存一并提交，新建地点必填。
- 商品（`products`）：名称、页面 · 项目 · 方案、未税价 / 税率 / 含税价。编辑页三个下拉联动（换页面时项目不在范围回到预付款），
  价格与税率按文本校验两位小数，含税价本地预览。无 add / modify 时只读。
- 现场文书（`documents/:documentLocale`）：中 / 英 / 日分别编辑隐私政策、利用规约、誓约书（均必填 ≤100000），
  发布前二次确认；未改正文的重试复用 requestId。
- 身份设置（`identities`）：显示当前语言名称；点按改名（`modify`），右上角新增（`add`，其他语言空名沿用），
  滑动删除（`delete`，超级管理员不可删）；完成后刷新会话。
- 编辑页有未保存修改时返回需确认放弃。
