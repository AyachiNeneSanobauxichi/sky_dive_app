import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/info_rows.dart";
import "package:sky_dive/features/reservations/widgets/reservation_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 可展开的摘要卡（对齐 CC `BookingSummarySection`）：点卡头展开 / 收起明细。
class ExpandableSummaryCard extends StatefulWidget {
  const ExpandableSummaryCard({
    super.key,
    required this.header,
    required this.details,
  });

  final Widget header;
  final List<Widget> details;

  @override
  State<ExpandableSummaryCard> createState() => _ExpandableSummaryCardState();
}

class _ExpandableSummaryCardState extends State<ExpandableSummaryCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                SkySemanticSpacing.cardPadding,
                SkySpacing.s12,
                SkySpacing.s4,
                SkySpacing.s12,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(child: widget.header),
                  SizedBox.square(
                    dimension: SkyControlSize.minTapTarget,
                    child: Icon(
                      _expanded
                          ? LucideIcons.chevronUp
                          : LucideIcons.chevronDown,
                      size: SkyIconSize.md,
                      semanticLabel: _expanded
                          ? l10n.bookingCollapse
                          : l10n.bookingExpand,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: SkyMotion.fast,
            curve: SkyMotion.standard,
            child: _expanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(
                      SkySemanticSpacing.cardPadding,
                      0,
                      SkySemanticSpacing.cardPadding,
                      SkySpacing.s12,
                    ),
                    child: Column(children: widget.details),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// 预约资料只读分组：课程、个人信息、紧急联系人、交通与备注（对齐 CC
/// `BookingCourseSection` / `BookingPersonalInformation`）。
class BookingInfoSections extends StatelessWidget {
  const BookingInfoSections({super.key, required this.details});

  final BookingDetails details;

  static String? _measure(double? v) => v == null
      ? null
      : (v == v.roundToDouble() ? v.toInt().toString() : v.toString());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final info = details.info;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        InfoSection(
          title: l10n.bookingCourse,
          children: <Widget>[
            InfoRow(l10n.bookingCourse, courseLabel(info.cameraNumber, l10n)),
            InfoRow(l10n.bookingCameraOption, info.cameraNumber.toString()),
            InfoRow(
              l10n.bookingStatus,
              bookingStatusLabel(details.booking.bookingStatus, l10n),
            ),
            InfoRow(
              l10n.depositStatus,
              depositLabel(details.depositStatus, l10n),
            ),
          ],
        ),
        InfoSection(
          title: l10n.bookingPersonalInfo,
          children: <Widget>[
            InfoRow(l10n.bookingName, info.userName),
            InfoRow(l10n.bookingNameKana, info.userNameKana),
            InfoRow(l10n.bookingPhone, info.phone),
            InfoRow(l10n.bookingEmail, info.email),
            InfoRow(l10n.bookingBirthday, info.birthDate),
            if (info.gender != null)
              InfoRow(
                l10n.bookingGender,
                info.gender == 1
                    ? l10n.profileGenderMale
                    : l10n.profileGenderFemale,
              ),
            InfoRow(l10n.profileHeight, _measure(info.height)),
            InfoRow(l10n.profileWeight, _measure(info.weight)),
            InfoRow(l10n.bookingBloodType, info.bloodType),
            InfoRow(l10n.bookingPostalCode, info.postalCode),
            InfoRow(l10n.bookingAddress, info.address),
          ],
        ),
        InfoSection(
          title: l10n.bookingEmergency,
          children: <Widget>[
            InfoRow(l10n.emergencyName, info.emergencyContactName),
            InfoRow(l10n.emergencyPhone, info.emergencyContactPhone),
            if (info.emergencyContactRelationship != null)
              InfoRow(
                l10n.emergencyRelationship,
                relationshipLabel(info.emergencyContactRelationship, l10n),
              ),
            InfoRow(l10n.emergencyAddress, info.emergencyContactAddress),
          ],
        ),
        InfoSection(
          title: null,
          children: <Widget>[
            InfoRow(
              l10n.bookingTransport,
              info.transport == null
                  ? null
                  : transportLabel(info.transport!, l10n),
            ),
            InfoRow(l10n.bookingNotes, info.otherDisease),
          ],
        ),
      ],
    );
  }
}
