# equipment

## v1

> 对齐 CC `ServiceMainParachutes` / `MainPackingEditor` / `RemoteEquipmentEngineeringView` / `RemoteEquipmentEditor`。

- **主伞池**（模块 `mainParachutes`，路径 `/main-parachutes`）：
  - 顶部说明；有 `mainParachutes.modify`（叠伞员）时显示今日叠伞总数与逐人数量。
  - 状态分段：使用中 / 需要叠伞（默认）/ 已叠好；只列已入池且状态匹配的伞包（伞名、主伞品牌面积、备注、最近叠伞人与时间）。
  - 需要叠伞的伞包有「叠伞完成提交」（备伞不可用时禁用）→ 叠伞页。
  - 右上角「+」（`mainParachutes.add`）：列出备伞可用、未入池的伞包，选中即加入；没有时提示"没有可加入的伞包"。
  - 左滑移出主伞池（`mainParachutes.delete`，按删除策略取消 / 删除 / 物理删除）。下拉刷新先刷新管理模式口径。
- **叠伞提交**（`…/packing/:equipmentId`）：伞包摘要；只允许现场拍照（JPEG 80%，≤25 MB）；保存后计入本人叠伞数并返回。同一张照片的重试复用上传 id 与请求号，重拍换新。
- **伞具列表**（模块 `parachutePacks`，路径 `/parachute-packs`）：搜索（提交生效，≤100 字）+ 属性筛选（全部 / 双人 / 学员 / 租赁 / 个人）；卡片显示伞包照片缩略图、伞名、主伞、属性、待审核标记；点进详情。超管且有 `parachutePacks.delete` 时左滑物理删除（二次确认）。右上角「+」（`parachutePacks.add`）新增。
- **伞具新增 / 详情**（`…/gear/new`、`…/gear/:equipmentId`）：
  - 表单：伞名、属性（个人伞锁定）、主伞品牌 / 面积 / 生产日期 / 使用次数、备伞品牌 / 面积 / 生产日期 / 使用次数 / Repack 次数、AAD 品牌 / 生产日期 / 使用次数 / 保养日期、上次 Repack 日期（到期日按 180 天推算）、所有者（新增默认「基地」）、确认人、可用性、备注。
  - 文件槽：伞包照片（必填，仅图片）、主伞 / 备伞 / AAD / Repack 资料卡（图片或 PDF，≤5 MB）；可拍照、相册、文件选择、移除；已有文件可预览放大。
  - 新增：校验通过才可保存，成功返回列表。详情：有 `parachutePacks.modify` 才可编辑，有改动且校验通过才可保存；未保存离开需确认。
  - Repack 历史：资料无未保存修改、结论为可用且有 Repack 日期时可「登记本次备用伞 Repack」（二次确认）；历史按确认时间列出（Repack 日期、到期日、可用性、备注）。
