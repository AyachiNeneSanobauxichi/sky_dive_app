import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/overview/controllers/index.dart";
import "package:sky_dive/features/overview/widgets/index.dart";

/// 概要（对齐 CC `OverviewView`）：当地天气 + 未来预约概览，下拉同时刷新两者。
class OverviewScreen extends ConsumerStatefulWidget {
  const OverviewScreen({super.key});

  @override
  ConsumerState<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends ConsumerState<OverviewScreen> {
  @override
  void initState() {
    super.initState();
    // 天气 provider 常驻（keepAlive）：进页面时按新鲜期决定要不要重取。
    Future.microtask(
      () => ref.read(localWeatherControllerProvider.notifier).refresh(),
    );
  }

  Future<void> _onRefresh() async {
    ref.invalidate(bookingOverviewProvider);
    await Future.wait<void>(<Future<void>>[
      ref.read(localWeatherControllerProvider.notifier).refresh(force: true),
      ref
          .read(bookingOverviewProvider.future)
          .then<void>(
            (_) {},
            // 失败由卡片自己展示，下拉动作本身照常收起。
            onError: (Object _) {},
          ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView(
          // 内容不满一屏也要能下拉刷新。
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            SkySemanticSpacing.screenPadding,
            SkySpacing.s16,
            SkySemanticSpacing.screenPadding,
            // 底栏盖在内容上（extendBody），底部让出它的高度。
            SkySemanticSpacing.sectionGap +
                MediaQuery.paddingOf(context).bottom,
          ),
          children: const <Widget>[
            WeatherCard(),
            SizedBox(height: SkySemanticSpacing.sectionGap),
            BookingOverviewCard(),
          ],
        ),
      ),
    );
  }
}
