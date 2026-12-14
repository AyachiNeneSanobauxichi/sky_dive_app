import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/controllers/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/auth/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 修改密码（对齐 CC `RemotePasswordEditor`）。
///
/// 两种入口共用一页：
/// - [mandatory] = true：临时密码首次登录后被路由守卫强制带到这里。没有返回路，
///   "取消"就是退出登录（不改密就不能进业务）。
/// - [mandatory] = false：从「我的」主动进入，可正常返回。
///
/// 改密成功后服务端吊销该账号全部会话，客户端随即登出，由登录页提示"用新密码重新登录"。
class PasswordChangeScreen extends ConsumerStatefulWidget {
  const PasswordChangeScreen({super.key, this.mandatory = false});

  final bool mandatory;

  @override
  ConsumerState<PasswordChangeScreen> createState() =>
      _PasswordChangeScreenState();
}

class _PasswordChangeScreenState extends ConsumerState<PasswordChangeScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  final _newFocusNode = FocusNode();
  final _confirmFocusNode = FocusNode();

  bool _isSaving = false;
  String? _errorText;

  /// 新密码 / 确认框的规则错误只在离开输入框后显示：边敲边红是在指责"还没输完"。
  bool _showNewError = false;
  bool _showConfirmError = false;

  @override
  void initState() {
    super.initState();
    _newFocusNode.addListener(() {
      if (!_newFocusNode.hasFocus && _newController.text.isNotEmpty) {
        setState(() => _showNewError = true);
      }
    });
    _confirmFocusNode.addListener(() {
      if (!_confirmFocusNode.hasFocus && _confirmController.text.isNotEmpty) {
        setState(() => _showConfirmError = true);
      }
    });
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _newFocusNode.dispose();
    _confirmFocusNode.dispose();
    super.dispose();
  }

  String? _newPasswordError(AppLocalizations l10n) {
    final value = _newController.text;
    if (!_showNewError || value.isEmpty) return null;
    if (value.length < AuthRules.newPasswordMinLength) {
      return l10n.passwordTooShort(AuthRules.newPasswordMinLength);
    }
    if (!AuthRules.fitsPasswordBytes(value)) return l10n.passwordTooLong;
    return null;
  }

  String? _confirmError(AppLocalizations l10n) {
    if (!_showConfirmError || _confirmController.text.isEmpty) return null;
    return _confirmController.text == _newController.text
        ? null
        : l10n.passwordMismatch;
  }

  bool get _canSave =>
      !_isSaving &&
      _currentController.text.isNotEmpty &&
      AuthRules.isValidNewPassword(_newController.text) &&
      _confirmController.text == _newController.text;

  void _onChanged(String _) => setState(() => _errorText = null);

  Future<void> _save() async {
    if (!_canSave) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _isSaving = true;
      _errorText = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .changePassword(
            currentPassword: _currentController.text,
            newPassword: _newController.text,
          );
      // 成功即登出，路由守卫会把人带回登录页并给出"用新密码重新登录"的提示。
    } on Object catch (error) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      setState(() {
        _isSaving = false;
        _errorText = localizedFailureMessage(
          error,
          AppLocalizations.of(context),
        );
      });
    }
  }

  /// 强制改密页的"取消"= 退出登录；普通入口就是返回。
  Future<void> _cancel() async {
    if (widget.mandatory) {
      setState(() => _isSaving = true);
      await ref.read(authControllerProvider.notifier).logout();
      return;
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return PopScope(
      // 强制改密不能被系统返回手势绕过：退回去只会是一个"已登录但不能用"的空壳。
      canPop: !widget.mandatory && !_isSaving,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.passwordChangeTitle),
          automaticallyImplyLeading: !widget.mandatory,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
            children: <Widget>[
              if (widget.mandatory) ...<Widget>[
                AuthNotice(
                  tone: AuthNoticeTone.info,
                  message: l10n.passwordChangeMandatoryHint,
                ),
                const SizedBox(height: SkySpacing.s16),
              ],
              AutofillGroup(
                child: Column(
                  children: <Widget>[
                    PasswordField(
                      controller: _currentController,
                      hintText: l10n.passwordCurrentHint,
                      enabled: !_isSaving,
                      textInputAction: TextInputAction.next,
                      onChanged: _onChanged,
                      onSubmitted: (_) => _newFocusNode.requestFocus(),
                    ),
                    const SizedBox(height: SkySemanticSpacing.itemGap),
                    PasswordField(
                      controller: _newController,
                      focusNode: _newFocusNode,
                      hintText: l10n.passwordNewHint(
                        AuthRules.newPasswordMinLength,
                      ),
                      icon: LucideIcons.keyRound,
                      isNewPassword: true,
                      enabled: !_isSaving,
                      textInputAction: TextInputAction.next,
                      errorText: _newPasswordError(l10n),
                      onChanged: _onChanged,
                      onSubmitted: (_) => _confirmFocusNode.requestFocus(),
                    ),
                    const SizedBox(height: SkySemanticSpacing.itemGap),
                    PasswordField(
                      controller: _confirmController,
                      focusNode: _confirmFocusNode,
                      hintText: l10n.passwordConfirmHint,
                      icon: LucideIcons.keyRound,
                      isNewPassword: true,
                      enabled: !_isSaving,
                      errorText: _confirmError(l10n),
                      onChanged: _onChanged,
                      onSubmitted: (_) => _save(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: SkySpacing.s8),
              Text(
                l10n.passwordRuleHint(AuthRules.newPasswordMinLength),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (_errorText != null) ...<Widget>[
                const SizedBox(height: SkySemanticSpacing.itemGap),
                AuthNotice(message: _errorText!),
              ],
              const SizedBox(height: SkySpacing.s24),
              SkyButton(
                label: l10n.commonSave,
                size: SkyButtonSize.large,
                isLoading: _isSaving,
                onPressed: _canSave ? _save : null,
              ),
              const SizedBox(height: SkySemanticSpacing.itemGap),
              SkyButton(
                label: widget.mandatory
                    ? l10n.passwordCancelAndSignOut
                    : l10n.commonCancel,
                variant: SkyButtonVariant.ghost,
                onPressed: _isSaving ? null : _cancel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
