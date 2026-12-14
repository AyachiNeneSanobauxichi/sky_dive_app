import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:mobile_scanner/mobile_scanner.dart";
import "package:sky_dive/app/router/route_location.dart";
import "package:sky_dive/app/router/route_name.dart";
import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/index.dart";
import "package:sky_dive/features/registration/controllers/index.dart";
import "package:sky_dive/features/registration/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 登记扫码（对齐 CC `RegistrationView`）。
///
/// - 游客预约码 → 登记（`registration.add`）→ 进入现场登记详情；预约不存在时按会员码再试；
/// - 会员码 → 扫码动作：已取消排队提示；入场 / 需核对进入会员资格页
///   （需核对时健康确认良好后自动放行入池）。
/// - 右上角「会员查询」进入独立跳伞员 / 学员列表。
/// 同一内容的重试复用请求号；识别一次后暂停相机，返回本页再继续。
class RegistrationScannerScreen extends ConsumerStatefulWidget {
  const RegistrationScannerScreen({super.key});

  @override
  ConsumerState<RegistrationScannerScreen> createState() =>
      _RegistrationScannerScreenState();
}

class _RegistrationScannerScreenState
    extends ConsumerState<RegistrationScannerScreen> {
  final _scanner = MobileScannerController(
    formats: const <BarcodeFormat>[BarcodeFormat.qrCode],
  );
  bool _handling = false;
  String _lastCode = "";
  String _requestId = newRequestId();

  @override
  void dispose() {
    _scanner.dispose();
    super.dispose();
  }

  Future<void> _resume() async {
    if (!mounted) return;
    setState(() => _handling = false);
    await _scanner.start();
  }

  void _onDetect(BarcodeCapture capture) {
    final raw = capture.barcodes.firstOrNull?.rawValue;
    if (_handling || raw == null) return;
    _handling = true;
    HapticFeedback.mediumImpact();
    _scanner.stop();
    _identify(raw);
  }

  Future<void> _identify(String raw) async {
    final l10n = AppLocalizations.of(context);
    final code = ScanCode.parse(raw);
    if (code == null) {
      await _alert(l10n.scanNotFound);
      return _resume();
    }
    // 同一内容（相机重复回调 / 网络失败后重扫）复用请求号。
    if (_lastCode != raw) {
      _lastCode = raw;
      _requestId = newRequestId();
    }
    setState(() {});
    try {
      switch (code) {
        case MemberCode(:final code):
          await _scanMember(code);
        case VisitorCode(:final code):
          await _scanVisitor(code);
      }
    } on Object catch (error) {
      if (mounted) {
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
      await _resume();
    }
  }

  Future<void> _scanVisitor(String bookingId) async {
    final l10n = AppLocalizations.of(context);
    final canAdd =
        ref
            .read(authControllerProvider)
            .value
            ?.sessionOrNull
            ?.allows("registration", "add") ??
        false;
    if (!canAdd) {
      SkyToast.error(context, l10n.moduleAccessDeniedTitle);
      return _resume();
    }
    final repo = ref.read(registrationRepositoryProvider);
    try {
      final participation = await repo.scan(
        requestId: _requestId,
        bookingId: bookingId,
      );
      _lastCode = "";
      if (!mounted) return;
      await context.push(
        context.childLocation(<String>[
          RoutePath.participationsSegment,
          participation.participationId,
        ]),
      );
      await _resume();
    } on BusinessFailure catch (failure) {
      // 不是游客预约：按会员码再试一次（CC 同款）。
      if (failure.status != _notFound) rethrow;
      await _scanMember(bookingId);
    }
  }

  Future<void> _scanMember(String code) async {
    final l10n = AppLocalizations.of(context);
    final result = await ref
        .read(registrationRepositoryProvider)
        .memberScan(requestId: _requestId, code: code);
    _lastCode = "";
    if (!mounted) return;
    final memberId = result.memberId;
    if (result.action == MemberScanAction.withdrawn) {
      await _alert(l10n.memberQueueWithdrawn);
    } else if (memberId != null) {
      final location = context.childLocation(<String>[
        RoutePath.memberSegment,
        memberId,
        RoutePath.eligibilitySegment,
      ]);
      final admit = result.action == MemberScanAction.checkRequired;
      await context.push(
        admit ? "$location?${RouteQuery.admit}=true" : location,
      );
    } else {
      SkyToast.error(context, l10n.scanNotFound);
    }
    await _resume();
  }

  Future<void> _alert(String message) => showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      content: Text(message),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(AppLocalizations.of(dialogContext).commonClose),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moduleRegistration),
        actions: <Widget>[
          // 会员申请审核 / 前台缴费 / 资格在会员页处理，游客现场流程保持在扫码页。
          PopupMenuButton<String>(
            tooltip: l10n.memberQuery,
            icon: const Icon(LucideIcons.users),
            itemBuilder: (_) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: _funjump,
                child: Text(l10n.memberIndependent),
              ),
              PopupMenuItem<String>(
                value: _school,
                child: Text(l10n.memberStudent),
              ),
            ],
            onSelected: (type) async {
              await _scanner.stop();
              if (!context.mounted) return;
              await context.push(
                context.childLocation(<String>[RoutePath.membersSegment, type]),
              );
              if (!_handling) await _scanner.start();
            },
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          MobileScanner(
            controller: _scanner,
            onDetect: _onDetect,
            errorBuilder: (context, _) => ColoredBox(
              color: theme.colorScheme.surface,
              child: SkyEmptyState(
                icon: LucideIcons.scanLine,
                title: l10n.scanTitle,
                description: l10n.scanUnavailable,
                actionLabel: l10n.commonRetry,
                onAction: _resume,
              ),
            ),
          ),
          IgnorePointer(
            child: Center(
              child: Container(
                width: _frameSize,
                height: _frameSize,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(SkyRadius.lg),
                  border: Border.all(
                    color: theme.colorScheme.primary,
                    width: SkyBorderWidth.thick,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: SkySemanticSpacing.screenPadding,
            right: SkySemanticSpacing.screenPadding,
            bottom:
                SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
            child: Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.inverseSurface,
                  borderRadius: BorderRadius.circular(SkyRadius.pill),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: SkySpacing.s16,
                    vertical: SkySpacing.s8,
                  ),
                  child: Text(
                    l10n.scanHint,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onInverseSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (_handling)
            const Align(
              alignment: Alignment.topCenter,
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }
}

const double _frameSize = 240;
const int _notFound = 404;

/// 会员类型路径参数（与会员模块 `MemberType.code` 一致）。
const String _funjump = "funjump";
const String _school = "school";
