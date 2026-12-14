import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/option_settings/controllers/index.dart";
import "package:sky_dive/features/option_settings/domain/index.dart";
import "package:sky_dive/features/option_settings/screens/documents/documents_screen.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 某语言的现场文书编辑与发布（对齐 CC `RemoteDocumentPublicationEditor`）。
///
/// 发布前二次确认：发布后网页和手机立刻读取新版本（已签署的原文不受影响）。
class DocumentEditorScreen extends ConsumerStatefulWidget {
  const DocumentEditorScreen({super.key, required this.locale});

  final DocumentLocale locale;

  @override
  ConsumerState<DocumentEditorScreen> createState() =>
      _DocumentEditorScreenState();
}

class _DocumentEditorScreenState extends ConsumerState<DocumentEditorScreen> {
  DocumentPublication? _original;
  DocumentPublication? _draft;
  bool _saving = false;

  /// 正文与版本都没变的网络重试复用 requestId；改了正文就换新请求身份。
  String _requestId = newRequestId();
  DocumentPublication? _requestFor;

  bool get _dirty => _draft != null && _draft != _original;

  Future<void> _publish() async {
    final l10n = AppLocalizations.of(context);
    final draft = _draft!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.documentPublish),
        content: Text(l10n.documentHint),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.documentPublish),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    if (_requestFor != draft) {
      _requestFor = draft;
      _requestId = newRequestId();
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(documentPublicationsProvider(widget.locale).notifier)
          .publish(draft, requestId: _requestId);
      if (!mounted) return;
      HapticFeedback.lightImpact();
      SkyToast.success(context, l10n.documentPublished);
      final saved = ref.read(documentPublicationsProvider(widget.locale)).value;
      setState(() {
        _original = saved;
        _draft = saved;
      });
    } on Object catch (error) {
      if (mounted) {
        HapticFeedback.mediumImpact();
        SkyToast.error(context, localizedFailureMessage(error, l10n));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(documentPublicationsProvider(widget.locale));
    if (_draft == null && state.value != null) {
      _original = state.value;
      _draft = state.value;
    }
    final draft = _draft;
    final enabled = !_saving && draft != null;

    Widget field(
      String label,
      String value,
      DocumentPublication Function(String) update,
    ) => TextFormField(
      initialValue: value,
      enabled: enabled,
      minLines: _minLines,
      maxLines: _maxLines,
      maxLength: DocumentRules.maxLength,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      buildCounter:
          (_, {required currentLength, required isFocused, maxLength}) => null,
      decoration: InputDecoration(labelText: label, alignLabelWithHint: true),
      onChanged: (v) => setState(() => _draft = update(v)),
    );

    return PopScope(
      canPop: !_saving && !_dirty,
      onPopInvokedWithResult: _saving
          ? null
          : (didPop, _) async {
              if (didPop) return;
              if (await showSkyDiscardDialog(context) && context.mounted) {
                _draft = _original;
                Navigator.of(context).pop();
              }
            },
      child: Scaffold(
        appBar: AppBar(
          title: Text(documentLocaleLabel(l10n, widget.locale)),
          actions: <Widget>[
            TextButton(
              onPressed: enabled && draft.valid ? _publish : null,
              child: Text(l10n.documentPublish),
            ),
          ],
        ),
        body: draft == null && state.hasError
            ? Padding(
                padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
                child: SkyRetryCard(
                  message: localizedFailureMessage(state.error!, l10n),
                  retryLabel: l10n.commonRetry,
                  isRetrying: state.isLoading,
                  onRetry: () => ref.invalidate(
                    documentPublicationsProvider(widget.locale),
                  ),
                ),
              )
            : Skeletonizer(
                enabled: draft == null,
                child: ListView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.all(
                    SkySemanticSpacing.screenPadding,
                  ),
                  children: <Widget>[
                    Text(
                      l10n.documentHint,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: SkySpacing.s8),
                    Text(
                      l10n.documentVersion(
                        _versionPrefix(draft?.version ?? BoneMock.words(1)),
                      ),
                      style: theme.textTheme.labelSmall,
                    ),
                    if (draft != null && !draft.valid) ...<Widget>[
                      const SizedBox(height: SkySpacing.s8),
                      Text(
                        l10n.documentRequired,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: SkySemanticSpacing.itemGap),
                    if (draft == null)
                      Text(BoneMock.paragraph)
                    else ...<Widget>[
                      field(
                        l10n.documentPrivacy,
                        draft.privacy,
                        (v) => _draft!.copyWith(privacy: v),
                      ),
                      const SizedBox(height: SkySemanticSpacing.itemGap),
                      field(
                        l10n.documentTerms,
                        draft.terms,
                        (v) => _draft!.copyWith(terms: v),
                      ),
                      const SizedBox(height: SkySemanticSpacing.itemGap),
                      field(
                        l10n.documentPledge,
                        draft.pledge,
                        (v) => _draft!.copyWith(pledge: v),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}

String _versionPrefix(String version) =>
    version.length > DocumentRules.versionPrefix
    ? version.substring(0, DocumentRules.versionPrefix)
    : version;

const int _minLines = 6;
const int _maxLines = 14;
