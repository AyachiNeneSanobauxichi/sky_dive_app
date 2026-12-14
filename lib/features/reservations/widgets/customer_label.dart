import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/reservation_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 顾客标签（对齐 CC `ReservationCustomerLabel`）：首字头像 + 姓名，
/// 下面一行是"顾客"标记、性别、小组、课程与状态图标（爽约 / 已付款 / 未付款）。
class CustomerLabel extends StatelessWidget {
  const CustomerLabel({
    super.key,
    required this.name,
    required this.cameras,
    required this.status,
    this.group,
    this.gender,
    this.registered,
  });

  final String name;
  final String? group;
  final int cameras;
  final int status;
  final int? gender;

  /// 当天登记的付款状态；null 不显示。
  final bool? registered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final color = context.statusColors.success;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final registered = this.registered;

    return Row(
      spacing: SkySpacing.s12,
      children: <Widget>[
        CircleAvatar(
          radius: SkyIconSize.xl / 2 + SkySpacing.s2,
          backgroundColor: color.withValues(alpha: _tintAlpha),
          child: Text(
            name.characters.firstOrNull ?? "",
            style: theme.textTheme.labelLarge?.copyWith(color: color),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SkySpacing.s4,
            children: <Widget>[
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall,
              ),
              Wrap(
                spacing: SkySpacing.s12,
                runSpacing: SkySpacing.s2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  _Meta(
                    icon: LucideIcons.idCard,
                    text: l10n.bookingCustomerTag,
                    style: muted?.copyWith(color: color),
                  ),
                  if (gender != null)
                    Text(_genderSymbol(gender!), style: muted),
                  _Meta(
                    icon: LucideIcons.users,
                    text: (group?.isNotEmpty ?? false) ? group! : missing,
                    style: muted,
                  ),
                  _Meta(
                    icon: LucideIcons.package,
                    text: courseLabel(cameras, l10n),
                    style: muted,
                  ),
                  if (status == BookingStatus.noShow)
                    Semantics(
                      label: l10n.bookingNoShowLabel,
                      child: Icon(
                        LucideIcons.circleX,
                        size: SkyIconSize.sm,
                        color: theme.colorScheme.error,
                      ),
                    )
                  else if (registered != null)
                    Semantics(
                      label: registered
                          ? l10n.bookingPaidLabel
                          : l10n.bookingUnpaidLabel,
                      child: Icon(
                        registered
                            ? LucideIcons.circleCheck
                            : LucideIcons.clock,
                        size: SkyIconSize.sm,
                        color: registered
                            ? context.statusColors.success
                            : context.statusColors.warning,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  static String _genderSymbol(int gender) => switch (gender) {
    1 => "♂",
    2 => "♀",
    _ => "⚥",
  };
}

const double _tintAlpha = 0.12;

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text, this.style});

  final IconData icon;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: SkySpacing.s4,
      children: <Widget>[
        Icon(icon, size: SkyIconSize.xs, color: style?.color),
        Text(text, style: style),
      ],
    );
  }
}
