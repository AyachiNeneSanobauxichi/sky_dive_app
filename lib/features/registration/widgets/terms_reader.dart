import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 条款阅读（对齐 CC `ServiceRegistrationTermsReader`）：滚到正文末尾才能点「已阅读·同意」。
/// 同意返回 true；关闭返回 false。
Future<bool> showTermsReader(
  BuildContext context, {
  required String title,
  required String content,
}) async {
  final agreed = await showDialog<bool>(
    context: context,
    useSafeArea: false,
    builder: (_) => Dialog.fullscreen(
      child: _TermsReader(title: title, content: content),
    ),
  );
  return agreed ?? false;
}

class _TermsReader extends StatefulWidget {
  const _TermsReader({required this.title, required this.content});

  final String title;
  final String content;

  @override
  State<_TermsReader> createState() => _TermsReaderState();
}

class _TermsReaderState extends State<_TermsReader> {
  final _scroll = ScrollController();
  bool _reachedEnd = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_check);
    // 正文不足一屏时没有滚动事件：首帧后检查一次。
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _check() {
    if (_reachedEnd || widget.content.isEmpty || !_scroll.hasClients) return;
    final position = _scroll.position;
    if (position.pixels >= position.maxScrollExtent - _endTolerance) {
      setState(() => _reachedEnd = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: CloseButton(onPressed: () => Navigator.of(context).pop(false)),
      ),
      body: SelectionArea(
        child: ListView(
          controller: _scroll,
          padding: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
          children: <Widget>[
            Text(
              widget.content.isEmpty ? l10n.contentPending : widget.content,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(SkySemanticSpacing.screenPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (!_reachedEnd) ...<Widget>[
              Text(
                l10n.registrationReadToEnd,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: SkySpacing.s8),
            ],
            SkyButton(
              label: l10n.registrationFinishedReading,
              onPressed: _reachedEnd
                  ? () => Navigator.of(context).pop(true)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

const double _endTolerance = 1;
