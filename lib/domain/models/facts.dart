import '../brasilia_time.dart';

/// Algo que aconteceu depois da reclamação, com o destino dele na API.
sealed class ComplaintFact {
  const ComplaintFact(this.path);

  final String path;

  Map<String, Object?>? get body => null;
}

final class CompanyAnswered extends ComplaintFact {
  const CompanyAnswered({required this.answeredAt, required this.summary})
    : super('answer');

  final DateTime answeredAt;
  final String summary;

  @override
  Map<String, Object?> get body => {
    'answeredAt': toApiDate(answeredAt),
    'summary': summary,
  };
}

sealed class DatedFact extends ComplaintFact {
  const DatedFact(super.path, this.occurredAt);

  final DateTime occurredAt;

  @override
  Map<String, Object?> get body => occurredAtBody(occurredAt);
}

final class ChargeSuspended extends DatedFact {
  const ChargeSuspended(DateTime at) : super('charge-suspension', at);
}

final class HistoryRequested extends DatedFact {
  const HistoryRequested(DateTime at) : super('history-request', at);
}

final class HistoryReceived extends DatedFact {
  const HistoryReceived(DateTime at) : super('history-receipt', at);
}

final class ProblemResolved extends ComplaintFact {
  const ProblemResolved() : super('resolve');
}

final class ComplaintReopened extends ComplaintFact {
  const ComplaintReopened() : super('reopen');
}

Map<String, Object?> occurredAtBody(DateTime occurredAt) => {
  'occurredAt': toApiDate(occurredAt),
};
