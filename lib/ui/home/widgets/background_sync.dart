import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../data/repositories/deadline_repository.dart';
import '../../../data/repositories/outbox_repository.dart';
import '../../../domain/sync_records.dart';

const _retryInterval = Duration(minutes: 1);

/// Mantém o aparelho e a API iguais enquanto há sessão e o aplicativo está
/// aberto: sincroniza ao abrir e ao voltar ao primeiro plano, e insiste a cada
/// minuto enquanto houver registro na fila.
class BackgroundSync extends StatefulWidget {
  const BackgroundSync({
    super.key,
    required this.outbox,
    required this.deadlines,
    required this.sync,
    required this.child,
  });

  final OutboxRepository outbox;
  final DeadlineRepository deadlines;
  final SyncRecords sync;
  final Widget child;

  @override
  State<BackgroundSync> createState() => _BackgroundSyncState();
}

class _BackgroundSyncState extends State<BackgroundSync> {
  late final AppLifecycleListener _lifecycle;
  late final StreamSubscription<int> _subscription;
  Timer? _retry;
  int _unsentCount = 0;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: widget.sync.call);
    _subscription = widget.outbox.watchSize().listen(_onSizeChanged);
    unawaited(widget.sync());
  }

  void _onSizeChanged(int size) {
    // Um registro que chegou à API pode ter criado prazos.
    if (size < _unsentCount) {
      unawaited(widget.deadlines.refresh());
    }
    _unsentCount = size;
    if (size == 0) {
      _retry?.cancel();
      _retry = null;
    } else {
      _retry ??= Timer.periodic(_retryInterval, (_) => widget.outbox.send());
    }
  }

  @override
  void dispose() {
    _retry?.cancel();
    unawaited(_subscription.cancel());
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
