import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/accounts/controllers/index.dart";
import "package:sky_dive/features/accounts/domain/index.dart";
import "package:sky_dive/features/accounts/widgets/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/home/index.dart";
import "package:sky_dive/features/profile/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 以全屏对话框打开账号编辑页；[account] 为 null 表示新建。
Future<void> showAccountEditor(
  BuildContext context, {
  ManagedAccount? account,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => AccountEditorScreen(account: account),
  ),
);

/// 创建账号 / 账号赋权（对齐 CC `RemoteAccountEditor`）。
///
/// - 新建：密码由服务器生成临时密码，保存后**只显示一次**，关闭即从内存清除、不写剪贴板；
/// - 已有账号：新密码留空表示不改；改的是本人且改了密码或停用，保存后直接登出；
/// - 官网个人资料栏只在被编辑账号拥有「官网个人资料公开权」时出现；
/// - 超级管理员的模块授权恒为全选且不可改，也不能取消赋权或删除。
class AccountEditorScreen extends ConsumerStatefulWidget {
  const AccountEditorScreen({super.key, this.account});

  final ManagedAccount? account;

  @override
  ConsumerState<AccountEditorScreen> createState() =>
      _AccountEditorScreenState();
}

class _AccountEditorScreenState extends ConsumerState<AccountEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final ManagedAccount _original;
  late ManagedAccount _draft;
  late final String _originalHeight;
  late final String _originalWeight;
  late final String _originalJumps;
  late String _height;
  late String _weight;
  late String _jumps;
  String _password = "";
  String? _avatarBase64;
  Uint8List? _avatarBytes;
  bool _removeAvatar = false;
  bool _saving = false;
  bool _loadingPhoto = false;

  bool get _isNew => widget.account == null;
  StaffAccount get _account => _draft.account;

  bool get _dirty =>
      _draft != _original ||
      _password.isNotEmpty ||
      _avatarBase64 != null ||
      _removeAvatar ||
      _height != _originalHeight ||
      _weight != _originalWeight ||
      _jumps != _originalJumps;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _original =
        widget.account ??
        ManagedAccount(
          account: StaffAccount(
            accountId: newRequestId(),
            loginName: "",
            displayName: "",
            revision: 0,
          ),
          validFrom: now,
          validUntil: now.add(AccountRules.defaultValidity),
        );
    _draft = _original;
    _originalHeight = _number(_original.account.height);
    _originalWeight = _number(_original.account.weight);
    _originalJumps = "${_original.account.jumpCount ?? 0}";
    _height = _originalHeight;
    _weight = _originalWeight;
    _jumps = _originalJumps;
  }

  static String _number(double? value) {
    if (value == null) return "";
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  void _update(StaffAccount Function(StaffAccount a) change) =>
      setState(() => _draft = _draft.copyWith(account: change(_account)));

  double? _parse(String raw) =>
      raw.trim().isEmpty ? null : double.tryParse(raw.trim());

  bool _inRange(String raw, double min, double max) {
    if (raw.trim().isEmpty) return true;
    final v = _parse(raw);
    return v != null && v >= min && v <= max;
  }

  int? get _jumpValue {
    final v = int.tryParse(_jumps.trim());
    return v != null && v >= 0 && v <= AccountRules.maxJumpCount ? v : null;
  }

  bool get _valid =>
      AccountRules.loginName.hasMatch(_account.loginName.trim()) &&
      _account.displayName.trim().isNotEmpty &&
      _account.identities.isNotEmpty &&
      (_isNew || AccountRules.passwordValid(_password)) &&
      _inRange(_height, AccountRules.minHeight, AccountRules.maxHeight) &&
      _inRange(_weight, AccountRules.minWeight, AccountRules.maxWeight) &&
      (!_draft.canPublishWebsiteProfile || _jumpValue != null);

  /// 先选日期再选时刻，均按东京营业时间解释。
  Future<DateTime?> _pickInstant(DateTime current) async {
    final wall = BusinessTime.wall(current);
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(wall.year, wall.month, wall.day),
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
    );
    if (date == null || !mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: wall.hour, minute: wall.minute),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (time == null) return null;
    return BusinessTime.instantAt(
      BusinessTime.keyOf(date),
      time.hour,
      time.minute,
    );
  }

  Future<void> _pickAvatar() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loadingPhoto = true);
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: AccountRules.avatarPixels.toDouble(),
        maxHeight: AccountRules.avatarPixels.toDouble(),
        imageQuality: AccountRules.avatarQuality,
      );
      if (x == null || !mounted) return;
      final bytes = await x.readAsBytes();
      if (bytes.isEmpty || bytes.length > AccountRules.maxAvatarBytes) {
        if (mounted) SkyToast.error(context, l10n.accountAvatarError);
        return;
      }
      setState(() {
        _avatarBytes = bytes;
        _avatarBase64 = base64Encode(bytes);
        _removeAvatar = false;
      });
    } on Object {
      if (mounted) SkyToast.error(context, l10n.accountAvatarError);
    } finally {
      if (mounted) setState(() => _loadingPhoto = false);
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false) || !_valid) {
      HapticFeedback.mediumImpact();
      return;
    }
    final draft = _draft.copyWith(
      account: _account.copyWith(
        height: _parse(_height),
        weight: _parse(_weight),
        jumpCount: _draft.canPublishWebsiteProfile
            ? _jumpValue
            : _account.jumpCount,
      ),
    );
    setState(() => _saving = true);
    try {
      final result = await ref
          .read(managedAccountsProvider.notifier)
          .save(
            draft,
            isNew: _isNew,
            password: _password,
            avatarBase64: _avatarBase64,
            removeAvatar: _removeAvatar,
          );
      if (!mounted) return;
      HapticFeedback.lightImpact();
      if (_isNew) {
        final temporary = result.temporaryPassword;
        if (temporary == null) throw const Failure.unknown();
        await _showTemporaryPassword(
          result.account.account.loginName,
          temporary,
        );
        if (!mounted) return;
      } else {
        SkyToast.success(context, l10n.accountSaved);
      }
      _reset();
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// 临时密码只在这一刻可见；必须点「关闭」，不能点外面误关。
  Future<void> _showTemporaryPassword(String login, String password) {
    final l10n = AppLocalizations.of(context);
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: AlertDialog(
          icon: const Icon(LucideIcons.keyRound),
          title: Text(l10n.accountCreatedTitle),
          content: SelectableText(
            l10n.accountTemporaryPassword(login, password),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.commonClose),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _revoke() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.accountRevoke),
        content: Text(l10n.accountRevokeConfirm),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.accountRevoke),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _saving = true);
    try {
      await ref.read(managedAccountsProvider.notifier).revoke(_original);
      if (!mounted) return;
      SkyToast.success(context, l10n.accountRevoked);
      _reset();
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// 离开前把编辑态归位，让 PopScope 放行。
  void _reset() {
    _draft = _original;
    _password = "";
    _avatarBase64 = null;
    _avatarBytes = null;
    _removeAvatar = false;
    _height = _originalHeight;
    _weight = _originalWeight;
    _jumps = _originalJumps;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final session = ref.watch(
      authControllerProvider.select((s) => s.value?.sessionOrNull),
    );
    final rules = session?.rules;
    final busy = _saving || _loadingPhoto;
    final enabled = !_saving;
    final superAdmin = _account.isSuperAdministrator;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    String time(DateTime t) =>
        "${BusinessTime.formatDate(t, locale.toLanguageTag())} "
        "${BusinessTime.formatTime(t, locale.toLanguageTag())}";
    Widget section(String title) => Padding(
      padding: const EdgeInsets.only(
        top: SkySemanticSpacing.sectionGap,
        bottom: SkySpacing.s8,
      ),
      child: Text(title, style: theme.textTheme.titleSmall),
    );
    Widget gap() => const SizedBox(height: SkySemanticSpacing.itemGap);

    return PopScope(
      canPop: !busy && !_dirty,
      onPopInvokedWithResult: busy
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _reset();
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isNew ? l10n.accountCreate : l10n.accountAssign),
          actions: <Widget>[
            TextButton(
              onPressed: !busy && _valid ? _save : null,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
        body: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              SkySemanticSpacing.screenPadding,
              SkySpacing.s8,
              SkySemanticSpacing.screenPadding,
              SkySemanticSpacing.sectionGap +
                  MediaQuery.paddingOf(context).bottom,
            ),
            children: <Widget>[
              // —— 账号与密码 ——
              TextFormField(
                initialValue: _account.loginName,
                enabled: enabled,
                autocorrect: false,
                enableSuggestions: false,
                decoration: InputDecoration(labelText: l10n.accountUsername),
                validator: (v) =>
                    AccountRules.loginName.hasMatch((v ?? "").trim())
                    ? null
                    : l10n.accountUsernameInvalid,
                onChanged: (v) => _update((a) => a.copyWith(loginName: v)),
              ),
              gap(),
              if (_isNew)
                TextFormField(
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: l10n.accountPassword,
                    hintText: l10n.accountPasswordGenerated,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                  ),
                )
              else
                TextFormField(
                  enabled: enabled,
                  obscureText: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: InputDecoration(
                    labelText: l10n.accountPassword,
                    helperText: l10n.accountPasswordUnchangedHint,
                  ),
                  validator: (v) => AccountRules.passwordValid(v ?? "")
                      ? null
                      : l10n.accountPasswordInvalid,
                  onChanged: (v) => setState(() => _password = v),
                ),

              // —— 个人信息 ——
              section(l10n.profilePersonalInfo),
              TextFormField(
                initialValue: _account.displayName,
                enabled: enabled,
                maxLength: AccountRules.maxName,
                decoration: InputDecoration(labelText: l10n.profileName),
                validator: (v) =>
                    (v ?? "").trim().isEmpty ? l10n.profileNameRequired : null,
                onChanged: (v) => _update((a) => a.copyWith(displayName: v)),
              ),
              TextFormField(
                initialValue: _account.nickname,
                enabled: enabled,
                maxLength: AccountRules.maxName,
                decoration: InputDecoration(labelText: l10n.profileNickname),
                onChanged: (v) => _update((a) => a.copyWith(nickname: v)),
              ),
              TextFormField(
                initialValue: _account.phone,
                enabled: enabled,
                maxLength: AccountRules.maxPhone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: l10n.profilePhone),
                onChanged: (v) => _update((a) => a.copyWith(phone: v)),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SkySpacing.s12,
                children: <Widget>[
                  Expanded(
                    child: TextFormField(
                      initialValue: _height,
                      enabled: enabled,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.profileHeight,
                      ),
                      validator: (v) =>
                          _inRange(
                            v ?? "",
                            AccountRules.minHeight,
                            AccountRules.maxHeight,
                          )
                          ? null
                          : l10n.profileNumberRange(
                              _number(AccountRules.minHeight),
                              _number(AccountRules.maxHeight),
                            ),
                      onChanged: (v) => setState(() => _height = v),
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      initialValue: _weight,
                      enabled: enabled,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.profileWeight,
                      ),
                      validator: (v) =>
                          _inRange(
                            v ?? "",
                            AccountRules.minWeight,
                            AccountRules.maxWeight,
                          )
                          ? null
                          : l10n.profileNumberRange(
                              _number(AccountRules.minWeight),
                              _number(AccountRules.maxWeight),
                            ),
                      onChanged: (v) => setState(() => _weight = v),
                    ),
                  ),
                ],
              ),
              gap(),
              Text(l10n.profileGender, style: muted),
              const SizedBox(height: SkySpacing.s8),
              SegmentedButton<StaffGender>(
                emptySelectionAllowed: true,
                showSelectedIcon: false,
                segments: <ButtonSegment<StaffGender>>[
                  for (final g in StaffGender.values)
                    ButtonSegment<StaffGender>(
                      value: g,
                      label: Text(_genderLabel(g, l10n)),
                    ),
                ],
                selected: <StaffGender>{?StaffGender.fromCode(_account.gender)},
                onSelectionChanged: enabled
                    ? (s) => _update(
                        (a) => a.copyWith(gender: s.firstOrNull?.code),
                      )
                    : null,
              ),

              // —— 官网个人资料 ——
              if (_draft.canPublishWebsiteProfile) ...<Widget>[
                section(l10n.accountWebsiteProfile),
                Row(
                  spacing: SkySpacing.s16,
                  children: <Widget>[
                    StaffAvatar(
                      url: _removeAvatar ? null : _account.avatarPath,
                      local: _avatarBytes,
                      size: StaffAvatar.editorSize,
                    ),
                    Expanded(
                      child: Wrap(
                        spacing: SkySpacing.s8,
                        runSpacing: SkySpacing.s8,
                        children: <Widget>[
                          SkyButton(
                            label: l10n.accountChooseAvatar,
                            variant: SkyButtonVariant.secondary,
                            size: SkyButtonSize.small,
                            isFullWidth: false,
                            isLoading: _loadingPhoto,
                            onPressed: busy ? null : _pickAvatar,
                          ),
                          if (_avatarBytes != null ||
                              (!_removeAvatar && _account.avatarPath != null))
                            SkyButton(
                              label: l10n.accountRemoveAvatar,
                              variant: SkyButtonVariant.ghost,
                              size: SkyButtonSize.small,
                              isFullWidth: false,
                              onPressed: busy
                                  ? null
                                  : () => setState(() {
                                      _avatarBytes = null;
                                      _avatarBase64 = null;
                                      _removeAvatar = true;
                                    }),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                gap(),
                TextFormField(
                  initialValue: _jumps,
                  enabled: enabled,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(labelText: l10n.accountJumpCount),
                  validator: (_) =>
                      _jumpValue == null ? l10n.accountJumpCountInvalid : null,
                  onChanged: (v) => setState(() => _jumps = v),
                ),
                gap(),
                TextFormField(
                  initialValue: _account.biography ?? "",
                  enabled: enabled,
                  minLines: _bioMinLines,
                  maxLines: _bioMaxLines,
                  maxLength: AccountRules.maxBiography,
                  decoration: InputDecoration(
                    labelText: l10n.accountBiography,
                    alignLabelWithHint: true,
                  ),
                  onChanged: (v) => _update((a) => a.copyWith(biography: v)),
                ),
                Text(l10n.accountWebsiteProfileHint, style: muted),
              ],

              // —— 身份 ——
              section(l10n.accountIdentities),
              Wrap(
                spacing: SkySpacing.s8,
                runSpacing: SkySpacing.s8,
                children: <Widget>[
                  for (final identity
                      in rules?.staffIdentities ?? const <StaffIdentityRule>[])
                    FilterChip(
                      label: Text(
                        session?.identityLabel(
                              identity.code,
                              locale.languageCode,
                            ) ??
                            identity.code,
                      ),
                      selected: _account.identities.contains(identity.code),
                      onSelected: enabled
                          ? (on) => _update(
                              (a) => a.copyWith(
                                identities: on
                                    ? <String>{...a.identities, identity.code}
                                    : (Set<String>.of(a.identities)
                                        ..remove(identity.code)),
                              ),
                            )
                          : null,
                    ),
                ],
              ),
              const SizedBox(height: SkySpacing.s8),
              Text(
                _account.identities.isEmpty
                    ? l10n.accountIdentityRequired
                    : l10n.accountMultiRoleHint,
                style: _account.identities.isEmpty
                    ? theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                      )
                    : muted,
              ),

              // —— 赋权有效期 ——
              section(l10n.accountValidity),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.accountActive),
                value: _account.enabled,
                onChanged: enabled
                    ? (v) => _update((a) => a.copyWith(enabled: v))
                    : null,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                enabled: enabled,
                leading: const Icon(LucideIcons.calendarClock),
                title: Text(l10n.accountValidFrom),
                subtitle: Text(time(_draft.validFrom)),
                onTap: () async {
                  final t = await _pickInstant(_draft.validFrom);
                  if (t != null) {
                    setState(() => _draft = _draft.copyWith(validFrom: t));
                  }
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.accountNoExpiry),
                value: _draft.validUntil == null,
                onChanged: enabled
                    ? (v) => setState(
                        () => _draft = _draft.copyWith(
                          validUntil: v
                              ? null
                              : DateTime.now().add(
                                  AccountRules.defaultValidity,
                                ),
                        ),
                      )
                    : null,
              ),
              if (_draft.validUntil case final until?)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  enabled: enabled,
                  leading: const Icon(LucideIcons.calendarX),
                  title: Text(l10n.accountValidUntil),
                  subtitle: Text(time(until)),
                  onTap: () async {
                    final t = await _pickInstant(until);
                    if (t != null) {
                      setState(() => _draft = _draft.copyWith(validUntil: t));
                    }
                  },
                ),

              // —— 业务项目权限 ——
              section(l10n.accountPermissions),
              for (final module in rules?.modules ?? const <ModuleRule>[])
                if (!AccountRules.hiddenModules.contains(module.code))
                  _ModuleGrant(
                    module: module,
                    granted:
                        _account.modulePermissions[module.code] ??
                        const <String>{},
                    superAdministrator: superAdmin,
                    enabled: enabled,
                    onToggle: (code) => _update(
                      (a) => a.copyWith(
                        modulePermissions: AccountRules.toggle(
                          a.modulePermissions,
                          module,
                          code,
                        ),
                      ),
                    ),
                  ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.accountScreenshot),
                value: superAdmin || _account.allowsScreenshots,
                onChanged: enabled && !superAdmin
                    ? (v) => _update((a) => a.copyWith(allowsScreenshots: v))
                    : null,
              ),
              Text(l10n.accountCaptureHint, style: muted),
              const SizedBox(height: SkySpacing.s8),
              Text(l10n.accountPermissionsHint, style: muted),

              // —— 取消赋权 ——
              if (!_isNew) ...<Widget>[
                const SizedBox(height: SkySemanticSpacing.sectionGap),
                SkyButton(
                  label: l10n.accountRevoke,
                  variant: SkyButtonVariant.danger,
                  icon: LucideIcons.userX,
                  onPressed:
                      _original.revoked ||
                          _original.account.isSuperAdministrator ||
                          !(session?.allows(_module, "modify") ?? false) ||
                          busy
                      ? null
                      : _revoke,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static String _genderLabel(StaffGender gender, AppLocalizations l10n) =>
      switch (gender) {
        StaffGender.male => l10n.profileGenderMale,
        StaffGender.female => l10n.profileGenderFemale,
        StaffGender.other => l10n.profileGenderOther,
      };
}

/// 一个模块的赋权：模块名 + 操作项 + 范围项（各一行可勾选的 Chip）+ 补充说明。
class _ModuleGrant extends StatelessWidget {
  const _ModuleGrant({
    required this.module,
    required this.granted,
    required this.superAdministrator,
    required this.enabled,
    required this.onToggle,
  });

  final ModuleRule module;
  final Set<String> granted;
  final bool superAdministrator;
  final bool enabled;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final app = AppModule.fromCode(module.code);
    final hint = permissionHint(l10n, module.code);

    Widget row(List<String> codes) => Wrap(
      spacing: SkySpacing.s8,
      runSpacing: SkySpacing.s4,
      children: <Widget>[
        for (final code in codes)
          if (permissionLabel(l10n, module.code, code) case final label?)
            FilterChip(
              label: Text(label),
              selected: superAdministrator || granted.contains(code),
              onSelected: enabled && !superAdministrator
                  ? (_) => onToggle(code)
                  : null,
            ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SkySpacing.s4,
        children: <Widget>[
          Row(
            spacing: SkySpacing.s8,
            children: <Widget>[
              if (app != null) Icon(app.icon, size: SkyIconSize.sm),
              Text(
                app?.label(l10n) ?? module.code,
                style: theme.textTheme.labelLarge,
              ),
            ],
          ),
          row(module.operations),
          if (module.scopes.isNotEmpty) row(module.scopes),
          if (hint != null)
            Text(
              hint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}

const String _module = "optionSettings";
const int _firstYear = 2020;
const int _lastYear = 2100;
const int _bioMinLines = 4;
const int _bioMaxLines = 8;
