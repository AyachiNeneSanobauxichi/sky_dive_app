import "dart:math" as math;

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:skeletonizer/skeletonizer.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/overview/controllers/index.dart";
import "package:sky_dive/features/overview/domain/index.dart";
import "package:sky_dive/features/overview/widgets/overview_section.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 天气卡：设备所在地的当前天气（Open-Meteo）。
///
/// 四态：首次加载骨架 · 失败（按原因给"去设置"或"重试"）· 有数据；
/// 刷新时保留旧数据，不闪回骨架。天气没有"空"态——要么取到了，要么失败。
class WeatherCard extends ConsumerWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final weather = ref.watch(localWeatherControllerProvider);

    final Widget body;
    if (weather.hasValue) {
      body = _WeatherBody(weather: weather.requireValue);
    } else if (weather.hasError) {
      final error = weather.error;
      body = _WeatherError(
        error: error is WeatherException
            ? error.error
            : WeatherError.loadFailed,
        isRetrying: weather.isLoading,
      );
    } else {
      body = Skeletonizer(child: _WeatherBody(weather: _placeholder));
    }

    return OverviewSection(title: l10n.overviewWeatherTitle, child: body);
  }
}

/// 骨架占位数据：只为撑出真实布局的形状。
final LocalWeather _placeholder = LocalWeather(
  temperature: 20,
  windSpeed: 3,
  windDirection: 0,
  condition: WeatherCondition.clear,
  isDay: true,
  observedAt: DateTime.fromMillisecondsSinceEpoch(0),
  locationName: BoneMock.city,
);

class _WeatherBody extends StatelessWidget {
  const _WeatherBody({required this.weather});

  final LocalWeather weather;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final oneDecimal = NumberFormat("0.0", locale);
    final temperature = l10n.unitCelsius(
      oneDecimal.format(weather.temperature),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.cardPadding,
      children: <Widget>[
        Row(
          spacing: SkySpacing.s16,
          children: <Widget>[
            Icon(
              _conditionIcon(weather),
              size: SkyIconSize.xl,
              color: theme.colorScheme.primary,
            ),
            Expanded(
              child: Text(
                _conditionLabel(weather.condition, l10n),
                style: theme.textTheme.titleLarge,
              ),
            ),
            Text(temperature, style: theme.textTheme.headlineMedium),
          ],
        ),
        OverviewMetricGrid(
          children: <Widget>[
            OverviewMetric(
              icon: LucideIcons.mapPin,
              label: l10n.weatherLocation,
              value: weather.locationName,
            ),
            OverviewMetric(
              icon: LucideIcons.wind,
              label: l10n.weatherWindSpeed,
              value: l10n.unitMetersPerSecond(
                oneDecimal.format(weather.windSpeed),
              ),
            ),
            OverviewMetric(
              icon: LucideIcons.arrowUp,
              // 箭头指向风**吹去**的方向（风向角是风的来向，+180°），
              // 比一个光秃秃的度数更容易在脑子里换算成"往哪边飘"。
              leading: Transform.rotate(
                angle:
                    (weather.windDirection + _halfTurnDegrees) *
                    math.pi /
                    _halfTurnDegrees,
                child: Icon(
                  LucideIcons.arrowUp,
                  size: SkyIconSize.md,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              label: l10n.weatherWindDirection,
              value: l10n.unitDegrees(
                NumberFormat("0", locale).format(weather.windDirection),
              ),
            ),
            OverviewMetric(
              icon: LucideIcons.thermometer,
              label: l10n.weatherTemperature,
              value: temperature,
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.weatherSource,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              l10n.weatherObservedAt(
                DateFormat.Hm(locale).format(weather.observedAt),
              ),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }

  static IconData _conditionIcon(LocalWeather weather) =>
      switch (weather.condition) {
        WeatherCondition.clear =>
          weather.isDay ? LucideIcons.sun : LucideIcons.moon,
        WeatherCondition.cloudy => LucideIcons.cloud,
        WeatherCondition.fog => LucideIcons.cloudFog,
        WeatherCondition.drizzle => LucideIcons.cloudDrizzle,
        WeatherCondition.rain => LucideIcons.cloudRain,
        WeatherCondition.snow => LucideIcons.snowflake,
        WeatherCondition.thunderstorm => LucideIcons.cloudLightning,
        WeatherCondition.unknown => LucideIcons.cloud,
      };

  static String _conditionLabel(
    WeatherCondition condition,
    AppLocalizations l10n,
  ) => switch (condition) {
    WeatherCondition.clear => l10n.weatherClear,
    WeatherCondition.cloudy => l10n.weatherCloudy,
    WeatherCondition.fog => l10n.weatherFog,
    WeatherCondition.drizzle => l10n.weatherDrizzle,
    WeatherCondition.rain => l10n.weatherRain,
    WeatherCondition.snow => l10n.weatherSnow,
    WeatherCondition.thunderstorm => l10n.weatherThunderstorm,
    WeatherCondition.unknown => l10n.weatherUnknown,
  };
}

/// 失败态：说清原因 + 给下一步。权限 / 定位服务问题去系统设置，其余重试。
class _WeatherError extends ConsumerWidget {
  const _WeatherError({required this.error, required this.isRetrying});

  final WeatherError error;
  final bool isRetrying;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(localWeatherControllerProvider.notifier);
    final needsSettings =
        error == WeatherError.locationDenied ||
        error == WeatherError.locationServiceDisabled;
    final message = switch (error) {
      WeatherError.locationDenied => l10n.weatherErrorLocationDenied,
      WeatherError.locationServiceDisabled =>
        l10n.weatherErrorLocationServiceDisabled,
      WeatherError.locationFailed => l10n.weatherErrorLocationFailed,
      WeatherError.loadFailed => l10n.weatherErrorLoadFailed,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: SkySemanticSpacing.itemGap,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: SkySpacing.s12,
          children: <Widget>[
            Icon(
              needsSettings ? LucideIcons.mapPinOff : LucideIcons.cloud,
              size: SkyIconSize.lg,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            Expanded(child: Text(message, style: theme.textTheme.bodyMedium)),
          ],
        ),
        Row(
          spacing: SkySpacing.s8,
          children: <Widget>[
            if (needsSettings)
              Expanded(
                child: SkyButton(
                  label: l10n.weatherOpenSettings,
                  size: SkyButtonSize.small,
                  onPressed: () => notifier.openSettings(error),
                ),
              ),
            Expanded(
              child: SkyButton(
                label: l10n.commonRetry,
                size: SkyButtonSize.small,
                variant: needsSettings
                    ? SkyButtonVariant.secondary
                    : SkyButtonVariant.primary,
                isLoading: isRetrying,
                onPressed: () => notifier.refresh(force: true),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

const double _halfTurnDegrees = 180;
