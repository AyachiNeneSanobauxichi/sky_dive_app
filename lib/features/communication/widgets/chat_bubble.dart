import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/communication/domain/index.dart";
import "package:sky_dive/features/communication/widgets/chat_file_tile.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 消息气泡（对齐 CC `ChatMessageBubble`）：自己的靠右、主色浅底；
/// 已撤回只显示提示不显示附件；可撤回时长按弹出撤回。
class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.own,
    required this.sender,
    this.onRecall,
  });

  final ChatMessage message;
  final bool own;
  final String sender;
  final VoidCallback? onRecall;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final m = message;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final width = MediaQuery.sizeOf(context).width * _maxWidthFactor;

    return Align(
      alignment: own ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width),
        child: Material(
          color: own
              ? theme.colorScheme.primaryContainer
              : theme.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(SkyRadius.card),
          child: InkWell(
            borderRadius: BorderRadius.circular(SkyRadius.card),
            onLongPress: onRecall,
            child: Padding(
              padding: const EdgeInsets.all(SkySpacing.s12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SkySpacing.s8,
                children: <Widget>[
                  Text(sender, style: muted),
                  if (m.recalled)
                    Text(
                      l10n.chatRecalled,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    )
                  else if (m.content.isNotEmpty)
                    SelectableText(m.content, style: theme.textTheme.bodyLarge),
                  if (!m.recalled)
                    for (final f in m.files) ChatFileTile(file: f),
                  if (m.createdAt != null)
                    Text(
                      BusinessTime.formatTime(m.createdAt!, locale),
                      style: muted,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const double _maxWidthFactor = 0.8;
