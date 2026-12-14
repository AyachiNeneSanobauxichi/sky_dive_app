// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'website_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(websiteRepository)
final websiteRepositoryProvider = WebsiteRepositoryProvider._();

final class WebsiteRepositoryProvider
    extends
        $FunctionalProvider<
          WebsiteRepository,
          WebsiteRepository,
          WebsiteRepository
        >
    with $Provider<WebsiteRepository> {
  WebsiteRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'websiteRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$websiteRepositoryHash();

  @$internal
  @override
  $ProviderElement<WebsiteRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WebsiteRepository create(Ref ref) {
    return websiteRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WebsiteRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WebsiteRepository>(value),
    );
  }
}

String _$websiteRepositoryHash() => r'eec63de7a07eaf1a09606b940ddd7051a2bfd557';

@ProviderFor(HomeNotices)
final homeNoticesProvider = HomeNoticesProvider._();

final class HomeNoticesProvider
    extends $AsyncNotifierProvider<HomeNotices, List<HomeNotice>> {
  HomeNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeNoticesHash();

  @$internal
  @override
  HomeNotices create() => HomeNotices();
}

String _$homeNoticesHash() => r'ec72eca7b9a4b96ac3c0a8aa96bb377da2c3af64';

abstract class _$HomeNotices extends $AsyncNotifier<List<HomeNotice>> {
  FutureOr<List<HomeNotice>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<HomeNotice>>, List<HomeNotice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<HomeNotice>>, List<HomeNotice>>,
              AsyncValue<List<HomeNotice>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(WebsiteEvents)
final websiteEventsProvider = WebsiteEventsProvider._();

final class WebsiteEventsProvider
    extends $AsyncNotifierProvider<WebsiteEvents, List<WebsiteEvent>> {
  WebsiteEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'websiteEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$websiteEventsHash();

  @$internal
  @override
  WebsiteEvents create() => WebsiteEvents();
}

String _$websiteEventsHash() => r'd1c5264e9dd5ea61dbf1e71986231285a512517a';

abstract class _$WebsiteEvents extends $AsyncNotifier<List<WebsiteEvent>> {
  FutureOr<List<WebsiteEvent>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<WebsiteEvent>>, List<WebsiteEvent>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<WebsiteEvent>>, List<WebsiteEvent>>,
              AsyncValue<List<WebsiteEvent>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 海报图片（按 id 缓存，换海报即换 id）。

@ProviderFor(eventPoster)
final eventPosterProvider = EventPosterFamily._();

/// 海报图片（按 id 缓存，换海报即换 id）。

final class EventPosterProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// 海报图片（按 id 缓存，换海报即换 id）。
  EventPosterProvider._({
    required EventPosterFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'eventPosterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$eventPosterHash();

  @override
  String toString() {
    return r'eventPosterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List> create(Ref ref) {
    final argument = this.argument as String;
    return eventPoster(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is EventPosterProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$eventPosterHash() => r'47f7bef51f95f3b4ba75ac850b748a45273f07b3';

/// 海报图片（按 id 缓存，换海报即换 id）。

final class EventPosterFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List>, String> {
  EventPosterFamily._()
    : super(
        retry: null,
        name: r'eventPosterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 海报图片（按 id 缓存，换海报即换 id）。

  EventPosterProvider call(String id) =>
      EventPosterProvider._(argument: id, from: this);

  @override
  String toString() => r'eventPosterProvider';
}

@ProviderFor(PageMaintenances)
final pageMaintenancesProvider = PageMaintenancesProvider._();

final class PageMaintenancesProvider
    extends $AsyncNotifierProvider<PageMaintenances, List<PageMaintenance>> {
  PageMaintenancesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pageMaintenancesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pageMaintenancesHash();

  @$internal
  @override
  PageMaintenances create() => PageMaintenances();
}

String _$pageMaintenancesHash() => r'8ee36201322635910650cdcfe06e6cf2435894b8';

abstract class _$PageMaintenances
    extends $AsyncNotifier<List<PageMaintenance>> {
  FutureOr<List<PageMaintenance>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<PageMaintenance>>, List<PageMaintenance>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<PageMaintenance>>,
                List<PageMaintenance>
              >,
              AsyncValue<List<PageMaintenance>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
