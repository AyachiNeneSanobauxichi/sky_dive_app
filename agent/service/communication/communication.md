# 业务交流（communication）页面文档

## v1

对齐 CC `ServiceCommunicationContent` + `ChatMessageBubble`。

- 群：公共频道 + 本人身份群（超管看全部身份群），排除 benefit / superAdministrator；无 `communication.use` 时只有公共频道。
  切换群清空草稿。
- 消息：倒序列表（最新贴底部）；自己的靠右主色浅底；发送人 · 身份、正文（可选中）、附件、时刻。
  已撤回显示「此消息已撤回」，不显示附件。长按撤回（`recall`，本人或超管，确认后执行）。
- 发言：公共频道都可发；身份群需 `speak`（超管不限）。正文 ≤2000；正文或附件至少一项。
  消息 id 即请求号：正文 / 附件 / @ 任一变化就换新，发送失败重试复用。
- 附件（≤10 份、每份 ≤25 MiB）：拍照 / 拍视频 / 选照片视频（`capture`）、选文件（`files`）；读入即上传到工作区文件（module=communication），可移除。
  点开附件才鉴权下载：图片 / PDF 内置查看，其他交给系统分享。
- @（`mention`）：按钮或输入「@」弹出人员表（可搜索，不含自己）；文本中删掉「@姓名」即取消提醒。
