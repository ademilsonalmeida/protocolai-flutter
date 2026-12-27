import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/complaint_repository.dart';
import '../../../data/repositories/deadline_repository.dart';
import '../../../data/repositories/outbox_repository.dart';
import '../../../domain/models/drafts.dart';
import '../../../domain/models/local_records.dart';
import '../../../utils/clock.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';

/// Registro, correção ou edição de uma reclamação.
///
/// Uma reclamação nova ou recusada vai para a fila deste aparelho. Uma já
/// enviada é alterada direto na API.
class ComplaintFormViewModel extends ChangeNotifier {
  ComplaintFormViewModel({
    required this._complaints,
    required this._outbox,
    required this._deadlines,
    this.complaintId,
    this._now = systemClock,
  }) {
    if (complaintId case final id?) {
      unawaited(_load(id));
    }
  }

  /// Nulo para registrar uma reclamação nova.
  final String? complaintId;

  final ComplaintRepository _complaints;
  final OutboxRepository _outbox;
  final DeadlineRepository _deadlines;
  final Clock _now;

  ComplaintDetails? _original;
  bool _isDisposed = false;

  /// Devolve o identificador da reclamação salva.
  late final save = Command1<String, ComplaintDraft>(_save);

  bool get isNew => complaintId == null;

  bool get isLoading => !isNew && _original == null;

  ComplaintDraft? get initialDraft => switch (_original) {
    ComplaintDetails(:final pending?) => pending.draft,
    ComplaintDetails(:final sent?) => ComplaintDraft.of(sent),
    _ => null,
  };

  DateTime now() => _now();

  Future<void> _load(String id) async {
    _original = await _complaints.watchDetails(id).first;
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<Result<String>> _save(ComplaintDraft draft) async {
    if (_original?.sent case final sent?) {
      final result = await _complaints.edit(sent.id, draft);
      if (result is Ok) {
        unawaited(_deadlines.refresh());
      }
      return result.map((_) => sent.id);
    }

    final id = switch (_original?.pending) {
      null => await _outbox.addComplaint(draft),
      final rejected => await _outbox.correctComplaint(rejected, draft),
    };
    unawaited(_outbox.send());
    return Ok(id);
  }

  @override
  void dispose() {
    _isDisposed = true;
    save.dispose();
    super.dispose();
  }
}
