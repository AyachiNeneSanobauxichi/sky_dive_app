import "dart:convert";

/// 认证相关的输入规则（与 BB 的校验保持一致，客户端只是提前拦一道）。
abstract final class AuthRules {
  /// 登录账号：3–64 位字母、数字或 `. _ @ -`（BB `LoginForm.loginName` 的正则）。
  static final RegExp _username = RegExp(r"^[A-Za-z0-9._@-]{3,64}$");

  static const int usernameMaxLength = 64;

  /// 新密码最少字符数。
  static const int newPasswordMinLength = 12;

  /// 密码最多 **72 字节**（UTF-8）：BB 用 bcrypt，超过 72 字节的部分会被静默截断，
  /// 所以按字节而不是按字符数限。
  static const int passwordMaxBytes = 72;

  static bool isValidUsername(String value) => _username.hasMatch(value.trim());

  static bool fitsPasswordBytes(String value) =>
      utf8.encode(value).length <= passwordMaxBytes;

  /// 新密码是否满足长度规则。强度等其余规则由服务端判断并返回文案。
  static bool isValidNewPassword(String value) =>
      value.length >= newPasswordMinLength && fitsPasswordBytes(value);
}
