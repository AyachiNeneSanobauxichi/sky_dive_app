// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'members_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(membersRepository)
final membersRepositoryProvider = MembersRepositoryProvider._();

final class MembersRepositoryProvider
    extends
        $FunctionalProvider<
          MembersRepository,
          MembersRepository,
          MembersRepository
        >
    with $Provider<MembersRepository> {
  MembersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'membersRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$membersRepositoryHash();

  @$internal
  @override
  $ProviderElement<MembersRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MembersRepository create(Ref ref) {
    return membersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MembersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MembersRepository>(value),
    );
  }
}

String _$membersRepositoryHash() => r'c2f34d7c286a7673366155572fcca7944fceb540';

/// 会员列表的搜索词（提交后生效），按会员类型分开保存。

@ProviderFor(MemberQuery)
final memberQueryProvider = MemberQueryFamily._();

/// 会员列表的搜索词（提交后生效），按会员类型分开保存。
final class MemberQueryProvider extends $NotifierProvider<MemberQuery, String> {
  /// 会员列表的搜索词（提交后生效），按会员类型分开保存。
  MemberQueryProvider._({
    required MemberQueryFamily super.from,
    required MemberType super.argument,
  }) : super(
         retry: null,
         name: r'memberQueryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberQueryHash();

  @override
  String toString() {
    return r'memberQueryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberQuery create() => MemberQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MemberQueryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberQueryHash() => r'bda441b436c403a968a31650b7ee986d284ea6f3';

/// 会员列表的搜索词（提交后生效），按会员类型分开保存。

final class MemberQueryFamily extends $Family
    with $ClassFamilyOverride<MemberQuery, String, String, String, MemberType> {
  MemberQueryFamily._()
    : super(
        retry: null,
        name: r'memberQueryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 会员列表的搜索词（提交后生效），按会员类型分开保存。

  MemberQueryProvider call(MemberType type) =>
      MemberQueryProvider._(argument: type, from: this);

  @override
  String toString() => r'memberQueryProvider';
}

/// 会员列表的搜索词（提交后生效），按会员类型分开保存。

abstract class _$MemberQuery extends $Notifier<String> {
  late final _$args = ref.$arg as MemberType;
  MemberType get type => _$args;

  String build(MemberType type);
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
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。

@ProviderFor(MemberList)
final memberListProvider = MemberListFamily._();

/// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。
final class MemberListProvider
    extends $AsyncNotifierProvider<MemberList, Paged<MemberSummary>> {
  /// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。
  MemberListProvider._({
    required MemberListFamily super.from,
    required MemberType super.argument,
  }) : super(
         retry: null,
         name: r'memberListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberListHash();

  @override
  String toString() {
    return r'memberListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberList create() => MemberList();

  @override
  bool operator ==(Object other) {
    return other is MemberListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberListHash() => r'32b35822d9aaf08f8ffbc1f73664a7075ff56666';

/// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。

final class MemberListFamily extends $Family
    with
        $ClassFamilyOverride<
          MemberList,
          AsyncValue<Paged<MemberSummary>>,
          Paged<MemberSummary>,
          FutureOr<Paged<MemberSummary>>,
          MemberType
        > {
  MemberListFamily._()
    : super(
        retry: null,
        name: r'memberListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。

  MemberListProvider call(MemberType type) =>
      MemberListProvider._(argument: type, from: this);

  @override
  String toString() => r'memberListProvider';
}

/// 会员列表（对齐 CC `RemoteMembersView`）：服务端分页，「加载更多」追加并按 id 去重。

abstract class _$MemberList extends $AsyncNotifier<Paged<MemberSummary>> {
  late final _$args = ref.$arg as MemberType;
  MemberType get type => _$args;

  FutureOr<Paged<MemberSummary>> build(MemberType type);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<Paged<MemberSummary>>, Paged<MemberSummary>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Paged<MemberSummary>>,
                Paged<MemberSummary>
              >,
              AsyncValue<Paged<MemberSummary>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
/// 会员详情也用它取姓名与会员号。

@ProviderFor(MemberEligibilityController)
final memberEligibilityControllerProvider =
    MemberEligibilityControllerFamily._();

/// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
/// 会员详情也用它取姓名与会员号。
final class MemberEligibilityControllerProvider
    extends
        $AsyncNotifierProvider<MemberEligibilityController, MemberEligibility> {
  /// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
  /// 会员详情也用它取姓名与会员号。
  MemberEligibilityControllerProvider._({
    required MemberEligibilityControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'memberEligibilityControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberEligibilityControllerHash();

  @override
  String toString() {
    return r'memberEligibilityControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberEligibilityController create() => MemberEligibilityController();

  @override
  bool operator ==(Object other) {
    return other is MemberEligibilityControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberEligibilityControllerHash() =>
    r'37a09215ecef4f94b08abd3d22269c12f266b8cb';

/// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
/// 会员详情也用它取姓名与会员号。

final class MemberEligibilityControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MemberEligibilityController,
          AsyncValue<MemberEligibility>,
          MemberEligibility,
          FutureOr<MemberEligibility>,
          String
        > {
  MemberEligibilityControllerFamily._()
    : super(
        retry: null,
        name: r'memberEligibilityControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
  /// 会员详情也用它取姓名与会员号。

  MemberEligibilityControllerProvider call(String memberId) =>
      MemberEligibilityControllerProvider._(argument: memberId, from: this);

  @override
  String toString() => r'memberEligibilityControllerProvider';
}

/// 会员资格与当天健康（对齐 CC `RemoteMemberEligibilityView`）。
/// 会员详情也用它取姓名与会员号。

abstract class _$MemberEligibilityController
    extends $AsyncNotifier<MemberEligibility> {
  late final _$args = ref.$arg as String;
  String get memberId => _$args;

  FutureOr<MemberEligibility> build(String memberId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<MemberEligibility>, MemberEligibility>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MemberEligibility>, MemberEligibility>,
              AsyncValue<MemberEligibility>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(MemberOverviewController)
final memberOverviewControllerProvider = MemberOverviewControllerFamily._();

final class MemberOverviewControllerProvider
    extends $AsyncNotifierProvider<MemberOverviewController, MemberOverview> {
  MemberOverviewControllerProvider._({
    required MemberOverviewControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'memberOverviewControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberOverviewControllerHash();

  @override
  String toString() {
    return r'memberOverviewControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberOverviewController create() => MemberOverviewController();

  @override
  bool operator ==(Object other) {
    return other is MemberOverviewControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberOverviewControllerHash() =>
    r'b21ec47d5f12d3b32d128a49fa69aafee22b27f9';

final class MemberOverviewControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MemberOverviewController,
          AsyncValue<MemberOverview>,
          MemberOverview,
          FutureOr<MemberOverview>,
          String
        > {
  MemberOverviewControllerFamily._()
    : super(
        retry: null,
        name: r'memberOverviewControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MemberOverviewControllerProvider call(String memberId) =>
      MemberOverviewControllerProvider._(argument: memberId, from: this);

  @override
  String toString() => r'memberOverviewControllerProvider';
}

abstract class _$MemberOverviewController
    extends $AsyncNotifier<MemberOverview> {
  late final _$args = ref.$arg as String;
  String get memberId => _$args;

  FutureOr<MemberOverview> build(String memberId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MemberOverview>, MemberOverview>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MemberOverview>, MemberOverview>,
              AsyncValue<MemberOverview>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(MemberApplicationController)
final memberApplicationControllerProvider =
    MemberApplicationControllerFamily._();

final class MemberApplicationControllerProvider
    extends
        $AsyncNotifierProvider<
          MemberApplicationController,
          MemberApplicationView
        > {
  MemberApplicationControllerProvider._({
    required MemberApplicationControllerFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'memberApplicationControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberApplicationControllerHash();

  @override
  String toString() {
    return r'memberApplicationControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  MemberApplicationController create() => MemberApplicationController();

  @override
  bool operator ==(Object other) {
    return other is MemberApplicationControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberApplicationControllerHash() =>
    r'b9ef9085382fba542cce55da7d9e5f1ddd789db1';

final class MemberApplicationControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MemberApplicationController,
          AsyncValue<MemberApplicationView>,
          MemberApplicationView,
          FutureOr<MemberApplicationView>,
          (String, String)
        > {
  MemberApplicationControllerFamily._()
    : super(
        retry: null,
        name: r'memberApplicationControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MemberApplicationControllerProvider call(
    String memberId,
    String applicationId,
  ) => MemberApplicationControllerProvider._(
    argument: (memberId, applicationId),
    from: this,
  );

  @override
  String toString() => r'memberApplicationControllerProvider';
}

abstract class _$MemberApplicationController
    extends $AsyncNotifier<MemberApplicationView> {
  late final _$args = ref.$arg as (String, String);
  String get memberId => _$args.$1;
  String get applicationId => _$args.$2;

  FutureOr<MemberApplicationView> build(String memberId, String applicationId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<MemberApplicationView>, MemberApplicationView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<MemberApplicationView>,
                MemberApplicationView
              >,
              AsyncValue<MemberApplicationView>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}

/// 申请附件字节（已核对大小与摘要）。

@ProviderFor(memberFile)
final memberFileProvider = MemberFileFamily._();

/// 申请附件字节（已核对大小与摘要）。

final class MemberFileProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List>,
          Uint8List,
          FutureOr<Uint8List>
        >
    with $FutureModifier<Uint8List>, $FutureProvider<Uint8List> {
  /// 申请附件字节（已核对大小与摘要）。
  MemberFileProvider._({
    required MemberFileFamily super.from,
    required (String, String, MemberFile) super.argument,
  }) : super(
         retry: null,
         name: r'memberFileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberFileHash();

  @override
  String toString() {
    return r'memberFileProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List> create(Ref ref) {
    final argument = this.argument as (String, String, MemberFile);
    return memberFile(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is MemberFileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberFileHash() => r'cb34f7485e2e3ebeef8765205e0ff85859c8d677';

/// 申请附件字节（已核对大小与摘要）。

final class MemberFileFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Uint8List>,
          (String, String, MemberFile)
        > {
  MemberFileFamily._()
    : super(
        retry: null,
        name: r'memberFileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 申请附件字节（已核对大小与摘要）。

  MemberFileProvider call(
    String memberId,
    String applicationId,
    MemberFile file,
  ) => MemberFileProvider._(
    argument: (memberId, applicationId, file),
    from: this,
  );

  @override
  String toString() => r'memberFileProvider';
}

@ProviderFor(MemberPaymentController)
final memberPaymentControllerProvider = MemberPaymentControllerFamily._();

final class MemberPaymentControllerProvider
    extends $AsyncNotifierProvider<MemberPaymentController, MemberPaymentView> {
  MemberPaymentControllerProvider._({
    required MemberPaymentControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'memberPaymentControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$memberPaymentControllerHash();

  @override
  String toString() {
    return r'memberPaymentControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MemberPaymentController create() => MemberPaymentController();

  @override
  bool operator ==(Object other) {
    return other is MemberPaymentControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$memberPaymentControllerHash() =>
    r'b3ee15a757b292575428f717bfef623cb8082f37';

final class MemberPaymentControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MemberPaymentController,
          AsyncValue<MemberPaymentView>,
          MemberPaymentView,
          FutureOr<MemberPaymentView>,
          String
        > {
  MemberPaymentControllerFamily._()
    : super(
        retry: null,
        name: r'memberPaymentControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MemberPaymentControllerProvider call(String memberId) =>
      MemberPaymentControllerProvider._(argument: memberId, from: this);

  @override
  String toString() => r'memberPaymentControllerProvider';
}

abstract class _$MemberPaymentController
    extends $AsyncNotifier<MemberPaymentView> {
  late final _$args = ref.$arg as String;
  String get memberId => _$args;

  FutureOr<MemberPaymentView> build(String memberId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<MemberPaymentView>, MemberPaymentView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MemberPaymentView>, MemberPaymentView>,
              AsyncValue<MemberPaymentView>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

/// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。

@ProviderFor(SchoolEvaluationsController)
final schoolEvaluationsControllerProvider =
    SchoolEvaluationsControllerFamily._();

/// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。
final class SchoolEvaluationsControllerProvider
    extends
        $AsyncNotifierProvider<
          SchoolEvaluationsController,
          List<SchoolEvaluation>
        > {
  /// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。
  SchoolEvaluationsControllerProvider._({
    required SchoolEvaluationsControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'schoolEvaluationsControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$schoolEvaluationsControllerHash();

  @override
  String toString() {
    return r'schoolEvaluationsControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SchoolEvaluationsController create() => SchoolEvaluationsController();

  @override
  bool operator ==(Object other) {
    return other is SchoolEvaluationsControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$schoolEvaluationsControllerHash() =>
    r'827e033d5fb4f93b8105c6f8cadcabfed05015ba';

/// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。

final class SchoolEvaluationsControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          SchoolEvaluationsController,
          AsyncValue<List<SchoolEvaluation>>,
          List<SchoolEvaluation>,
          FutureOr<List<SchoolEvaluation>>,
          String
        > {
  SchoolEvaluationsControllerFamily._()
    : super(
        retry: null,
        name: r'schoolEvaluationsControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。

  SchoolEvaluationsControllerProvider call(String memberId) =>
      SchoolEvaluationsControllerProvider._(argument: memberId, from: this);

  @override
  String toString() => r'schoolEvaluationsControllerProvider';
}

/// 学习评价历史（对齐 CC `RemoteSchoolEvaluationsView`）。

abstract class _$SchoolEvaluationsController
    extends $AsyncNotifier<List<SchoolEvaluation>> {
  late final _$args = ref.$arg as String;
  String get memberId => _$args;

  FutureOr<List<SchoolEvaluation>> build(String memberId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<SchoolEvaluation>>, List<SchoolEvaluation>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SchoolEvaluation>>,
                List<SchoolEvaluation>
              >,
              AsyncValue<List<SchoolEvaluation>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(schoolEvaluation)
final schoolEvaluationProvider = SchoolEvaluationFamily._();

final class SchoolEvaluationProvider
    extends
        $FunctionalProvider<
          AsyncValue<SchoolEvaluation>,
          SchoolEvaluation,
          FutureOr<SchoolEvaluation>
        >
    with $FutureModifier<SchoolEvaluation>, $FutureProvider<SchoolEvaluation> {
  SchoolEvaluationProvider._({
    required SchoolEvaluationFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'schoolEvaluationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$schoolEvaluationHash();

  @override
  String toString() {
    return r'schoolEvaluationProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<SchoolEvaluation> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SchoolEvaluation> create(Ref ref) {
    final argument = this.argument as (String, String);
    return schoolEvaluation(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is SchoolEvaluationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$schoolEvaluationHash() => r'40e0625c83a284735bce33ad3ab7cd600cbefe6c';

final class SchoolEvaluationFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<SchoolEvaluation>,
          (String, String)
        > {
  SchoolEvaluationFamily._()
    : super(
        retry: null,
        name: r'schoolEvaluationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SchoolEvaluationProvider call(String memberId, String evaluationId) =>
      SchoolEvaluationProvider._(
        argument: (memberId, evaluationId),
        from: this,
      );

  @override
  String toString() => r'schoolEvaluationProvider';
}

/// 本人可评价的已完成航班。

@ProviderFor(schoolEvaluationCandidates)
final schoolEvaluationCandidatesProvider = SchoolEvaluationCandidatesFamily._();

/// 本人可评价的已完成航班。

final class SchoolEvaluationCandidatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SchoolEvaluationCandidate>>,
          List<SchoolEvaluationCandidate>,
          FutureOr<List<SchoolEvaluationCandidate>>
        >
    with
        $FutureModifier<List<SchoolEvaluationCandidate>>,
        $FutureProvider<List<SchoolEvaluationCandidate>> {
  /// 本人可评价的已完成航班。
  SchoolEvaluationCandidatesProvider._({
    required SchoolEvaluationCandidatesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'schoolEvaluationCandidatesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$schoolEvaluationCandidatesHash();

  @override
  String toString() {
    return r'schoolEvaluationCandidatesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<SchoolEvaluationCandidate>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SchoolEvaluationCandidate>> create(Ref ref) {
    final argument = this.argument as String;
    return schoolEvaluationCandidates(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SchoolEvaluationCandidatesProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$schoolEvaluationCandidatesHash() =>
    r'56683d9c9a41ab406d6521805929bad5c360c6eb';

/// 本人可评价的已完成航班。

final class SchoolEvaluationCandidatesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<SchoolEvaluationCandidate>>,
          String
        > {
  SchoolEvaluationCandidatesFamily._()
    : super(
        retry: null,
        name: r'schoolEvaluationCandidatesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 本人可评价的已完成航班。

  SchoolEvaluationCandidatesProvider call(String memberId) =>
      SchoolEvaluationCandidatesProvider._(argument: memberId, from: this);

  @override
  String toString() => r'schoolEvaluationCandidatesProvider';
}
