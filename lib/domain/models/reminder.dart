import 'package:freezed_annotation/freezed_annotation.dart';

import '../brasilia_time.dart';
import 'complaint.dart';

part 'reminder.freezed.dart';

/// Aviso agendado no aparelho.
@freezed
abstract class Reminder with _$Reminder {
  const factory Reminder({
    required String complaintId,
    required String title,
    required String body,
    required DateTime at,
  }) = _Reminder;
}

// O iOS guarda no máximo 64 notificações pendentes por aplicativo.
const _maxReminders = 60;
const _hour = 9;

/// Avisos às 9h de Brasília, na véspera e no dia seguinte ao vencimento, dos
/// mais próximos para os mais distantes.
List<Reminder> planReminders(List<UpcomingDeadline> agenda, DateTime now) {
  final reminders = [
    for (final item in agenda)
      if (item.deadline.status.isPending) ..._remindersOf(item),
  ].where((reminder) => reminder.at.isAfter(now)).toList();
  reminders.sort((a, b) => a.at.compareTo(b.at));
  return reminders.take(_maxReminders).toList();
}

Iterable<Reminder> _remindersOf(UpcomingDeadline item) {
  final isRetention = item.deadline.kind == DeadlineKind.recordingRetention;
  Reminder remind(int days, String title) => Reminder(
    complaintId: item.complaintId,
    title: title,
    body: '${item.companyName}: ${_subjectOf(item.deadline.kind)}',
    at: _daysFrom(item.deadline.dueAt, days),
  );

  return [
    remind(
      -1,
      isRetention ? 'Peça a gravação até amanhã' : 'O prazo vence amanhã',
    ),
    // O fim da guarda não é um atraso da empresa, então não há o que cobrar.
    if (!isRetention) remind(1, 'O prazo venceu'),
  ];
}

DateTime _daysFrom(DateTime dueAt, int days) {
  final due = toBrasilia(dueAt);
  return brasiliaDateTime(due.year, due.month, due.day + days, _hour);
}

String _subjectOf(DeadlineKind kind) => switch (kind) {
  DeadlineKind.providerResponse => 'resposta à reclamação',
  DeadlineKind.chargeSuspension => 'suspensão da cobrança ou do serviço',
  DeadlineKind.historyDelivery => 'envio do histórico',
  DeadlineKind.recordingRetention => 'guarda da gravação',
};
