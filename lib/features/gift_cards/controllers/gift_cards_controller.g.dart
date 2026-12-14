// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_cards_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(giftCardsRepository)
final giftCardsRepositoryProvider = GiftCardsRepositoryProvider._();

final class GiftCardsRepositoryProvider
    extends
        $FunctionalProvider<
          GiftCardsRepository,
          GiftCardsRepository,
          GiftCardsRepository
        >
    with $Provider<GiftCardsRepository> {
  GiftCardsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'giftCardsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$giftCardsRepositoryHash();

  @$internal
  @override
  $ProviderElement<GiftCardsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GiftCardsRepository create(Ref ref) {
    return giftCardsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GiftCardsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GiftCardsRepository>(value),
    );
  }
}

String _$giftCardsRepositoryHash() =>
    r'd3395f1e83298903f333586b1bdc675bf8e3d3d8';

/// 礼品券工作区（对齐 CC `RemoteGiftCardsView`）。原始 / 修正口径切换后自动重读。

@ProviderFor(GiftCardsController)
final giftCardsControllerProvider = GiftCardsControllerProvider._();

/// 礼品券工作区（对齐 CC `RemoteGiftCardsView`）。原始 / 修正口径切换后自动重读。
final class GiftCardsControllerProvider
    extends $AsyncNotifierProvider<GiftCardsController, GiftCardsView> {
  /// 礼品券工作区（对齐 CC `RemoteGiftCardsView`）。原始 / 修正口径切换后自动重读。
  GiftCardsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'giftCardsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$giftCardsControllerHash();

  @$internal
  @override
  GiftCardsController create() => GiftCardsController();
}

String _$giftCardsControllerHash() =>
    r'8dc176328391ceab090ad657b81e765167bb5fd2';

/// 礼品券工作区（对齐 CC `RemoteGiftCardsView`）。原始 / 修正口径切换后自动重读。

abstract class _$GiftCardsController extends $AsyncNotifier<GiftCardsView> {
  FutureOr<GiftCardsView> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<GiftCardsView>, GiftCardsView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GiftCardsView>, GiftCardsView>,
              AsyncValue<GiftCardsView>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// 单张券的核销与恢复记录。

@ProviderFor(giftCardHistory)
final giftCardHistoryProvider = GiftCardHistoryFamily._();

/// 单张券的核销与恢复记录。

final class GiftCardHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<GiftHistory>>,
          List<GiftHistory>,
          FutureOr<List<GiftHistory>>
        >
    with
        $FutureModifier<List<GiftHistory>>,
        $FutureProvider<List<GiftHistory>> {
  /// 单张券的核销与恢复记录。
  GiftCardHistoryProvider._({
    required GiftCardHistoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'giftCardHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$giftCardHistoryHash();

  @override
  String toString() {
    return r'giftCardHistoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<GiftHistory>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<GiftHistory>> create(Ref ref) {
    final argument = this.argument as String;
    return giftCardHistory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GiftCardHistoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$giftCardHistoryHash() => r'4be0085720f17e9bafae4d7835565f491941295a';

/// 单张券的核销与恢复记录。

final class GiftCardHistoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<GiftHistory>>, String> {
  GiftCardHistoryFamily._()
    : super(
        retry: null,
        name: r'giftCardHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 单张券的核销与恢复记录。

  GiftCardHistoryProvider call(String id) =>
      GiftCardHistoryProvider._(argument: id, from: this);

  @override
  String toString() => r'giftCardHistoryProvider';
}
