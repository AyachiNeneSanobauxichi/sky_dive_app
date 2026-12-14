import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:image_picker/image_picker.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/registration/controllers/index.dart";
import "package:sky_dive/features/registration/data/index.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/features/registration/widgets/index.dart";
import "package:sky_dive/features/reservations/domain/index.dart";
import "package:sky_dive/features/reservations/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 已生成、待上传的一组文件。内容不变的重试沿用同一组文件 id（服务端幂等）。
typedef _Staged = List<ConsentFile>;

/// 登记确认（对齐 CC `RemoteVisitorConsentEditor(includesPayment: true)`）。
///
/// 顺序：现场称重确认 → 证件正反面拍照 → 逐份阅读并勾选三项确认 → 签名
/// → 「确认现场书类与签名」（上传证件 / 签名 / PDF 后确认）→ 支付。
/// 体重确认会清空已勾选与签名（PDF 须用现场体重重新签署）。
class ConsentScreen extends ConsumerStatefulWidget {
  const ConsentScreen({super.key, required this.participationId});

  final String participationId;

  @override
  ConsumerState<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends ConsumerState<ConsentScreen> {
  final _weight = TextEditingController();
  bool _weightLoaded = false;
  String _weightRequestId = newRequestId();

  Uint8List? _front;
  Uint8List? _back;
  Uint8List? _signature;
  DateTime? _signedAt;
  final Set<CheckinDocument> _read = <CheckinDocument>{};
  final Set<CheckinDocument> _checked = <CheckinDocument>{};
  String? _termsVersion;

  bool _saving = false;
  String? _error;
  _Staged? _staged;
  String _requestId = newRequestId();
  String _resumeRequestId = newRequestId();

  RegistrationController get _controller =>
      ref.read(registrationControllerProvider(widget.participationId).notifier);

  bool get _hasProgress =>
      _front != null ||
      _back != null ||
      _signature != null ||
      _checked.isNotEmpty;

  @override
  void dispose() {
    _weight.dispose();
    super.dispose();
  }

  /// 任何确认内容变化：作废已生成的文件与请求号。
  void _progressChanged() {
    _staged = null;
    _requestId = newRequestId();
  }

  void _resetConfirmations() {
    _read.clear();
    _checked.clear();
    _signature = null;
    _signedAt = null;
    _progressChanged();
  }

  Future<void> _run(Future<void> Function() action, {String? success}) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await action();
      if (mounted && success != null) SkyToast.success(context, success);
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        setState(
          () => _error = error is _FileTooLarge
              ? l10n.registrationFileLimit
              : localizedFailureMessage(error, l10n),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _resume() => _run(() async {
    await _controller.resume(_resumeRequestId);
    _resumeRequestId = newRequestId();
  });

  Future<void> _confirmWeight(double weight) {
    final l10n = AppLocalizations.of(context);
    return _run(() async {
      await _controller.confirmWeight(weight, _weightRequestId);
      _weightRequestId = newRequestId();
      setState(_resetConfirmations);
    }, success: l10n.registrationWeightSaved);
  }

  Future<void> _capture({required bool front}) async {
    final l10n = AppLocalizations.of(context);
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: RegistrationRules.identityMaxPixels,
        maxHeight: RegistrationRules.identityMaxPixels,
        imageQuality: RegistrationRules.identityQuality,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.length > RegistrationRules.maxFileBytes) {
        SkyToast.error(context, l10n.registrationFileLimit);
        return;
      }
      setState(() {
        front ? _front = bytes : _back = bytes;
        _progressChanged();
      });
    } on PlatformException {
      if (mounted) SkyToast.error(context, l10n.identityCameraUnavailable);
    }
  }

  Future<void> _readDocument(
    CheckinDocument document,
    CheckinTerms terms,
  ) async {
    final l10n = AppLocalizations.of(context);
    final agreed = await showTermsReader(
      context,
      title: checkinDocumentTitle(document, l10n),
      content: terms.documents[document.name] ?? "",
    );
    if (!agreed || !mounted) return;
    setState(() {
      _read.add(document);
      _checked.add(document);
      _progressChanged();
    });
  }

  Future<void> _sign() async {
    final png = await showSignatureCapture(context);
    if (png == null || !mounted) return;
    setState(() {
      _signature = png;
      _signedAt = DateTime.now();
      _progressChanged();
    });
  }

  /// 生成要上传的四份文件（证件正反面 / 签名 / 登记确认 PDF），并检查单份大小。
  Future<_Staged> _stage(RegistrationRecord record, CheckinTerms terms) async {
    final cached = _staged;
    if (cached != null) return cached;
    final l10n = AppLocalizations.of(context);
    final pdf = await ConsentPdfBuilder.build(
      body: _pdfBody(record.booking, terms, l10n),
      signatureTitle: l10n.signature,
      signaturePng: _signature!,
    );
    final files = <ConsentFile>[
      (
        documentId: newRequestId(),
        kind: RegistrationRules.kindIdentity,
        bytes: _front!,
        fileName: _frontName,
        contentType: _jpeg,
      ),
      (
        documentId: newRequestId(),
        kind: RegistrationRules.kindIdentity,
        bytes: _back!,
        fileName: _backName,
        contentType: _jpeg,
      ),
      (
        documentId: newRequestId(),
        kind: RegistrationRules.kindSignature,
        bytes: _signature!,
        fileName: _signatureName,
        contentType: _png,
      ),
      (
        documentId: newRequestId(),
        kind: RegistrationRules.kindRegistration,
        bytes: pdf,
        fileName: _pdfName,
        contentType: _pdf,
      ),
    ];
    if (files.any((f) => f.bytes.length > RegistrationRules.maxFileBytes)) {
      throw _FileTooLarge();
    }
    return _staged = files;
  }

  /// PDF 正文（对齐 CC `VisitorConsentPDF` 的字段顺序）。
  String _pdfBody(
    BookingDetails details,
    CheckinTerms terms,
    AppLocalizations l10n,
  ) {
    final info = details.info;
    final booking = details.booking;
    String or(String? v) => v ?? missing;
    final lines = <String>[
      "DD",
      l10n.consentPdfTitle,
      info.userName,
      "${l10n.bookingBirthday}: ${or(birthdayWithAge(info.birthDate, l10n, on: _signedAt))}",
      "${l10n.bookingPhone}: ${or(info.phone)}",
      "${l10n.bookingEmail}: ${or(info.email)}",
      "${l10n.profileWeight}: ${or(info.weight?.toString())} kg",
      "${l10n.bookingAddress}: ${or(info.address)}",
      "${l10n.bookingEmergency}: ${or(info.emergencyContactName)} / ${or(info.emergencyContactPhone)}",
      "${l10n.bookingNotes}: ${info.otherDisease ?? ""}",
      "${l10n.signatureTime}: ${BusinessTime.toIso(_signedAt!)}",
      "${booking.bookingId} / revision ${booking.revision}",
      "${l10n.consentPdfTermsVersion}: ${terms.version}",
      "${l10n.bookingNameKana}: ${or(info.userNameKana)}",
      "${l10n.bookingGender}: ${info.gender == null ? missing : (info.gender == 1 ? l10n.profileGenderMale : l10n.profileGenderFemale)}",
      "${l10n.profileHeight}: ${or(info.height?.toString())} cm",
      "${l10n.bookingBloodType}: ${or(info.bloodType)}",
      "${l10n.bookingPostalCode}: ${or(info.postalCode)}",
      "${l10n.emergencyAddress}: ${or(info.emergencyContactAddress)}",
      "${l10n.bookingCourse}: ${courseLabel(info.cameraNumber, l10n)}",
      "${l10n.bookingCameraCount}: ${info.cameraNumber}",
      "${l10n.bookingDate}: ${BusinessTime.toIso(booking.startAt)}",
      "${l10n.bookingGroup}: ${or(booking.groupName)}",
      for (final d in CheckinDocument.values)
        "\n${checkinDocumentTitle(d, l10n)}\n${terms.documents[d.name] ?? ""}",
    ];
    return lines.join("\n");
  }

  Future<void> _submit(RegistrationRecord record, CheckinTerms terms) {
    return _run(() async {
      final files = await _stage(record, terms);
      final signedAt = BusinessTime.toIso(_signedAt!);
      final requestId = _requestId;
      await _controller.submitConsent(
        files: files,
        form: (revision) => ConsentFormDto(
          requestId: requestId,
          revision: revision,
          locale: terms.locale,
          termsVersion: terms.version,
          identityDocumentId: files[0].documentId,
          identityBackDocumentId: files[1].documentId,
          signatureDocumentId: files[2].documentId,
          pdfDocumentId: files[3].documentId,
          signedAt: signedAt,
        ),
      );
      if (!mounted) return;
      HapticFeedback.lightImpact();
      // 已提交：清掉本地照片与签名，离开不再提示。
      setState(() {
        _front = null;
        _back = null;
        _resetConfirmations();
      });
      await context.push(
        context.childLocation(<String>[RoutePath.paymentSegment]),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = registrationControllerProvider(widget.participationId);
    final state = ref.watch(provider);
    final locale = RegistrationRules.termsLocale(
      Localizations.localeOf(context).languageCode,
    );
    final termsState = ref.watch(checkinTermsProvider(locale));
    final canModify = ref.watch(
      authControllerProvider.select(
        (s) =>
            s.value?.sessionOrNull?.allows("registration", "modify") ?? false,
      ),
    );
    final canAdd = ref.watch(
      authControllerProvider.select(
        (s) => s.value?.sessionOrNull?.allows("registration", "add") ?? false,
      ),
    );
    final record = state.value;
    final terms = termsState.value;

    if (record != null && !_weightLoaded) {
      _weightLoaded = true;
      final p = record.participation;
      final w = p.confirmedWeightKg ?? p.weight;
      if (w != null) _weight.text = w.toString();
    }
    // 条款换了版本：之前的阅读与勾选作废。
    if (terms != null && _termsVersion != terms.version) {
      if (_termsVersion != null) {
        _read.clear();
        _checked.clear();
        _progressChanged();
      }
      _termsVersion = terms.version;
    }

    final error = state.error ?? termsState.error;
    final Widget body;
    if ((record == null || terms == null) && error != null) {
      body = ListView(
        padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        children: <Widget>[
          SkyRetryCard(
            message: localizedFailureMessage(error, l10n),
            retryLabel: l10n.commonRetry,
            isRetrying: state.isLoading || termsState.isLoading,
            onRetry: () {
              ref.invalidate(provider);
              ref.invalidate(checkinTermsProvider(locale));
            },
          ),
        ],
      );
    } else if (record == null || terms == null) {
      body = Skeletonizer(
        child: ListView(
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            for (var i = 0; i < _skeletonRows; i++)
              InfoRow(BoneMock.words(1), BoneMock.words(2)),
          ],
        ),
      );
    } else {
      body = _form(
        context,
        record,
        terms,
        canModify: canModify,
        canAdd: canAdd,
      );
    }

    return PopScope(
      canPop: !_saving && !_hasProgress,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.registrationConfirmation)),
        body: body,
      ),
    );
  }

  Widget _form(
    BuildContext context,
    RegistrationRecord record,
    CheckinTerms terms, {
    required bool canModify,
    required bool canAdd,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final p = record.participation;
    final info = record.booking.info;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final danger = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.error,
    );

    // 已付款但修正资料后仍可重新称重、签署，不要求先退款（CC 同款）。
    final canEdit =
        !_saving &&
        canModify &&
        p.state == ParticipationState.arrived &&
        (!p.paid || !p.documentsConfirmed);
    final entered = RegistrationRules.parseWeight(_weight.text);
    final weightConfirmed = p.weightConfirmedAs(entered);
    final checksReady =
        _checked.length == CheckinDocument.values.length &&
        _read.length == CheckinDocument.values.length;
    final ready =
        weightConfirmed &&
        checksReady &&
        _front != null &&
        _back != null &&
        _signature != null;
    final over = (entered ?? 0) > RegistrationRules.warnWeight;
    final signedAt = _signedAt;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        SkySemanticSpacing.screenPadding,
        SkySpacing.s16,
        SkySemanticSpacing.screenPadding,
        SkySemanticSpacing.sectionGap + MediaQuery.paddingOf(context).bottom,
      ),
      children: <Widget>[
        if (p.isWithdrawn)
          InfoSection(
            title: null,
            children: <Widget>[
              Text(l10n.registrationResumeHint, style: muted),
              const SizedBox(height: SkySpacing.s8),
              SkyButton(
                label: l10n.registrationResume,
                variant: SkyButtonVariant.secondary,
                isLoading: _saving,
                onPressed: canAdd && !_saving ? _resume : null,
              ),
            ],
          )
        else if (!canEdit && !_saving)
          Padding(
            padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
            child: Text(l10n.registrationReadOnlyHint, style: muted),
          ),
        // 身份卡：姓名 · 性别 · 生日与年龄 · 套餐 · 申报体重。
        InfoSection(
          title: null,
          children: <Widget>[
            InfoRow(l10n.bookingName, info.userName),
            InfoRow(
              l10n.bookingGender,
              info.gender == null
                  ? null
                  : (info.gender == 1
                        ? l10n.profileGenderMale
                        : l10n.profileGenderFemale),
            ),
            InfoRow(
              l10n.bookingBirthday,
              birthdayWithAge(info.birthDate, l10n),
            ),
            InfoRow(l10n.bookingCourse, packageLabel(info.cameraNumber, l10n)),
            InfoRow(
              l10n.registrationDeclaredWeight,
              p.weight == null ? null : "${p.weight} kg",
            ),
          ],
        ),
        InfoSection(
          title: l10n.registrationWeightConfirmation,
          children: <Widget>[
            TextField(
              controller: _weight,
              enabled: canEdit,
              onChanged: (_) => setState(() {
                _weightRequestId = newRequestId();
              }),
              onTapOutside: skyDismissKeyboardOnTapOutside,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: over ? TextStyle(color: theme.colorScheme.error) : null,
              decoration: InputDecoration(
                labelText: l10n.registrationMeasuredWeight,
              ),
            ),
            if (over) ...<Widget>[
              const SizedBox(height: SkySpacing.s4),
              Text(l10n.registrationWeightWarning, style: danger),
            ],
            const SizedBox(height: SkySpacing.s4),
            Text(l10n.registrationWeightHint, style: muted),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: !canEdit || entered == null || weightConfirmed
                    ? null
                    : () => _confirmWeight(entered),
                icon: Icon(
                  weightConfirmed ? LucideIcons.circleCheck : LucideIcons.scale,
                  size: SkyIconSize.md,
                ),
                label: Text(
                  weightConfirmed
                      ? l10n.commonDone
                      : l10n.registrationConfirmWeight,
                ),
              ),
            ),
          ],
        ),
        IdentityPhotoField(
          title: l10n.identityPhoto,
          photo: _front,
          onCapture: canEdit ? () => _capture(front: true) : null,
        ),
        IdentityPhotoField(
          title: l10n.identityBackPhoto,
          photo: _back,
          onCapture: canEdit ? () => _capture(front: false) : null,
        ),
        const SizedBox(height: SkySpacing.s8),
        Text(
          l10n.confirmationItems,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
        Text(l10n.confirmationItemsHint, style: muted),
        for (final (index, document) in CheckinDocument.values.indexed)
          _ConfirmationRow(
            index: index + 1,
            title: checkinDocumentTitle(document, l10n),
            checked: _checked.contains(document),
            onToggle: canEdit && weightConfirmed && _read.contains(document)
                ? () => setState(() {
                    _checked.contains(document)
                        ? _checked.remove(document)
                        : _checked.add(document);
                    _progressChanged();
                  })
                : null,
            onRead: () => _readDocument(document, terms),
          ),
        const SizedBox(height: SkySemanticSpacing.itemGap),
        Text(
          l10n.signature,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
        const SizedBox(height: SkySpacing.s8),
        _SignatureBox(signature: _signature, onTap: canEdit ? _sign : null),
        const SizedBox(height: SkySpacing.s4),
        InfoRow(
          l10n.signatureTime,
          signedAt == null
              ? null
              : "${BusinessTime.formatDate(signedAt, locale)} "
                    "${BusinessTime.formatTime(signedAt, locale)}",
        ),
        const SizedBox(height: SkySemanticSpacing.sectionGap),
        PaymentSummary(booking: record.booking),
        if (!ready && !p.documentsConfirmed)
          Padding(
            padding: const EdgeInsets.only(bottom: SkySemanticSpacing.itemGap),
            child: Text(l10n.paymentRequirements, style: muted),
          ),
        if (_error != null) ...<Widget>[
          AuthNotice(message: _error!),
          const SizedBox(height: SkySemanticSpacing.itemGap),
        ],
        SkyButton(
          label: !p.documentsConfirmed
              ? l10n.confirmDocuments
              : (p.paid ? l10n.refund : l10n.goToPayment),
          isLoading: _saving,
          onPressed:
              p.state != ParticipationState.arrived ||
                  _saving ||
                  !canModify ||
                  !weightConfirmed ||
                  (!p.documentsConfirmed && !ready)
              ? null
              : () => p.documentsConfirmed
                    ? context.push(
                        context.childLocation(<String>[
                          RoutePath.paymentSegment,
                        ]),
                      )
                    : _submit(record, terms),
        ),
      ],
    );
  }
}

/// 一项确认：勾选框（读完才可勾）+ 标题（点开阅读）。
class _ConfirmationRow extends StatelessWidget {
  const _ConfirmationRow({
    required this.index,
    required this.title,
    required this.checked,
    required this.onToggle,
    required this.onRead,
  });

  final int index;
  final String title;
  final bool checked;
  final VoidCallback? onToggle;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Row(
      children: <Widget>[
        IconButton(
          onPressed: onToggle,
          tooltip: "${l10n.agreementRead} $title",
          icon: Icon(
            checked ? LucideIcons.squareCheck : LucideIcons.square,
            color: theme.colorScheme.primary,
          ),
        ),
        Expanded(
          child: InkWell(
            onTap: onRead,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: SkyControlSize.minTapTarget,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text("$index. $title", style: theme.textTheme.bodyMedium),
                  Text(
                    l10n.agreementRead,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const Icon(LucideIcons.chevronRight, size: SkyIconSize.md),
      ],
    );
  }
}

/// 签名框：白底（签名固定黑字），未签时显示「点击手写签名」。
class _SignatureBox extends StatelessWidget {
  const _SignatureBox({required this.signature, required this.onTap});

  final Uint8List? signature;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final image = signature;
    return Material(
      // 纸面固定白色：签名是黑色笔迹，深色主题下也要看得清。
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(SkyRadius.md),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SkyRadius.md),
        child: SizedBox(
          height: _signatureHeight,
          width: double.infinity,
          child: image == null
              ? Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(
                        LucideIcons.signature,
                        size: SkyIconSize.md,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: SkySpacing.s8),
                      Text(
                        l10n.signHere,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(SkySpacing.s12),
                  child: Image.memory(image, fit: BoxFit.contain),
                ),
        ),
      ),
    );
  }
}

class _FileTooLarge implements Exception {}

const double _signatureHeight = 120;
const int _skeletonRows = 10;
const String _jpeg = "image/jpeg";
const String _png = "image/png";
const String _pdf = "application/pdf";
const String _frontName = "front.jpg";
const String _backName = "back.jpg";
const String _signatureName = "signature.png";
const String _pdfName = "registration.pdf";
