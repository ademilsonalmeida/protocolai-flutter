import '../data/repositories/complaint_repository.dart';
import '../data/repositories/deadline_repository.dart';
import '../data/repositories/outbox_repository.dart';
import '../utils/app_failure.dart';
import '../utils/result.dart';

/// Envia o que está na fila e depois traz a lista e a agenda atuais.
///
/// Chamadas simultâneas compartilham a mesma sincronização.
class SyncRecords {
  SyncRecords({
    required this._outbox,
    required this._complaints,
    required this._deadlines,
  });

  final OutboxRepository _outbox;
  final ComplaintRepository _complaints;
  final DeadlineRepository _deadlines;
  Future<Result<void>>? _running;

  Future<Result<void>> call() =>
      _running ??= _run().whenComplete(() => _running = null);

  Future<Result<void>> _run() async {
    final steps = [_outbox.send, _complaints.refreshList, _deadlines.refresh];
    AppFailure? firstFailure;
    for (final step in steps) {
      if (await step() case Failure(:final reason)) {
        firstFailure ??= reason;
        // Sem conexão ou sem sessão, os próximos passos falhariam igual.
        if (reason is! ApiFailure) {
          break;
        }
      }
    }
    return firstFailure == null ? const Ok(null) : Failure(firstFailure);
  }
}
