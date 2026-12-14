import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/profile/controllers/index.dart";
import "package:sky_dive/features/profile/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 编辑个人资料（对齐 CC `RemoteProfileEditor`）：
/// - 管理开关：仅本人可用管理模式时出现，决定删除种类与统计开关；
/// - 个人信息；
/// - 官网个人资料（头像 / 跳数 / 介绍）：仅本人拥有官网公开权时出现。
class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final StaffAccount _account;
  late final TextEditingController _name;
  late final TextEditingController _nickname;
  late final TextEditingController _phone;
  late final TextEditingController _height;
  late final TextEditingController _weight;
  StaffGender? _gender;
  late final TextEditingController _jumps;
  late final TextEditingController _biography;
  Uint8List? _avatarBytes;
  String? _avatarBase64;
  bool _removeAvatar = false;
  bool _loadingPhoto = false;

  /// 打开时的管理开关；null 表示本人不可用管理模式（不显示、不提交）。
  bool? _initialManagement;
  bool? _management;

  /// 官网公开权：超级管理员，或 `profile` 下有 `publish`。
  bool get _canPublish =>
      _account.isSuperAdministrator ||
      (_account.modulePermissions["profile"]?.contains("publish") ?? false);

  /// 最近一次保存失败的文案，显示在表单底部（字段级错误由校验器负责）。
  String? _error;

  @override
  void initState() {
    super.initState();
    // 编辑的是"打开这一页时"的资料快照：保存途中会话刷新不应把输入框冲掉。
    _account = ref
        .read(authControllerProvider)
        .requireValue
        .sessionOrNull!
        .account;
    _name = TextEditingController(text: _account.displayName);
    _nickname = TextEditingController(text: _account.nickname);
    _phone = TextEditingController(text: _account.phone);
    _height = TextEditingController(text: _formatNumber(_account.height));
    _weight = TextEditingController(text: _formatNumber(_account.weight));
    _gender = StaffGender.fromCode(_account.gender);
    _jumps = TextEditingController(text: "${_account.jumpCount ?? 0}");
    _biography = TextEditingController(text: _account.biography ?? "");
    _syncManagement(ref.read(operatorModeControllerProvider).value);
  }

  /// 管理模式可能晚于页面加载到；只在第一次拿到时初始化，之后不覆盖用户的选择。
  void _syncManagement(OperatorMode? mode) {
    if (_initialManagement != null || mode == null) return;
    if (!mode.managementAvailable) return;
    _initialManagement = mode.managementEnabled;
    _management = mode.managementEnabled;
  }

  @override
  void dispose() {
    for (final controller in <TextEditingController>[
      _name,
      _nickname,
      _phone,
      _height,
      _weight,
      _jumps,
      _biography,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  static String _formatNumber(double? value) {
    if (value == null) return "";
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  bool get _isDirty =>
      _name.text != _account.displayName ||
      _nickname.text != _account.nickname ||
      _phone.text != _account.phone ||
      _height.text != _formatNumber(_account.height) ||
      _weight.text != _formatNumber(_account.weight) ||
      _gender != StaffGender.fromCode(_account.gender) ||
      _management != _initialManagement ||
      (_canPublish &&
          (_jumps.text != "${_account.jumpCount ?? 0}" ||
              _biography.text != (_account.biography ?? "") ||
              _avatarBase64 != null ||
              _removeAvatar));

  int? get _jumpValue {
    final v = int.tryParse(_jumps.text.trim());
    return v != null && v >= 0 && v <= ProfileRules.jumpCountMax ? v : null;
  }

  Future<void> _pickAvatar() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _loadingPhoto = true);
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: ProfileRules.avatarPixels.toDouble(),
        maxHeight: ProfileRules.avatarPixels.toDouble(),
        imageQuality: ProfileRules.avatarQuality,
      );
      if (x == null || !mounted) return;
      final bytes = await x.readAsBytes();
      if (bytes.isEmpty || bytes.length > ProfileRules.avatarMaxBytes) {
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

  String? _validateNumber(String? raw, double min, double max) {
    final text = raw?.trim() ?? "";
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value < min || value > max) {
      return AppLocalizations.of(
        context,
      ).profileNumberRange(_formatNumber(min), _formatNumber(max));
    }
    return null;
  }

  Future<void> _onSave() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) {
      HapticFeedback.mediumImpact();
      return;
    }
    setState(() => _error = null);
    try {
      await ref
          .read(profileEditControllerProvider.notifier)
          .save(
            ProfileUpdate(
              displayName: _name.text,
              nickname: _nickname.text,
              phone: _phone.text,
              height: double.tryParse(_height.text.trim()),
              weight: double.tryParse(_weight.text.trim()),
              gender: _gender,
              publicFieldsPresent: _canPublish,
              jumpCount: _canPublish ? _jumpValue : null,
              biography: _canPublish ? _biography.text : null,
              avatarBase64: _avatarBase64,
              removeAvatar: _removeAvatar,
              managementEnabled: _management,
              revision: _account.revision,
            ),
          );
      if (!mounted) return;
      SkyToast.success(context, l10n.profileSaved);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _error = localizedFailureMessage(error, l10n));
    }
  }

  /// 有未保存的修改时离开要确认，免得一次误触返回把输入全丢了。
  Future<void> _onPopInvoked(bool didPop, Object? result) async {
    if (didPop) return;
    final l10n = AppLocalizations.of(context);
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.commonDiscardTitle),
        content: Text(l10n.commonDiscardBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonKeepEditing),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.commonDiscard),
          ),
        ],
      ),
    );
    if (discard == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isSaving = ref.watch(profileEditControllerProvider).isLoading;
    _syncManagement(ref.watch(operatorModeControllerProvider).value);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return PopScope(
      canPop: !isSaving && !_isDirty,
      onPopInvokedWithResult: isSaving ? null : _onPopInvoked,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.profileEditTitle)),
        body: Form(
          key: _formKey,
          // 每次输入都重算 dirty（决定返回时要不要确认）。
          onChanged: () => setState(() {}),
          autovalidateMode: AutovalidateMode.onUnfocus,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              SkySemanticSpacing.screenPadding,
              SkySpacing.s16,
              SkySemanticSpacing.screenPadding,
              SkySemanticSpacing.sectionGap +
                  MediaQuery.paddingOf(context).bottom,
            ),
            children: <Widget>[
              if (_management != null) ...<Widget>[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.profileManagementMode),
                  value: _management!,
                  onChanged: isSaving
                      ? null
                      : (v) {
                          HapticFeedback.selectionClick();
                          setState(() => _management = v);
                        },
                ),
                Text(l10n.profileManagementModeHint, style: muted),
                const SizedBox(height: SkySemanticSpacing.sectionGap),
              ],
              Text(l10n.profilePersonalInfo, style: theme.textTheme.titleSmall),
              const SizedBox(height: SkySemanticSpacing.itemGap),
              _Field(
                controller: _name,
                label: l10n.profileName,
                maxLength: ProfileRules.displayNameMaxLength,
                autofillHints: const <String>[AutofillHints.name],
                validator: (value) => (value?.trim().isEmpty ?? true)
                    ? l10n.profileNameRequired
                    : null,
              ),
              _Field(
                controller: _nickname,
                label: l10n.profileNickname,
                maxLength: ProfileRules.nicknameMaxLength,
                autofillHints: const <String>[AutofillHints.nickname],
              ),
              _Field(
                controller: _phone,
                label: l10n.profilePhone,
                maxLength: ProfileRules.phoneMaxLength,
                keyboardType: TextInputType.phone,
                autofillHints: const <String>[AutofillHints.telephoneNumber],
              ),
              _Field(
                controller: _height,
                label: l10n.profileHeight,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) => _validateNumber(
                  value,
                  ProfileRules.heightMin,
                  ProfileRules.heightMax,
                ),
              ),
              _Field(
                controller: _weight,
                label: l10n.profileWeight,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) => _validateNumber(
                  value,
                  ProfileRules.weightMin,
                  ProfileRules.weightMax,
                ),
              ),
              Text(l10n.profileGender, style: theme.textTheme.labelLarge),
              const SizedBox(height: SkySpacing.s8),
              Wrap(
                spacing: SkySpacing.s8,
                runSpacing: SkySpacing.s8,
                children: <Widget>[
                  for (final gender in StaffGender.values)
                    ChoiceChip(
                      label: Text(_genderLabel(gender, l10n)),
                      selected: _gender == gender,
                      // 再点一次已选项 = 取消选择（性别是选填）。
                      onSelected: isSaving
                          ? null
                          : (selected) {
                              HapticFeedback.selectionClick();
                              setState(
                                () => _gender = selected ? gender : null,
                              );
                            },
                    ),
                ],
              ),
              if (_canPublish) ...<Widget>[
                const SizedBox(height: SkySemanticSpacing.sectionGap),
                Text(
                  l10n.accountWebsiteProfile,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: SkySemanticSpacing.itemGap),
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
                            onPressed: isSaving || _loadingPhoto
                                ? null
                                : _pickAvatar,
                          ),
                          if (_avatarBytes != null ||
                              (!_removeAvatar && _account.avatarPath != null))
                            SkyButton(
                              label: l10n.accountRemoveAvatar,
                              variant: SkyButtonVariant.ghost,
                              size: SkyButtonSize.small,
                              isFullWidth: false,
                              onPressed: isSaving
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
                const SizedBox(height: SkySemanticSpacing.itemGap),
                _Field(
                  controller: _jumps,
                  label: l10n.accountJumpCount,
                  keyboardType: TextInputType.number,
                  validator: (_) =>
                      _jumpValue == null ? l10n.accountJumpCountInvalid : null,
                ),
                TextFormField(
                  controller: _biography,
                  enabled: !isSaving,
                  minLines: _bioMinLines,
                  maxLines: _bioMaxLines,
                  maxLength: ProfileRules.biographyMaxLength,
                  onTapOutside: skyDismissKeyboardOnTapOutside,
                  decoration: InputDecoration(
                    labelText: l10n.accountBiography,
                    alignLabelWithHint: true,
                  ),
                ),
                Text(l10n.accountWebsiteProfileHint, style: muted),
              ],
              if (_error != null) ...<Widget>[
                const SizedBox(height: SkySemanticSpacing.itemGap),
                AuthNotice(message: _error!),
              ],
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              SkyButton(
                label: l10n.commonSave,
                isLoading: isSaving,
                onPressed: _isDirty && !_loadingPhoto ? _onSave : null,
              ),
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

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    this.maxLength,
    this.keyboardType,
    this.autofillHints,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final int? maxLength;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        textInputAction: TextInputAction.next,
        autofillHints: autofillHints,
        onTapOutside: skyDismissKeyboardOnTapOutside,
        inputFormatters: <TextInputFormatter>[
          if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
        ],
        validator: validator,
        // 固定显示字段名（对齐 CC：填写后仍能分辨这一栏是什么）。
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}

const int _bioMinLines = 4;
const int _bioMaxLines = 8;
