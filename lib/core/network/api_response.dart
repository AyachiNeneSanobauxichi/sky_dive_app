/// BB（skyen-booking-api）统一响应信封：
/// `{ "status": 200, "errMsgList": [{ "code": "AUTH001", "message": "..." }], "data": ... }`。
///
/// 约定：`status == 200` 为成功。失败时 BB **同时**返回非 2xx 的 HTTP 状态码与同形信封，
/// 所以失败信封多半由 `ErrorInterceptor` 从 `DioException.response` 里读出；
/// `ResponseInterceptor` 只兜"HTTP 2xx 但 status 非 200"这一种少见情况。
/// 业务层不直接接触本类，只拿到解包后的 `data`。
class ApiResponse {
  const ApiResponse({
    required this.status,
    required this.errors,
    required this.data,
  });

  /// 信封状态：200 成功，其余与 HTTP 状态码同义（400 / 401 / 403 / 409 …）。
  final int status;

  /// 错误列表。成功时为空；失败时**第一条**是给用户看的那一条（与 CC 一致）。
  final List<ApiErrorMessage> errors;

  /// 实际业务数据，结构随接口而定（Map / List / 基本类型 / null）。
  final dynamic data;

  static const int successStatus = 200;

  bool get isSuccess => status == successStatus;

  /// 第一条错误（如有）。
  ApiErrorMessage? get firstError => errors.isEmpty ? null : errors.first;

  /// 判断一段 JSON 是不是 BB 信封。
  ///
  /// 只认 `status` + `errMsgList` 两个键同时存在：单看 `status` 会把业务数据里
  /// 恰好叫 status 的对象（预约状态、会员状态…）误当成信封解包。
  static bool looksLikeEnvelope(Object? json) =>
      json is Map<String, dynamic> &&
      json.containsKey("status") &&
      json.containsKey("errMsgList");

  /// 从原始 JSON 解析。字段缺失时给出安全默认，避免解析即崩。
  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    final rawErrors = json["errMsgList"];
    return ApiResponse(
      status: (json["status"] as num?)?.toInt() ?? -1,
      errors: rawErrors is List
          ? rawErrors
                .whereType<Map<String, dynamic>>()
                .map(ApiErrorMessage.fromJson)
                .toList(growable: false)
          : const <ApiErrorMessage>[],
      data: json["data"],
    );
  }
}

/// 信封里的一条错误：业务码（如 `AUTH001`、`VERSION_CONFLICT`）+ 服务端已本地化的文案。
class ApiErrorMessage {
  const ApiErrorMessage({required this.code, required this.message});

  final String code;
  final String message;

  factory ApiErrorMessage.fromJson(Map<String, dynamic> json) =>
      ApiErrorMessage(
        code: json["code"] as String? ?? "",
        message: json["message"] as String? ?? "",
      );
}
