import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 密码输入框（带明文切换）。
///
/// 手机上盲打一串带数字的密码，错一位就是一次登录失败，而失败之后用户
/// **仍然不知道自己错在哪**。一个眼睛图标把这个死循环打断；默认仍是隐藏——
/// 前台、机库旁边站着人的场景更常见。
///
/// 不在这里限长度：BB 的上限是 **72 字节**而不是 72 个字符（bcrypt），
/// 按字符截断会把含中日文的密码截坏，字节校验由调用方在提交前做。
class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.icon = LucideIcons.lockKeyhole,
    this.enabled = true,
    this.isNewPassword = false,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction = TextInputAction.done,
    this.errorText,
    this.autofillHints,
  });

  final TextEditingController controller;
  final String hintText;
  final FocusNode? focusNode;
  final IconData icon;
  final bool enabled;

  /// 改密场景：提示系统密码管理器"这是新密码"，它才会提议**保存**而不是填旧的。
  final bool isNewPassword;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction textInputAction;

  /// 就地错误（字段校验或服务端返回、属于这个字段的错误）。
  final String? errorText;

  /// 自定义自动填充提示；门禁密码传空列表。
  final Iterable<String>? autofillHints;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscured = true;

  void _toggle() {
    HapticFeedback.selectionClick();
    setState(() => _obscured = !_obscured);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      obscureText: _obscured,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      onTapOutside: skyDismissKeyboardOnTapOutside,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints:
          widget.autofillHints ??
          <String>[
            if (widget.isNewPassword)
              AutofillHints.newPassword
            else
              AutofillHints.password,
          ],
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: widget.hintText,
        errorText: widget.errorText,
        errorMaxLines: 3,
        prefixIcon: Icon(widget.icon, size: SkyIconSize.md),
        suffixIcon: IconButton(
          onPressed: widget.enabled ? _toggle : null,
          tooltip: _obscured ? l10n.authShowPassword : l10n.authHidePassword,
          icon: Icon(
            _obscured ? LucideIcons.eye : LucideIcons.eyeOff,
            size: SkyIconSize.md,
          ),
        ),
      ),
    );
  }
}
