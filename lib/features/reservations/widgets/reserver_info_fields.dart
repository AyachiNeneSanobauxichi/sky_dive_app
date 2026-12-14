import "package:flutter/material.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/reservation_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 预约人资料的编辑态：修改预约与现场资料修正共用（对齐 CC `RemoteBookingEditor`）。
class ReserverInfoEditing {
  ReserverInfoEditing(ReserverInfo info)
    : gender = info.gender,
      relationship = info.emergencyContactRelationship,
      transport = info.transport {
    name.text = info.userName;
    kana.text = info.userNameKana ?? "";
    phone.text = info.phone ?? "";
    email.text = info.email ?? "";
    birthday.text = info.birthDate ?? "";
    height.text = _number(info.height);
    weight.text = _number(info.weight);
    blood.text = info.bloodType ?? "";
    postal.text = info.postalCode ?? "";
    address.text = info.address ?? "";
    emName.text = info.emergencyContactName ?? "";
    emPhone.text = info.emergencyContactPhone ?? "";
    emAddress.text = info.emergencyContactAddress ?? "";
    notes.text = info.otherDisease ?? "";
  }

  final name = TextEditingController();
  final kana = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final birthday = TextEditingController();
  final height = TextEditingController();
  final weight = TextEditingController();
  final blood = TextEditingController();
  final postal = TextEditingController();
  final address = TextEditingController();
  final emName = TextEditingController();
  final emPhone = TextEditingController();
  final emAddress = TextEditingController();
  final notes = TextEditingController();
  int? gender;
  int? relationship;
  int? transport;

  List<TextEditingController> get _all => <TextEditingController>[
    name,
    kana,
    phone,
    email,
    birthday,
    height,
    weight,
    blood,
    postal,
    address,
    emName,
    emPhone,
    emAddress,
    notes,
  ];

  void dispose() {
    for (final c in _all) {
      c.dispose();
    }
  }

  static String _number(double? v) => v == null
      ? ""
      : (v == v.roundToDouble() ? v.toInt().toString() : v.toString());

  static String? _text(TextEditingController c) {
    final v = c.text.trim();
    return v.isEmpty ? null : v;
  }

  /// 把编辑结果合并进 [base]；姓名为空返回 null（必填）。
  ReserverInfo? apply(ReserverInfo base) {
    final userName = _text(name);
    if (userName == null) return null;
    return base.copyWith(
      userName: userName,
      userNameKana: _text(kana),
      phone: _text(phone),
      email: _text(email),
      gender: gender,
      birthDate: _text(birthday),
      height: double.tryParse(height.text.trim()),
      weight: double.tryParse(weight.text.trim()),
      bloodType: _text(blood),
      postalCode: _text(postal),
      address: _text(address),
      emergencyContactName: _text(emName),
      emergencyContactPhone: _text(emPhone),
      emergencyContactRelationship: relationship,
      emergencyContactAddress: _text(emAddress),
      transport: transport,
      otherDisease: _text(notes),
    );
  }
}

/// 基本信息 · 紧急联系人 · 交通 · 备注 四组字段。
class ReserverInfoFields extends StatelessWidget {
  const ReserverInfoFields({
    super.key,
    required this.editing,
    required this.enabled,
    required this.onChanged,
  });

  final ReserverInfoEditing editing;
  final bool enabled;

  /// 任一字段变化（父级据此标脏并重建）。
  final VoidCallback onChanged;

  Future<void> _pickBirthday(BuildContext context) async {
    final current = BusinessTime.dateOf(editing.birthday.text.trim());
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(now.year - _defaultAge),
      firstDate: DateTime(_minBirthYear),
      lastDate: now,
    );
    if (picked == null) return;
    editing.birthday.text = BusinessTime.keyOf(picked);
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    Widget field(
      TextEditingController c,
      String label, {
      TextInputType? keyboard,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: TextField(
        controller: c,
        enabled: enabled,
        onChanged: (_) => onChanged(),
        onTapOutside: skyDismissKeyboardOnTapOutside,
        keyboardType: keyboard,
        decoration: InputDecoration(labelText: label),
      ),
    );

    Widget picker(
      String label,
      int? value,
      List<(int, String)> items,
      ValueChanged<int?> onPicked,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
      child: DropdownButtonFormField<int>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: <DropdownMenuItem<int>>[
          for (final (v, text) in items)
            DropdownMenuItem<int>(value: v, child: Text(text)),
        ],
        onChanged: enabled
            ? (v) {
                onPicked(v);
                onChanged();
              }
            : null,
      ),
    );

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(
        top: SkySpacing.s8,
        bottom: SkySemanticSpacing.itemGap,
      ),
      child: Text(text, style: theme.textTheme.titleSmall),
    );

    const decimal = TextInputType.numberWithOptions(decimal: true);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        heading(l10n.bookingPersonalInfo),
        field(editing.name, l10n.bookingName),
        field(editing.kana, l10n.bookingNameKana),
        field(editing.phone, l10n.bookingPhone, keyboard: TextInputType.phone),
        field(
          editing.email,
          l10n.bookingEmail,
          keyboard: TextInputType.emailAddress,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
          child: TextField(
            controller: editing.birthday,
            readOnly: true,
            enabled: enabled,
            onTap: () => _pickBirthday(context),
            decoration: InputDecoration(
              labelText: l10n.bookingBirthday,
              suffixIcon: const Icon(
                LucideIcons.calendar,
                size: SkyIconSize.md,
              ),
            ),
          ),
        ),
        picker(l10n.bookingGender, editing.gender, <(int, String)>[
          (1, l10n.profileGenderMale),
          (2, l10n.profileGenderFemale),
        ], (v) => editing.gender = v),
        field(editing.height, l10n.profileHeight, keyboard: decimal),
        field(editing.weight, l10n.profileWeight, keyboard: decimal),
        field(editing.blood, l10n.bookingBloodType),
        field(
          editing.postal,
          l10n.bookingPostalCode,
          keyboard: TextInputType.number,
        ),
        field(editing.address, l10n.bookingAddress),
        heading(l10n.bookingEmergency),
        field(editing.emName, l10n.emergencyName),
        field(
          editing.emPhone,
          l10n.emergencyPhone,
          keyboard: TextInputType.phone,
        ),
        picker(
          l10n.emergencyRelationship,
          editing.relationship,
          <(int, String)>[
            for (final (i, label) in relationshipLabels(l10n).indexed)
              (i + 1, label),
          ],
          (v) => editing.relationship = v,
        ),
        field(editing.emAddress, l10n.emergencyAddress),
        heading(l10n.bookingTransport),
        picker(l10n.bookingTransport, editing.transport, <(int, String)>[
          (1, transportLabel(1, l10n)),
          (2, transportLabel(2, l10n)),
        ], (v) => editing.transport = v),
        field(editing.notes, l10n.bookingNotes),
      ],
    );
  }
}

const int _defaultAge = 30;
const int _minBirthYear = 1900;
