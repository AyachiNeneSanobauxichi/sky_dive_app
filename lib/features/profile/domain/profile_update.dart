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
/// 官网公开资料（跳数 / 介绍 / 头像）只有拥有公开权时才带（[publicFieldsPresent]）；
/// 管理开关只有本人可用管理模式时才带（[managementEnabled] 非 null）。
/// 没带的部分服务端不会动——**不能**传空值，那等于把它们清掉。
@freezed
abstract class ProfileUpdate with _$ProfileUpdate {
  const factory ProfileUpdate({
    required String displayName,
    required String nickname,
    required String phone,
    double? height,
    double? weight,
    StaffGender? gender,

    /// 是否提交官网公开资料（本人有 `profile.publish` 或为超级管理员）。
    @Default(false) bool publicFieldsPresent,
    int? jumpCount,
    String? biography,

    /// 新头像（已压缩 JPEG 的 base64）；null 表示保留原头像。
    String? avatarBase64,
    @Default(false) bool removeAvatar,

    /// 管理开关；null 表示不改。
    bool? managementEnabled,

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
  static const int biographyMaxLength = 2000;
  static const int jumpCountMax = 1000000;

  /// 头像：长边 512px、JPEG、≤300KB。
  static const int avatarPixels = 512;
  static const int avatarQuality = 75;
  static const int avatarMaxBytes = 300000;
}
