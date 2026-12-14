import "package:flutter/foundation.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";

/// 环境配置的唯一读取入口。
///
/// 为什么集中一处：`.env` 的裸读（`dotenv.env["X"]`）散落各业务会导致 key
/// 拼写漂移、缺省值不一致。这里统一做「读取 + 默认值 + 类型转换」，业务只依赖 `Env`。
/// 若 `.env` 未加载或缺字段，回退到本地开发默认值，保证不会因缺配置而崩溃。
abstract final class Env {
  /// 服务器根地址（**不含**路径前缀）。
  ///
  /// 默认指向本机 BB（`skyen-booking-api`，端口 8081）；连测试站时在 `.env` 写
  /// `https://skyworksjp.com`，并把 [apiPrefix] 设为 `/api`（反向代理再转到 `/booking-api`）。
  static String get baseUrl =>
      _stripTrailingSlash(_read("BASE_URL") ?? "http://127.0.0.1:8081");

  /// 全局接口前缀。本机直连 BB 为 `/booking-api`，经测试站反向代理为 `/api`。
  static String get apiPrefix =>
      _ensureLeadingSlash(_read("API_PREFIX") ?? "/booking-api");

  /// 真实请求根地址 = [baseUrl] + [apiPrefix]。
  static String get apiBaseUrl => "$baseUrl$apiPrefix";

  /// 是否启用网络详细日志（PrettyDioLogger）。生产应关闭。
  static bool get enableLogging =>
      (_read("ENABLE_LOGGING") ?? "true").toLowerCase() == "true";

  /// 测试站门禁账号的**开发期预填值**。
  ///
  /// 只在 debug 构建读取：门禁凭据不能随 release 包下发（`.env` 是打进包里的 asset）。
  /// 与 CC 的 `LocalTesting.private.xcconfig` 同一用途，业务账号密码**不**放这里。
  static String get testGateUsername =>
      kDebugMode ? (_read("TEST_GATE_USERNAME") ?? "") : "";

  static String get testGatePassword =>
      kDebugMode ? (_read("TEST_GATE_PASSWORD") ?? "") : "";

  /// 读一个环境变量，读不到返回 null。
  ///
  /// **必须先判 `isInitialized`**：`dotenv.maybeGet` 内部走 `dotenv.env`，而后者在
  /// 未成功 `load()` 时直接抛 `NotInitializedError`——名字里的 "maybe" 只覆盖
  /// 「key 不存在」，不覆盖「根本没加载」。少了这道判断，上面所有"回退到默认值"的
  /// 承诺都是假的。
  static String? _read(String key) =>
      dotenv.isInitialized ? dotenv.maybeGet(key) : null;

  /// 去掉末尾斜杠，避免与前缀拼出 `//`。
  static String _stripTrailingSlash(String v) =>
      v.endsWith("/") ? v.substring(0, v.length - 1) : v;

  /// 确保前缀以 `/` 开头，保证与 baseUrl 正确拼接。
  static String _ensureLeadingSlash(String v) => v.startsWith("/") ? v : "/$v";
}
