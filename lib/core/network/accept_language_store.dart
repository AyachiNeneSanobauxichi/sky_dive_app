import "package:flutter/widgets.dart";

/// 当前界面语言对应的 `Accept-Language` 头。
///
/// BB 按这个头返回本地化的错误文案（`errMsgList[].message`），所以它必须跟着
/// **实际生效**的界面语言走——包括"跟随系统"时系统解析出来的那一种。
/// 实际 locale 只有在 `MaterialApp` 里才拿得到，由 `app.dart` 每次构建时写入；
/// core 不反向依赖 settings，拦截器只从这里同步读。
class AcceptLanguageStore {
  String _value = _english;

  String get value => _value;

  /// 按界面语言写入。只认三种界面语言，其余一律英语（与界面回退规则一致）。
  void update(Locale locale) {
    _value = switch (locale.languageCode) {
      "zh" => _chinese,
      "ja" => _japanese,
      _ => _english,
    };
  }

  static const String _chinese = "zh-CN";
  static const String _japanese = "ja-JP";
  static const String _english = "en-US";
}
