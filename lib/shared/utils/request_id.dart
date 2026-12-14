import "package:uuid/uuid.dart";

/// 写请求的幂等请求号（BB `requestId`）。
///
/// BB 按它去重：同一个请求号重发只会执行一次。所以**同一次用户操作的重试要复用
/// 同一个请求号**，内容变了才换新的——网络超时后用户再点一次，不会变成两次提交。
String newRequestId() => const Uuid().v4();
