import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/brasilia_time.dart';
import '../../domain/models/complaint.dart';

const sectorLabels = {
  CompanySector.federallyRegulated:
      'Telefonia, internet, energia, plano de saúde ou aviação',
  CompanySector.digitalFinancialService: 'Banco, cartão ou pagamento digital',
  CompanySector.other: 'Outra empresa',
};

const categoryLabels = {
  ComplaintCategory.general: 'Reclamação geral',
  ComplaintCategory.undueCharge: 'Cobrança indevida',
  ComplaintCategory.unsolicitedService: 'Serviço não solicitado',
  ComplaintCategory.cancellation: 'Cancelamento',
};

const channelLabels = {
  ContactChannel.phone: 'Telefone',
  ContactChannel.chat: 'Chat',
  ContactChannel.messaging: 'Aplicativo de mensagens',
  ContactChannel.email: 'E-mail',
  ContactChannel.inPerson: 'Atendimento presencial',
};

String statusLabel(ComplaintStatus status) => switch (status) {
  ComplaintStatus.open => 'Sem resposta da empresa',
  ComplaintStatus.answered => 'Respondida pela empresa',
  ComplaintStatus.resolved => 'Resolvida',
};

String deadlineLabel(DeadlineKind kind) => switch (kind) {
  DeadlineKind.providerResponse => 'Resposta da empresa',
  DeadlineKind.chargeSuspension => 'Suspensão da cobrança ou do serviço',
  DeadlineKind.historyDelivery => 'Envio do histórico',
  DeadlineKind.recordingRetention => 'Guarda mínima da gravação',
};

String deadlineStatusLabel(Deadline deadline) =>
    deadline.kind == DeadlineKind.recordingRetention
    ? _retentionStatus(deadline.status)
    : switch (deadline.status) {
        DeadlineStatus.onTrack => 'Em andamento',
        DeadlineStatus.dueSoon => 'Vence em breve',
        DeadlineStatus.overdue => 'Vencido',
        DeadlineStatus.fulfilled => 'Cumprido',
        DeadlineStatus.fulfilledLate => 'Cumprido com atraso',
      };

// Aqui "cumprido" significa que o consumidor pediu a gravação a tempo.
String _retentionStatus(DeadlineStatus status) => switch (status) {
  DeadlineStatus.onTrack => 'Em andamento',
  DeadlineStatus.dueSoon => 'Termina em breve',
  DeadlineStatus.overdue => 'Encerrado',
  DeadlineStatus.fulfilled => 'Gravação pedida no prazo',
  DeadlineStatus.fulfilledLate => 'Gravação pedida após o prazo',
};

/// Frase com o vencimento: "Vence em 3 dias, 9 de novembro de 2026".
String describeDue(Deadline deadline, DateTime now) {
  final dueAt = deadline.dueAt;
  final isPast = dueAt.isBefore(now);
  final verb = deadline.kind == DeadlineKind.recordingRetention
      ? (isPast ? 'Terminou' : 'Termina')
      : (isPast ? 'Venceu' : 'Vence');
  // Só a suspensão da cobrança é contada em horas; os demais prazos vão até o
  // fim do dia.
  final date = deadline.kind == DeadlineKind.chargeSuspension
      ? formatDateTime(dueAt)
      : formatDate(dueAt);
  return '$verb ${relativeTo(dueAt, now)}, $date';
}

/// "1,5 MB", "820 KB"
String formatSize(int bytes) {
  const megabyte = 1024 * 1024;
  return bytes >= megabyte
      ? '${NumberFormat('#,##0.#', 'pt_BR').format(bytes / megabyte)} MB'
      : '${(bytes / 1024).ceil()} KB';
}

IconData deadlineIcon(DeadlineKind kind) => switch (kind) {
  DeadlineKind.providerResponse => Icons.mark_chat_read_outlined,
  DeadlineKind.chargeSuspension => Icons.pause_circle_outline,
  DeadlineKind.historyDelivery => Icons.history,
  DeadlineKind.recordingRetention => Icons.mic_none,
};

IconData channelIcon(ContactChannel channel) => switch (channel) {
  ContactChannel.phone => Icons.call_outlined,
  ContactChannel.chat => Icons.chat_bubble_outline,
  ContactChannel.messaging => Icons.sms_outlined,
  ContactChannel.email => Icons.mail_outline,
  ContactChannel.inPerson => Icons.storefront,
};
