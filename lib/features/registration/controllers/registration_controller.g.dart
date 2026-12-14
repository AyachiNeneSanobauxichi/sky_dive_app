// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(registrationRepository)
final registrationRepositoryProvider = RegistrationRepositoryProvider._();

final class RegistrationRepositoryProvider
    extends
        $FunctionalProvider<
          RegistrationRepository,
          RegistrationRepository,
          RegistrationRepository
        >
    with $Provider<RegistrationRepository> {
  RegistrationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registrationRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registrationRepositoryHash();

  @$internal
  @override
  $ProviderElement<RegistrationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RegistrationRepository create(Ref ref) {
    return registrationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegistrationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegistrationRepository>(value),
    );
  }
}

String _$registrationRepositoryHash() =>
    r'e97b7959ce9f6151935a18d6ba558b0c89f0190a';

/// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
/// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
///
/// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。

@ProviderFor(RegistrationController)
final registrationControllerProvider = RegistrationControllerFamily._();

/// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
/// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
///
/// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。
final class RegistrationControllerProvider
    extends $AsyncNotifierProvider<RegistrationController, RegistrationRecord> {
  /// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
  /// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
  ///
  /// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。
  RegistrationControllerProvider._({
    required RegistrationControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'registrationControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$registrationControllerHash();

  @override
  String toString() {
    return r'registrationControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RegistrationController create() => RegistrationController();

  @override
  bool operator ==(Object other) {
    return other is RegistrationControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$registrationControllerHash() =>
    r'60e0051bdbeac6acc2f28b49bca4072652324c64';

/// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
/// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
///
/// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。

final class RegistrationControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          RegistrationController,
          AsyncValue<RegistrationRecord>,
          RegistrationRecord,
          FutureOr<RegistrationRecord>,
          String
        > {
  RegistrationControllerFamily._()
    : super(
        retry: null,
        name: r'registrationControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
  /// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
  ///
  /// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。

  RegistrationControllerProvider call(String participationId) =>
      RegistrationControllerProvider._(argument: participationId, from: this);

  @override
  String toString() => r'registrationControllerProvider';
}

/// 现场登记详情与各步写入（对齐 CC `VisitorRegistrationDetail` /
/// `RemoteVisitorConsentEditor` / `ServiceVisitorStatusView`）。
///
/// 每次写入后用服务端返回的现场记录替换本地，再回读预约（体重 / 资料可能被改）。

abstract class _$RegistrationController
    extends $AsyncNotifier<RegistrationRecord> {
  late final _$args = ref.$arg as String;
  String get participationId => _$args;

  FutureOr<RegistrationRecord> build(String participationId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<RegistrationRecord>, RegistrationRecord>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<RegistrationRecord>, RegistrationRecord>,
              AsyncValue<RegistrationRecord>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 当前语言发布的登记条款。

@ProviderFor(checkinTerms)
final checkinTermsProvider = CheckinTermsFamily._();

/// 当前语言发布的登记条款。

final class CheckinTermsProvider
    extends
        $FunctionalProvider<
          AsyncValue<CheckinTerms>,
          CheckinTerms,
          FutureOr<CheckinTerms>
        >
    with $FutureModifier<CheckinTerms>, $FutureProvider<CheckinTerms> {
  /// 当前语言发布的登记条款。
  CheckinTermsProvider._({
    required CheckinTermsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'checkinTermsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$checkinTermsHash();

  @override
  String toString() {
    return r'checkinTermsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CheckinTerms> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CheckinTerms> create(Ref ref) {
    final argument = this.argument as String;
    return checkinTerms(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckinTermsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$checkinTermsHash() => r'41752ae5051a71e332f8fe668babcda1bb008689';

/// 当前语言发布的登记条款。

final class CheckinTermsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CheckinTerms>, String> {
  CheckinTermsFamily._()
    : super(
        retry: null,
        name: r'checkinTermsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 当前语言发布的登记条款。

  CheckinTermsProvider call(String locale) =>
      CheckinTermsProvider._(argument: locale, from: this);

  @override
  String toString() => r'checkinTermsProvider';
}

/// 预约的礼品券结算（没有礼品券为 null）。

@ProviderFor(giftSettlement)
final giftSettlementProvider = GiftSettlementFamily._();

/// 预约的礼品券结算（没有礼品券为 null）。

final class GiftSettlementProvider
    extends
        $FunctionalProvider<
          AsyncValue<GiftSettlement?>,
          GiftSettlement?,
          FutureOr<GiftSettlement?>
        >
    with $FutureModifier<GiftSettlement?>, $FutureProvider<GiftSettlement?> {
  /// 预约的礼品券结算（没有礼品券为 null）。
  GiftSettlementProvider._({
    required GiftSettlementFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'giftSettlementProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$giftSettlementHash();

  @override
  String toString() {
    return r'giftSettlementProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<GiftSettlement?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GiftSettlement?> create(Ref ref) {
    final argument = this.argument as String;
    return giftSettlement(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GiftSettlementProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$giftSettlementHash() => r'2f17dcae91e07f7e0acb6aa18d6a90042ee4df8b';

/// 预约的礼品券结算（没有礼品券为 null）。

final class GiftSettlementFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<GiftSettlement?>, String> {
  GiftSettlementFamily._()
    : super(
        retry: null,
        name: r'giftSettlementProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 预约的礼品券结算（没有礼品券为 null）。

  GiftSettlementProvider call(String bookingId) =>
      GiftSettlementProvider._(argument: bookingId, from: this);

  @override
  String toString() => r'giftSettlementProvider';
}
