import '../../utils/app_failure.dart';
import 'complaint.dart';
import 'drafts.dart';

/// Registro feito neste aparelho que a API ainda não aceitou.
class PendingRecord<T> {
  const PendingRecord({required this.id, required this.draft, this.rejection});

  final String id;
  final T draft;

  /// Preenchida quando a API recusou o registro; sem ela, aguarda envio.
  final ApiFailure? rejection;
}

typedef PendingComplaint = PendingRecord<ComplaintDraft>;
typedef PendingContact = PendingRecord<ContactDraft>;

/// Conteúdo da lista de reclamações: as pendentes aparecem primeiro.
class ComplaintList {
  const ComplaintList({required this.pending, required this.sent});

  final List<PendingComplaint> pending;
  final List<ComplaintSummary> sent;

  bool get isEmpty => pending.isEmpty && sent.isEmpty;
}

/// O que o aparelho sabe de uma reclamação: ou ainda não foi enviada, ou é a
/// última resposta da API. Contatos pendentes existem nos dois casos.
class ComplaintDetails {
  const ComplaintDetails({this.pending, this.sent, this.contacts = const []});

  final PendingComplaint? pending;
  final Complaint? sent;
  final List<PendingContact> contacts;

  bool get isKnown => pending != null || sent != null;
}
