import "package:freezed_annotation/freezed_annotation.dart";

part "profile_update.freezed.dart";

/// 性别（BB 码 1 / 2 / 3）。
enum StaffGender {
  male(1),
  female(2),
  other(3);

  const StaffGender(this.code);

  final int code;

  static StaffGender? fromCode(int? code) {
    for (final gender in values) {
      if (gender.code == code) return gender;
    }
    return null;
  }
}

/// 本人资料修改（对齐 CC `RemoteProfileEditor` 的"个人信息"一栏）。
///
/// 官网公开资料（跳伞次数 / 简介 / 头像）与管理模式不在本期：提交时明确告诉
/// 服务端"这两块没带"，它就不会动——**不能**传空值，那等于把它们清掉。
@freezed
abstract class ProfileUpdate with _$ProfileUpdate {
  const factory ProfileUpdate({
    required String displayName,
    required String nickname,
    required String phone,
    double? height,
    double? weight,
    StaffGender? gender,

    /// 账号版本号（乐观锁）：别人刚改过这个账号时服务端返回冲突，而不是悄悄覆盖。
    required int revision,
  }) = _ProfileUpdate;
}

/// 资料字段的校验上限（与 BB `ProfileForm` 一致；超了服务端也会拒，前端先拦住少走一趟）。
abstract final class ProfileRules {
  static const int displayNameMaxLength = 100;
  static const int nicknameMaxLength = 100;
  static const int phoneMaxLength = 30;
  static const double heightMin = 1;
  static const double heightMax = 300;
  static const double weightMin = 1;
  static const double weightMax = 500;
}
