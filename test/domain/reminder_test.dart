import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/domain/brasilia_time.dart';
import 'package:protocolai/domain/models/complaint.dart';
import 'package:protocolai/domain/models/reminder.dart';

void main() {
  final now = brasiliaDateTime(2026, 11, 9, 12);

  UpcomingDeadline due(
    DateTime dueAt, {
    DeadlineKind kind = DeadlineKind.providerResponse,
    DeadlineStatus status = DeadlineStatus.onTrack,
  }) => UpcomingDeadline(
    complaintId: 'complaint-1',
    companyName: 'Operadora Azul',
    subject: 'Cobrança em dobro',
    deadline: Deadline(
      kind: kind,
      legalBasis: 'Decreto 13.135/2026, art. 21',
      startsAt: now,
      dueAt: dueAt,
      status: status,
      contactId: null,
    ),
  );

  test('avisa às 9h da véspera e do dia seguinte', () {
    final reminders = planReminders([
      due(brasiliaDateTime(2026, 11, 12, 23, 59)),
    ], now);

    expect(reminders.map((r) => (toApiDate(r.at), r.title)), [
      ('2026-11-11T09:00:00-03:00', 'O prazo vence amanhã'),
      ('2026-11-13T09:00:00-03:00', 'O prazo venceu'),
    ]);
    expect(reminders.first.body, 'Operadora Azul: resposta à reclamação');
  });

  test('não agenda horário que já passou', () {
    final reminders = planReminders([
      due(brasiliaDateTime(2026, 11, 10, 23, 59)),
    ], now);

    expect(reminders.single.title, 'O prazo venceu');
  });

  test('a guarda da gravação só tem a véspera', () {
    final reminders = planReminders([
      due(
        brasiliaDateTime(2026, 12, 9, 23, 59),
        kind: DeadlineKind.recordingRetention,
      ),
    ], now);

    expect(reminders.single.title, 'Peça a gravação até amanhã');
  });

  test('prazo cumprido não gera aviso', () {
    final fulfilled = due(
      brasiliaDateTime(2026, 11, 12),
      status: DeadlineStatus.fulfilled,
    );

    expect(planReminders([fulfilled], now), isEmpty);
  });

  test('fica com os 60 mais próximos', () {
    final agenda = [
      for (var day = 40; day > 0; day--)
        due(brasiliaDateTime(2026, 11, 11 + day)),
    ];

    final reminders = planReminders(agenda, now);

    expect(reminders, hasLength(60));
    expect(toApiDate(reminders.first.at), '2026-11-11T09:00:00-03:00');
    expect(reminders.last.at.isAfter(brasiliaDateTime(2026, 12, 12)), isFalse);
  });
}
