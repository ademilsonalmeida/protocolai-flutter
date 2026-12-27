import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/complaint_repository.dart';
import '../../../data/repositories/deadline_repository.dart';
import '../../../data/repositories/evidence_repository.dart';
import '../../../data/repositories/outbox_repository.dart';
import '../../../domain/models/complaint.dart';
import '../../../domain/models/facts.dart';
import '../../../domain/models/local_records.dart';
import '../../../utils/clock.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';

typedef RecordingRequest = ({String contactId, DateTime requestedAt});

/// Uma reclamação com tudo o que pode ser feito nela.
class ComplaintViewModel extends ChangeNotifier {
  ComplaintViewModel({
    required this.id,
    required this._complaints,
    required this._evidences,
    required this._outbox,
    required this._deadlines,
    this._now = systemClock,
  }) {
    _subscription = _complaints.watchDetails(id).listen(_onDetails);
    unawaited(refresh.execute());
  }

  final String id;
  final ComplaintRepository _complaints;
  final EvidenceRepository _evidences;
  final OutboxRepository _outbox;
  final DeadlineRepository _deadlines;
  final Clock _now;
  late final StreamSubscription<ComplaintDetails> _subscription;
  ComplaintDetails? _details;

  late final refresh = Command0<void>(_refresh);
  late final report = Command1<void, ComplaintFact>(
    (fact) => _changing(_complaints.report(id, fact)),
  );
  late final delete = Command0<void>(() => _changing(_complaints.delete(id)));
  late final requestRecording = Command1<void, RecordingRequest>(
    (request) => _changing(
      _complaints.requestRecording(id, request.contactId, request.requestedAt),
    ),
  );
  late final removeContact = Command1<void, String>(
    (contactId) => _changing(_complaints.removeContact(id, contactId)),
  );
  late final removeEvidence = Command1<void, String>(
    (evidenceId) => _evidences.remove(id, evidenceId),
  );
  late final downloadEvidence = Command1<File, Evidence>(
    (evidence) => _evidences.download(id, evidence),
  );
  late final downloadDossier = Command0<File>(
    () => _evidences.downloadDossier(id),
  );

  /// Descarta um registro recusado: a própria reclamação ou um contato.
  late final discard = Command1<void, String>((recordId) async {
    await _outbox.discard(recordId);
    return const Ok(null);
  });

  late final _commands = <Command<Object?>>[
    refresh,
    report,
    delete,
    requestRecording,
    removeContact,
    removeEvidence,
    downloadEvidence,
    downloadDossier,
    discard,
  ];

  DateTime now() => _now();

  /// Nulo enquanto a cópia local não foi lida.
  ComplaintDetails? get details => _details;

  // Depois de excluída ou descartada, a tela mantém o último conteúdo até
  // fechar.
  void _onDetails(ComplaintDetails details) {
    if (details.isKnown || _details?.isKnown != true) {
      _details = details;
      notifyListeners();
    }
  }

  Future<Result<void>> _refresh() async {
    await _outbox.send();
    return _complaints.refresh(id);
  }

  // Quase toda mudança mexe em algum prazo, então a agenda e os lembretes
  // acompanham.
  Future<Result<void>> _changing(Future<Result<void>> change) async {
    final result = await change;
    if (result is Ok) {
      unawaited(_deadlines.refresh());
    }
    return result;
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    for (final command in _commands) {
      command.dispose();
    }
    super.dispose();
  }
}
