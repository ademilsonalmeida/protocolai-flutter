import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/complaint_repository.dart';
import '../../../data/repositories/outbox_repository.dart';
import '../../../data/repositories/print_reading_repository.dart';
import '../../../data/services/file_picker_service.dart';
import '../../../domain/models/drafts.dart';
import '../../../domain/models/local_records.dart';
import '../../../utils/app_failure.dart';
import '../../../utils/clock.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';

const maxPrintMegabytes = 5;

/// Registro de um contato, com a leitura opcional de um print para
/// preenchê-lo.
class ContactFormViewModel extends ChangeNotifier {
  ContactFormViewModel({
    required this.complaintId,
    required this._complaints,
    required this._outbox,
    required this._prints,
    required this._picker,
    this.contactId,
    this._now = systemClock,
  }) {
    if (contactId case final id?) {
      unawaited(_load(id));
    }
  }

  final String complaintId;

  /// Contato recusado a corrigir, ou nulo para um novo.
  final String? contactId;
  final ComplaintRepository _complaints;
  final OutboxRepository _outbox;
  final PrintReadingRepository _prints;
  final FilePickerService _picker;
  final Clock _now;
  PendingContact? _rejected;
  bool _hasConsent = false;
  bool _isDisposed = false;

  late final save = Command1<void, ContactDraft>(_save);

  /// Escolhe a imagem e lê. O valor é nulo quando a pessoa desiste.
  late final readPrint = Command0<PrintReading?>(_readPrint);

  bool get isNew => contactId == null;

  bool get isLoading => !isNew && _rejected == null;

  ContactDraft? get initialDraft => _rejected?.draft;

  /// Autorização para enviar a imagem, válida só enquanto esta tela existe.
  bool get hasConsent => _hasConsent;

  set hasConsent(bool hasConsent) {
    _hasConsent = hasConsent;
    notifyListeners();
  }

  DateTime now() => _now();

  Future<void> _load(String id) async {
    final details = await _complaints.watchDetails(complaintId).first;
    _rejected = details.contacts.where((item) => item.id == id).firstOrNull;
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<Result<void>> _save(ContactDraft draft) async {
    if (_rejected case final rejected?) {
      await _outbox.correctContact(rejected, draft);
    } else {
      await _outbox.addContact(complaintId, draft);
    }
    unawaited(_outbox.send());
    return const Ok(null);
  }

  Future<Result<PrintReading?>> _readPrint() async {
    if (!_hasConsent) {
      return const Failure(
        InvalidInputFailure('Autorize o envio da imagem para continuar.'),
      );
    }

    final image = await _picker.pickImage();
    if (image == null) {
      return const Ok(null);
    }

    return image.length > maxPrintMegabytes * 1024 * 1024
        ? const Failure(
            InvalidInputFailure(
              'A imagem passa de $maxPrintMegabytes MB. Escolha uma menor.',
            ),
          )
        : await _prints.read(image);
  }

  @override
  void dispose() {
    _isDisposed = true;
    save.dispose();
    readPrint.dispose();
    super.dispose();
  }
}
