import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 资料卡（对齐 CC 个人页顶部）：头像 · 展示名 · 账号 · 昵称 · 身份。整卡可点进编辑。
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.session, required this.onTap});

  final StaffSession session;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final account = session.account;
    final languageCode = Localizations.localeOf(context).languageCode;
    // 身份名以服务端规则为准（管理员可在后台改名）；规则里没有该语言时退回身份码。
    final identities = session.orderedIdentities
        .map((code) => session.identityLabel(code, languageCode) ?? code)
        .join(" / ");
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Semantics(
      button: true,
      label: l10n.profileEditTitle,
      child: SkyGlassCard(
        onTap: onTap,
        child: Row(
          spacing: SkySpacing.s16,
          children: <Widget>[
            ProfileAvatar(name: account.preferredName),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SkySpacing.s4,
                children: <Widget>[
                  Text(
                    account.preferredName,
                    style: theme.textTheme.titleLarge,
                  ),
                  Text(account.loginName, style: muted),
                  if (account.nickname.trim().isNotEmpty &&
                      account.nickname.trim() != account.preferredName)
                    Text(account.nickname, style: muted),
                  if (identities.isNotEmpty)
                    Text(
                      l10n.profileIdentities(identities),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                ],
              ),
            ),
            Icon(
              LucideIcons.pencil,
              size: SkyIconSize.md,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

/// 名字首字母头像（取前两个词的首字符，对齐 CC）。
///
/// 服务端头像需要带业务令牌下载，留待官网资料编辑一并接入。
// TODO(profile): 有 avatarPath 时经鉴权通道下载并展示真实头像。
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.name});

  final String name;

  String get _initials {
    final words = name.trim().split(RegExp(r"\s+"));
    return words
        .where((w) => w.isNotEmpty)
        .take(_initialCount)
        .map((w) => w.characters.first)
        .join()
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: _size,
      height: _size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SkyGradients.brandFor(theme.brightness),
      ),
      child: Text(
        _initials,
        style: theme.textTheme.titleMedium?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
    );
  }
}

const double _size = SkySpacing.s56;
const int _initialCount = 2;
