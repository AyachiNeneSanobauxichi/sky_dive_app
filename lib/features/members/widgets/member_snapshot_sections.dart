import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/members/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 申请快照分组（对齐 CC `MemberSnapshotSections`）：空字段不显示。学员没有执照分组。
class MemberSnapshotSections extends StatelessWidget {
  const MemberSnapshotSections({
    super.key,
    required this.value,
    required this.school,
  });

  final MemberSnapshot value;
  final bool school;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final v = value;
    List<Widget> rows(List<(String, String?)> fields) => <Widget>[
      for (final (label, text) in fields)
        if (text != null && text.isNotEmpty) InfoRow(label, text),
    ];
    String? number(num? n) => n?.toString();
    final name = "${v.lastName ?? ""}${v.firstName ?? ""}";
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        InfoSection(
          title: l10n.memberBasicInfo,
          children: rows(<(String, String?)>[
            (l10n.memberName, name),
            (l10n.bookingEmail, v.email),
            (l10n.bookingPhone, v.mobilePhone),
            (l10n.bookingBirthday, v.birthDate),
            (l10n.bookingAddress, v.streetLine1),
            (l10n.memberHeight, number(v.height)),
            (l10n.memberWeight, number(v.exitWeight)),
          ]),
        ),
        if (!school)
          InfoSection(
            title: l10n.memberLicense,
            children: rows(<(String, String?)>[
              (l10n.memberAssociation, v.associationName),
              (l10n.memberAssociationNumber, v.associationNumber),
              (l10n.memberLicenseNumber, v.licenseNumber),
              (l10n.memberLicenseEnd, v.licenseDateRow),
              (l10n.memberJumpCount, v.totalJumps?.toString()),
            ]),
          ),
        InfoSection(
          title: l10n.memberMedical,
          children: <Widget>[
            ...rows(<(String, String?)>[
              (l10n.memberEmergencyName, v.emergencyContactName),
              (l10n.memberEmergencyPhone, v.emergencyContactPhone),
              (
                l10n.memberMedication,
                v.medicationsStatus == _yes ? v.medications : l10n.memberNone,
              ),
              (
                l10n.memberAllergies,
                v.medicationAllergiesStatus == _yes
                    ? v.medicationAllergies
                    : l10n.memberNone,
              ),
              (l10n.memberInsuranceCompany, v.insuranceCompany),
              (l10n.memberInsurancePolicy, v.insurancePolicyNumber),
              (l10n.memberInsuranceEnd, v.insuranceExpirationDate),
              (l10n.bookingNotes, v.otherNotes),
            ]),
            HintText(l10n.memberFullDocumentHint),
          ],
        ),
      ],
    );
  }
}

/// 灰色说明文字。
class HintText extends StatelessWidget {
  const HintText(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s4),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: color ?? theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

const String _yes = "yes";
