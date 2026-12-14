/// 认证模块（auth）：员工登录、会话恢复、测试站门禁、生物识别登录、强制 / 主动改密，
/// 以及会话契约（账号 + 服务端规则 + 模块权限）。
///
/// 需求见 `agent/service/auth/auth.md`（页面）与 `auth.api.md`（接口）v3。
library;

export "controllers/index.dart";
export "domain/index.dart";
export "screens/index.dart";
export "widgets/index.dart";
