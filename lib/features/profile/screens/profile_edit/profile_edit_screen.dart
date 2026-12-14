import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/profile/controllers/index.dart";
import "package:sky_dive/features/profile/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 编辑个人资料（对齐 CC `RemoteProfileEditor` 的"个人信息"一栏）。
///
/// 本期不含：官网公开资料（跳伞次数 / 简介 / 头像）、管理模式开关。
// TODO(profile): 官网公开资料（需 `profile.publish` 权限）与管理模式随统计模块一并接入。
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
  }

  @override
  void dispose() {
    for (final controller in <TextEditingController>[
      _name,
      _nickname,
      _phone,
      _height,
      _weight,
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
      _gender != StaffGender.fromCode(_account.gender);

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
              if (_error != null) ...<Widget>[
                const SizedBox(height: SkySemanticSpacing.itemGap),
                AuthNotice(message: _error!),
              ],
              const SizedBox(height: SkySemanticSpacing.sectionGap),
              SkyButton(
                label: l10n.commonSave,
                isLoading: isSaving,
                onPressed: _isDirty ? _onSave : null,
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
