import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 账号输入框（业务账号 / 门禁账号共用）。
///
/// 账号是 BB 的 `loginName`：只允许字母、数字和 `. _ @ -`，所以关掉自动大写、
/// 自动纠错，并在输入这一步就挡掉空格——手机键盘在词尾自动补的那个空格
/// 是最常见的"登录失败"来源，而用户完全看不见它。
class UsernameField extends StatelessWidget {
  const UsernameField({
    super.key,
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.icon = LucideIcons.user,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction = TextInputAction.next,
    this.autofillHints = const <String>[AutofillHints.username],
  });

  final TextEditingController controller;
  final String hintText;
  final FocusNode? focusNode;
  final IconData icon;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction textInputAction;

  /// 门禁账号传空列表：不能让系统密码管理器把业务账号填进门禁栏。
  final Iterable<String> autofillHints;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: textInputAction,
      onTapOutside: skyDismissKeyboardOnTapOutside,
      textCapitalization: TextCapitalization.none,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: autofillHints,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.deny(RegExp(r"\s")),
        LengthLimitingTextInputFormatter(AuthRules.usernameMaxLength),
      ],
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon, size: SkyIconSize.md),
      ),
    );
  }
}
