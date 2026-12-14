import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:mime/mime.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/communication/controllers/index.dart";
import "package:sky_dive/features/communication/domain/index.dart";
import "package:sky_dive/features/communication/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 业务交流（对齐 CC `ServiceCommunicationContent`）：按身份分群 + 公共频道。
///
/// 发言：公共频道人人可发，身份群需 `communication.speak`（超管不限）。
/// 附件：拍照 / 拍视频 / 选相册（`capture`）、选文件（`files`），最多 10 份、每份 ≤25 MiB；
/// @ 人（`mention`）；撤回（`recall`，本人或超管）。消息 id 即请求号，草稿一变就换新。
class CommunicationScreen extends ConsumerStatefulWidget {
  const CommunicationScreen({super.key});

  @override
  ConsumerState<CommunicationScreen> createState() =>
      _CommunicationScreenState();
}

enum _Attach { photo, video, media, files }

class _CommunicationScreenState extends ConsumerState<CommunicationScreen> {
  final _text = TextEditingController();
  ChatDraft _draft = ChatDraft(requestId: newRequestId());
  List<ChatPerson> _mentioned = const <ChatPerson>[];
  bool _busy = false;
  bool _importing = false;

  @override
  void initState() {
    super.initState();
    _text.addListener(_onText);
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _onText() {
    final text = _text.text;
    if (text == _draft.content) return;
    final grew = text.length > _draft.content.length;
    // 文本里已删掉 @某人 的，就不再提醒他。
    _mentioned = _mentioned.where((p) => text.contains("@${p.name}")).toList();
    _renew(content: text);
    if (grew && text.endsWith("@") && _allows("mention")) _pickMention();
  }

  void _renew({String? content, List<ChatFile>? files}) {
    setState(() {
      _draft = ChatDraft(
        requestId: newRequestId(),
        content: content ?? _draft.content,
        files: files ?? _draft.files,
        mentions: _mentioned.map((p) => p.id).toSet(),
      );
    });
  }

  void _reset() {
    _mentioned = const <ChatPerson>[];
    _text.removeListener(_onText);
    _text.clear();
    _text.addListener(_onText);
    setState(() => _draft = ChatDraft(requestId: newRequestId()));
  }

  StaffSession? get _session =>
      ref.read(authControllerProvider).value?.sessionOrNull;

  bool _allows(String op) => _session?.allows(ChatRules.module, op) ?? false;

  /// 可进入的群：公共频道 + 本人身份群（超管看全部），不含福利与超管身份。
  List<String> _groups(StaffSession? s) {
    if (s == null) return const <String>[ChatRules.publicGroup];
    final admin = s.account.isSuperAdministrator;
    if (!admin && !s.allows(ChatRules.module)) {
      return const <String>[ChatRules.publicGroup];
    }
    return <String>[
      ChatRules.publicGroup,
      for (final i in s.rules.staffIdentities)
        if (i.code != StaffIdentity.benefit &&
            i.code != StaffIdentity.superAdministrator &&
            (admin || s.account.identities.contains(i.code)))
          i.code,
    ];
  }

  String _groupLabel(String code, StaffSession? s, AppLocalizations l10n) =>
      code == ChatRules.publicGroup
      ? l10n.chatPublicChannel
      : s?.identityLabel(code, Localizations.localeOf(context).languageCode) ??
            code;

  Future<void> _send(String group) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(chatMessagesProvider(group).notifier).send(_draft);
      HapticFeedback.lightImpact();
      _reset();
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _recall(String group, ChatMessage m) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.chatRecall),
        content: Text(l10n.chatRecallConfirm),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.chatRecall),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await ref.read(chatMessagesProvider(group).notifier).recall(m);
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    }
  }

  /// 读入附件并逐个上传；超过数量或大小的整批拒绝。
  Future<void> _attach(_Attach kind) async {
    final l10n = AppLocalizations.of(context);
    final remaining = ChatRules.maxFiles - _draft.files.length;
    if (remaining <= 0) {
      SkyToast.error(context, l10n.chatFileLimit);
      return;
    }
    setState(() => _importing = true);
    try {
      final picked = <({String name, Uint8List bytes})>[];
      final picker = ImagePicker();
      switch (kind) {
        case _Attach.photo:
          final x = await picker.pickImage(source: ImageSource.camera);
          if (x != null) {
            picked.add((name: x.name, bytes: await x.readAsBytes()));
          }
        case _Attach.video:
          final x = await picker.pickVideo(source: ImageSource.camera);
          if (x != null) {
            picked.add((name: x.name, bytes: await x.readAsBytes()));
          }
        case _Attach.media:
          final xs = await picker.pickMultipleMedia(limit: remaining);
          for (final x in xs) {
            picked.add((name: x.name, bytes: await x.readAsBytes()));
          }
        case _Attach.files:
          final result = await FilePicker.platform.pickFiles(
            allowMultiple: true,
            withData: true,
          );
          for (final f in result?.files ?? const <PlatformFile>[]) {
            final bytes = f.bytes;
            if (bytes != null) picked.add((name: f.name, bytes: bytes));
          }
      }
      if (picked.isEmpty) return;
      if (picked.length > remaining ||
          picked.any(
            (p) => p.bytes.isEmpty || p.bytes.length > ChatRules.maxFileBytes,
          )) {
        if (mounted) SkyToast.error(context, l10n.chatFileLimit);
        return;
      }
      final repo = ref.read(communicationRepositoryProvider);
      final uploaded = <ChatFile>[..._draft.files];
      for (final p in picked) {
        final type =
            lookupMimeType(p.name, headerBytes: p.bytes) ??
            ChatRules.fallbackType;
        uploaded.add(await repo.upload(p.bytes, p.name, type));
        if (mounted) _renew(files: List<ChatFile>.of(uploaded));
      }
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(
          context,
          error is PlatformException
              ? l10n.attachmentImportError
              : localizedFailureMessage(error, l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  Future<void> _pickMention() async {
    final group = ref.read(chatGroupProvider);
    final me = _session?.account.accountId;
    final person = await showModalBottomSheet<ChatPerson>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _MentionSheet(group: group, me: me),
    );
    if (person == null || !mounted) return;
    var text = _text.text;
    if (text.endsWith("@")) text = text.substring(0, text.length - 1);
    if (!_mentioned.any((p) => p.id == person.id)) {
      _mentioned = <ChatPerson>[..._mentioned, person];
    }
    _text.text = "$text@${person.name} ";
    _text.selection = TextSelection.collapsed(offset: _text.text.length);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final groups = _groups(session);
    final selected = ref.watch(chatGroupProvider);
    final group = groups.contains(selected) ? selected : ChatRules.publicGroup;
    final state = ref.watch(chatMessagesProvider(group));
    final messages = state.value;
    final me = session?.account.accountId;
    final admin = session?.account.isSuperAdministrator ?? false;
    final canSpeak = group == ChatRules.publicGroup || _allows("speak");
    final canCapture = _allows("capture");
    final canFiles = _allows("files");
    final language = Localizations.localeOf(context).languageCode;

    final Widget list;
    if (messages == null && state.hasError) {
      list = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(state.error!, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading,
            onRetry: () => ref.invalidate(chatMessagesProvider(group)),
          ),
        ],
      );
    } else if (messages == null) {
      list = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              ListTile(
                title: Text(BoneMock.name),
                subtitle: Text(BoneMock.words(8)),
              ),
          ],
        ),
      );
    } else if (messages.isEmpty) {
      list = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyEmptyState(
            icon: LucideIcons.messagesSquare,
            title: l10n.chatEmpty,
            description: canSpeak ? l10n.chatEmptyHint : l10n.chatReadOnly,
          ),
        ],
      );
    } else {
      // 倒序列表：最新消息贴着输入框，打开即在底部。
      list = ListView.separated(
        reverse: true,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        itemCount: messages.length,
        separatorBuilder: (_, _) =>
            const SizedBox(height: SkySemanticSpacing.itemGap),
        itemBuilder: (context, i) {
          final m = messages[messages.length - 1 - i];
          final own = m.senderId == me;
          return ChatBubble(
            key: ValueKey(m.id),
            message: m,
            own: own,
            sender:
                "${m.senderName} · "
                "${session?.identityLabel(m.group, language) ?? _groupLabel(m.group, session, l10n)}",
            onRecall: (own || admin) && !m.recalled && _allows("recall")
                ? () => _recall(group, m)
                : null,
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleCommunication),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.commonRetry,
            icon: const Icon(LucideIcons.refreshCw),
            onPressed: state.isLoading
                ? null
                : () {
                    ref.invalidate(chatPeopleProvider(group));
                    ref
                        .read(chatMessagesProvider(group).notifier)
                        .refresh()
                        .catchError((Object _) {
                          // 失败由错误态展示。
                        });
                  },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(
              SkySemanticSpacing.screenPadding,
              SkySpacing.s8,
              SkySemanticSpacing.screenPadding,
              0,
            ),
            child: DropdownButtonFormField<String>(
              initialValue: group,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.chatGroup),
              items: <DropdownMenuItem<String>>[
                for (final g in groups)
                  DropdownMenuItem<String>(
                    value: g,
                    child: Text(_groupLabel(g, session, l10n)),
                  ),
              ],
              onChanged: _busy || _importing
                  ? null
                  : (v) {
                      if (v == null || v == group) return;
                      _reset();
                      ref.read(chatGroupProvider.notifier).set(v);
                    },
            ),
          ),
          Expanded(child: list),
          if (canSpeak)
            Material(
              color: theme.colorScheme.surfaceContainerLow,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    SkySpacing.s8,
                    SkySpacing.s8,
                    SkySpacing.s8,
                    SkySpacing.s8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: SkySpacing.s4,
                    children: <Widget>[
                      if (_importing)
                        Text(
                          l10n.chatImporting,
                          style: theme.textTheme.bodySmall,
                        ),
                      for (final f in _draft.files)
                        ChatFileTile(
                          key: ValueKey(f.id),
                          file: f,
                          trailing: IconButton(
                            tooltip: l10n.pendingRemove,
                            icon: const Icon(LucideIcons.x),
                            onPressed: () => _renew(
                              files: _draft.files
                                  .where((x) => x.id != f.id)
                                  .toList(),
                            ),
                          ),
                        ),
                      Row(
                        children: <Widget>[
                          if (canCapture || canFiles)
                            PopupMenuButton<_Attach>(
                              enabled: !_busy && !_importing,
                              tooltip: l10n.chatAttach,
                              icon: const Icon(LucideIcons.paperclip),
                              onSelected: _attach,
                              itemBuilder: (_) => <PopupMenuEntry<_Attach>>[
                                if (canCapture) ...<PopupMenuEntry<_Attach>>[
                                  PopupMenuItem(
                                    value: _Attach.photo,
                                    child: Text(l10n.chatTakePhoto),
                                  ),
                                  PopupMenuItem(
                                    value: _Attach.video,
                                    child: Text(l10n.chatRecordVideo),
                                  ),
                                  PopupMenuItem(
                                    value: _Attach.media,
                                    child: Text(l10n.chatChooseMedia),
                                  ),
                                ],
                                if (canFiles)
                                  PopupMenuItem(
                                    value: _Attach.files,
                                    child: Text(l10n.chatChooseFiles),
                                  ),
                              ],
                            ),
                          if (_allows("mention"))
                            IconButton(
                              tooltip: l10n.chatMention,
                              icon: const Icon(LucideIcons.atSign),
                              onPressed: _busy ? null : _pickMention,
                            ),
                          Expanded(
                            child: TextField(
                              controller: _text,
                              enabled: !_busy,
                              minLines: 1,
                              maxLines: _maxInputLines,
                              maxLength: ChatRules.maxContentLength,
                              decoration: InputDecoration(
                                hintText: l10n.chatInputHint,
                                counterText: "",
                                isDense: true,
                              ),
                            ),
                          ),
                          IconButton.filled(
                            tooltip: l10n.chatSend,
                            icon: const Icon(LucideIcons.send),
                            onPressed: _busy || _importing || !_draft.canSend
                                ? null
                                : () => _send(group),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// 选择要 @ 的人（可按姓名过滤，不含自己）。
class _MentionSheet extends ConsumerStatefulWidget {
  const _MentionSheet({required this.group, required this.me});

  final String group;
  final String? me;

  @override
  ConsumerState<_MentionSheet> createState() => _MentionSheetState();
}

class _MentionSheetState extends ConsumerState<_MentionSheet> {
  String _query = "";

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(chatPeopleProvider(widget.group));
    final people = state.value
        ?.where(
          (p) =>
              p.id != widget.me &&
              (_query.isEmpty ||
                  p.name.toLowerCase().contains(_query.toLowerCase())),
        )
        .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * _sheetHeightFactor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: SkySemanticSpacing.screenPadding,
              ),
              child: TextField(
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.chatMention,
                  prefixIcon: const Icon(LucideIcons.search),
                ),
                onChanged: (v) => setState(() => _query = v.trim()),
              ),
            ),
            Flexible(
              child: people == null && state.hasError
                  ? Padding(
                      padding: const EdgeInsets.all(
                        SkySemanticSpacing.screenPadding,
                      ),
                      child: SkyRetryCard(
                        message: localizedFailureMessage(state.error!, l10n),
                        retryLabel: l10n.commonRetry,
                        isRetrying: state.isLoading,
                        onRetry: () =>
                            ref.invalidate(chatPeopleProvider(widget.group)),
                      ),
                    )
                  : Skeletonizer(
                      enabled: people == null,
                      child: ListView(
                        shrinkWrap: true,
                        children: <Widget>[
                          for (final p
                              in people ??
                                  List<ChatPerson>.generate(
                                    _skeletonRows,
                                    (i) => ChatPerson(
                                      id: "$i",
                                      name: BoneMock.name,
                                    ),
                                  ))
                            ListTile(
                              title: Text(p.name),
                              onTap: () => Navigator.of(context).pop(p),
                            ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

const int _skeletonRows = 4;
const int _maxInputLines = 5;
const double _sheetHeightFactor = 0.7;
