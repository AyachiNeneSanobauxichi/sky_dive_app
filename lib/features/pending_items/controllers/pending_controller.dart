import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/features/pending_items/data/index.dart";
import "package:sky_dive/features/pending_items/domain/index.dart";

part "pending_controller.g.dart";

@riverpod
PendingRepository pendingRepository(Ref ref) =>
    PendingRepository(ref.watch(dioClientProvider));

/// 工作区（通知、申请、个人事项、依赖、置顶）。每次改动后整体重读。
@riverpod
class WorkspaceController extends _$WorkspaceController {
  @override
  Future<Workspace> build() => _repo.workspace();

  PendingRepository get _repo => ref.read(pendingRepositoryProvider);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> _then(Future<void> Function() action) async {
    await action();
    await refresh();
  }

  Future<void> dismiss(String kind, String id) =>
      _then(() => _repo.dismiss(kind, id));

  Future<void> markNotice(String id, {required bool read}) =>
      _then(() => _repo.markNotice(id, read: read));

  Future<void> togglePin(String id) {
    final pinned = state.value?.pins.contains(id) ?? false;
    return _then(() => _repo.pin(id, pinned: !pinned));
  }

  Future<void> complete(String id, {required bool done}) =>
      _then(() => _repo.complete(id, done: done));

  Future<void> save(PendingDraft draft) => _then(() => _repo.save(draft));

  Future<void> publishNotice(String id, String title, String content) =>
      _then(() => _repo.publishNotice(id, title, content));
}

/// 依赖可选的接收人。
@riverpod
Future<List<WorkspacePerson>> workspaceRecipients(Ref ref) =>
    ref.watch(pendingRepositoryProvider).recipients();

/// 联系邮箱（读服务端已收的邮件；同步由 [ContactInboxController.synchronize] 触发）。
@riverpod
class ContactInboxController extends _$ContactInboxController {
  @override
  Future<List<ContactMail>> build() => _repo.inbox();

  PendingRepository get _repo => ref.read(pendingRepositoryProvider);

  Future<void> reload() async {
    ref.invalidateSelf();
    await future;
  }

  /// 申请服务端收件并轮询任务直到结束；完成后重读列表。
  /// [requestId] 由页面持有，成功后才换新，失败重试复用。
  /// 失败时仍重读，再抛出错误（任务受理 ≠ 收件完成）。
  Future<void> synchronize(String requestId) async {
    Object? failure;
    try {
      var job = await _repo.requestSync(requestId);
      while (job.status == PendingRules.jobPending ||
          job.status == PendingRules.jobRunning) {
        await Future<void>.delayed(_pollInterval);
        if (!ref.mounted) return;
        job = await _repo.syncJob(job.id);
      }
      if (job.status != PendingRules.jobCompleted) {
        failure = SyncFailure(job.errorMessage);
      }
    } on Object catch (e) {
      failure = e;
    }
    if (!ref.mounted) return;
    await reload();
    if (failure != null) throw failure;
  }

  Future<void> _then(Future<void> Function() action) async {
    await action();
    await reload();
  }

  Future<void> markRead(ContactMail m, {required bool read}) =>
      _then(() => _repo.markMail(m.id, read: read));

  Future<void> setHandled(ContactMail m, {required bool handled}) =>
      _then(() => _repo.setHandled(m, handled: handled));

  Future<void> dismiss(ContactMail m) =>
      _then(() => _repo.dismiss(PendingRules.kindMail, m.id));
}

/// 同步任务失败（服务端给出的原因可能为空）。
class SyncFailure implements Exception {
  const SyncFailure(this.message);

  final String? message;
}

@riverpod
Future<List<MailReply>> mailReplies(Ref ref, String mailId) =>
    ref.watch(pendingRepositoryProvider).replies(mailId);

const Duration _pollInterval = Duration(seconds: 2);

/// 单封邮件（详情页用；改动后失效重读，拿最新的已处理状态与版本）。
@riverpod
Future<ContactMail> contactMail(Ref ref, String id) =>
    ref.watch(pendingRepositoryProvider).mail(id);
