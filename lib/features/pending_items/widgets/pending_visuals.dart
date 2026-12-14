import "package:sky_dive/features/pending_items/domain/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";

/// 待办页的四类入口。
enum PendingCategory { notices, applications, dependencies, inbox }

String pendingCategoryLabel(PendingCategory c, AppLocalizations l10n) =>
    switch (c) {
      PendingCategory.notices => l10n.pendingNotices,
      PendingCategory.applications => l10n.pendingApplications,
      PendingCategory.dependencies => l10n.pendingDependencies,
      PendingCategory.inbox => l10n.pendingInbox,
    };

String mailReplyStatusLabel(String status, AppLocalizations l10n) =>
    switch (status) {
      PendingRules.replySent => l10n.mailReplyAccepted,
      PendingRules.replyTest => l10n.mailReplyTestRecorded,
      PendingRules.replyFailed => l10n.mailReplyFailed,
      "UNKNOWN" || "SENDING" => l10n.mailReplyUnknown,
      _ => l10n.mailReplyPreparing,
    };

/// 客户提交咨询时的官网语言（不是员工当前界面语言）。
String mailCustomerLanguage(String? locale, AppLocalizations l10n) =>
    switch (locale) {
      "zh-cn" => l10n.languageNameZh,
      "en" => l10n.languageNameEn,
      "ja" => l10n.languageNameJa,
      _ => l10n.mailLanguageUnknown,
    };

String mailSourceLabel(ContactMail m, AppLocalizations l10n) =>
    m.fromWebsite ? l10n.mailSourceWebsite : l10n.mailSourceMail;
