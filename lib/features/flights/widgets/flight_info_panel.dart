import "package:flutter/material.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/flights/domain/index.dart";
import "package:sky_dive/features/flights/widgets/roster_visuals.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";

/// 名单页顶部的航班基本信息（对齐 CC `FlightBasicInformation`），可折叠。
///
/// 起飞硬条件（载重、飞行员、配对、主伞）由服务端裁决后放在 [Roster.validation]，
/// 这里只展示，不在客户端推算。
class FlightInfoPanel extends StatelessWidget {
  const FlightInfoPanel({
    super.key,
    required this.flight,
    required this.roster,
  });

  final Flight flight;
  final Roster roster;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final validation = roster.validation;
    String time(DateTime? at) =>
        at == null ? missingValue : BusinessTime.formatTime(at, locale);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(l10n.flightBasicInfo, style: theme.textTheme.titleSmall),
        childrenPadding: const EdgeInsets.fromLTRB(
          SkySemanticSpacing.cardPadding,
          0,
          SkySemanticSpacing.cardPadding,
          SkySemanticSpacing.cardPadding,
        ),
        children: <Widget>[
          _Row(l10n.flightBase, flight.baseName),
          _Row(
            l10n.flightPeople,
            "${validation.boardingCount} / ${flight.maximumPeople}",
          ),
          _Row(l10n.flightMovementTime, time(flight.movementAt)),
          _Row(l10n.flightDepartureTime, time(flight.departureAt)),
          _Row(l10n.flightHeight, flight.flightHeight.toString()),
          _Row(l10n.flightAircraft, flight.aircraftName),
          _Row(
            l10n.flightMaximumLoad,
            "${formatMeasure(validation.loadKg)} / "
            "${formatMeasure(flight.maximumLoadKg)}",
            warn: validation.loadKg > flight.maximumLoadKg,
          ),
          _Row(
            l10n.flightRequiredPilots,
            "${validation.pilotCount} / ${flight.requiredPilots}",
            warn: validation.pilotCount < flight.requiredPilots,
          ),
          for (final issue in validation.issues)
            Padding(
              padding: const EdgeInsets.only(top: SkySpacing.s4),
              child: Text(rosterIssueLabel(issue, l10n), style: muted),
            ),
          if (roster.refundReviewRequired)
            Padding(
              padding: const EdgeInsets.only(top: SkySpacing.s4),
              child: Text(l10n.rosterRefundReview, style: muted),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.warn = false});

  final String label;
  final String value;

  /// 未满足的条件用警示色标出来，员工扫一眼就知道哪里卡住了起飞。
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: SkySpacing.s4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: warn ? theme.colorScheme.error : null,
              fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
