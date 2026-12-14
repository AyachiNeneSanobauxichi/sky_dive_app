// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'no_fly_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noFlyRepository)
final noFlyRepositoryProvider = NoFlyRepositoryProvider._();

final class NoFlyRepositoryProvider
    extends
        $FunctionalProvider<NoFlyRepository, NoFlyRepository, NoFlyRepository>
    with $Provider<NoFlyRepository> {
  NoFlyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noFlyRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noFlyRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoFlyRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoFlyRepository create(Ref ref) {
    return noFlyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoFlyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoFlyRepository>(value),
    );
  }
}

String _$noFlyRepositoryHash() => r'42fb4f9d8d2b3422606d9488085acfb127f2624a';

/// 搜索词（提交后生效）。空 = 显示已禁飞列表。

@ProviderFor(NoFlyQuery)
final noFlyQueryProvider = NoFlyQueryProvider._();

/// 搜索词（提交后生效）。空 = 显示已禁飞列表。
final class NoFlyQueryProvider extends $NotifierProvider<NoFlyQuery, String> {
  /// 搜索词（提交后生效）。空 = 显示已禁飞列表。
  NoFlyQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noFlyQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noFlyQueryHash();

  @$internal
  @override
  NoFlyQuery create() => NoFlyQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$noFlyQueryHash() => r'95f15f0ce2a80f32fa31eb29c53f4d97805070bc';

/// 搜索词（提交后生效）。空 = 显示已禁飞列表。

abstract class _$NoFlyQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 禁飞页的人员列表（对齐 CC `RemoteMemberNoFlyListView`）：
/// 没有搜索词时是生效中的禁飞名单，有搜索词时是匹配的会员；「加载更多」按 id 去重。

@ProviderFor(NoFlyPeople)
final noFlyPeopleProvider = NoFlyPeopleProvider._();

/// 禁飞页的人员列表（对齐 CC `RemoteMemberNoFlyListView`）：
/// 没有搜索词时是生效中的禁飞名单，有搜索词时是匹配的会员；「加载更多」按 id 去重。
final class NoFlyPeopleProvider
    extends $AsyncNotifierProvider<NoFlyPeople, Paged<NoFlyPerson>> {
  /// 禁飞页的人员列表（对齐 CC `RemoteMemberNoFlyListView`）：
  /// 没有搜索词时是生效中的禁飞名单，有搜索词时是匹配的会员；「加载更多」按 id 去重。
  NoFlyPeopleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noFlyPeopleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noFlyPeopleHash();

  @$internal
  @override
  NoFlyPeople create() => NoFlyPeople();
}

String _$noFlyPeopleHash() => r'53a5ba37a8c71e5d9378fbe7a0f68807421bb02d';

/// 禁飞页的人员列表（对齐 CC `RemoteMemberNoFlyListView`）：
/// 没有搜索词时是生效中的禁飞名单，有搜索词时是匹配的会员；「加载更多」按 id 去重。

abstract class _$NoFlyPeople extends $AsyncNotifier<Paged<NoFlyPerson>> {
  FutureOr<Paged<NoFlyPerson>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Paged<NoFlyPerson>>, Paged<NoFlyPerson>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<NoFlyPerson>>, Paged<NoFlyPerson>>,
              AsyncValue<Paged<NoFlyPerson>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 某会员的禁飞状态与设置 / 取消。

@ProviderFor(NoFlyStatusController)
final noFlyStatusControllerProvider = NoFlyStatusControllerFamily._();

/// 某会员的禁飞状态与设置 / 取消。
final class NoFlyStatusControllerProvider
    extends $AsyncNotifierProvider<NoFlyStatusController, NoFlyStatus> {
  /// 某会员的禁飞状态与设置 / 取消。
  NoFlyStatusControllerProvider._({
    required NoFlyStatusControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'noFlyStatusControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$noFlyStatusControllerHash();

  @override
  String toString() {
    return r'noFlyStatusControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  NoFlyStatusController create() => NoFlyStatusController();

  @override
  bool operator ==(Object other) {
    return other is NoFlyStatusControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$noFlyStatusControllerHash() =>
    r'e2d4317bca60aed3ad0aafb39bb993bdf1317245';

/// 某会员的禁飞状态与设置 / 取消。

final class NoFlyStatusControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          NoFlyStatusController,
          AsyncValue<NoFlyStatus>,
          NoFlyStatus,
          FutureOr<NoFlyStatus>,
          String
        > {
  NoFlyStatusControllerFamily._()
    : super(
        retry: null,
        name: r'noFlyStatusControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 某会员的禁飞状态与设置 / 取消。

  NoFlyStatusControllerProvider call(String memberId) =>
      NoFlyStatusControllerProvider._(argument: memberId, from: this);

  @override
  String toString() => r'noFlyStatusControllerProvider';
}

/// 某会员的禁飞状态与设置 / 取消。

abstract class _$NoFlyStatusController extends $AsyncNotifier<NoFlyStatus> {
  late final _$args = ref.$arg as String;
  String get memberId => _$args;

  FutureOr<NoFlyStatus> build(String memberId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoFlyStatus>, NoFlyStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoFlyStatus>, NoFlyStatus>,
              AsyncValue<NoFlyStatus>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
