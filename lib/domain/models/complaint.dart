import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_dates.dart';

part 'complaint.freezed.dart';
part 'complaint.g.dart';

@JsonEnum(fieldRename: FieldRename.pascal)
enum CompanySector { federallyRegulated, digitalFinancialService, other }

@JsonEnum(fieldRename: FieldRename.pascal)
enum ComplaintCategory {
  general,
  undueCharge,
  unsolicitedService,
  cancellation;

  bool get disputesCharge => this == undueCharge || this == unsolicitedService;
}

@JsonEnum(fieldRename: FieldRename.pascal)
enum ComplaintStatus { open, answered, resolved }

@JsonEnum(fieldRename: FieldRename.pascal)
enum ContactChannel { phone, chat, messaging, email, inPerson }

@JsonEnum(fieldRename: FieldRename.pascal)
enum DeadlineKind {
  providerResponse,
  chargeSuspension,
  historyDelivery,
  recordingRetention,
}

@JsonEnum(fieldRename: FieldRename.pascal)
enum DeadlineStatus {
  onTrack,
  dueSoon,
  overdue,
  fulfilled,
  fulfilledLate;

  bool get isPending => this != fulfilled && this != fulfilledLate;
}

/// Prazo calculado pela API. O aplicativo nunca calcula prazo legal.
@freezed
abstract class Deadline with _$Deadline {
  @ApiDateConverter()
  const factory Deadline({
    required DeadlineKind kind,
    required String legalBasis,
    required DateTime startsAt,
    required DateTime dueAt,
    required DeadlineStatus status,
    required String? contactId,
  }) = _Deadline;

  factory Deadline.fromJson(Map<String, Object?> json) =>
      _$DeadlineFromJson(json);
}

@freezed
abstract class Contact with _$Contact {
  @ApiDateConverter()
  const factory Contact({
    required String id,
    required ContactChannel channel,
    required DateTime occurredAt,
    required String? protocolNumber,
    required String? attendantName,
    required String? notes,
    required DateTime? recordingRequestedAt,
  }) = _Contact;

  factory Contact.fromJson(Map<String, Object?> json) =>
      _$ContactFromJson(json);
}

@freezed
abstract class Evidence with _$Evidence {
  @ApiDateConverter()
  const factory Evidence({
    required String id,
    required String fileName,
    required int sizeInBytes,
    required String sha256,
    required String? description,
    required DateTime uploadedAt,
  }) = _Evidence;

  factory Evidence.fromJson(Map<String, Object?> json) =>
      _$EvidenceFromJson(json);
}

@freezed
abstract class ComplaintSummary with _$ComplaintSummary {
  @ApiDateConverter()
  const factory ComplaintSummary({
    required String id,
    required String companyName,
    required String subject,
    required ComplaintStatus status,
    required DateTime registeredAt,
    required Deadline? nextDeadline,
  }) = _ComplaintSummary;

  factory ComplaintSummary.fromJson(Map<String, Object?> json) =>
      _$ComplaintSummaryFromJson(json);
}

@freezed
abstract class Complaint with _$Complaint {
  const Complaint._();

  @ApiDateConverter()
  const factory Complaint({
    required String id,
    required String companyName,
    required CompanySector sector,
    required ComplaintCategory category,
    required String subject,
    required String description,
    required ComplaintStatus status,
    required DateTime registeredAt,
    required DateTime? answeredAt,
    required String? answerSummary,
    required DateTime? chargeSuspendedAt,
    required DateTime? historyRequestedAt,
    required DateTime? historyReceivedAt,
    required DateTime? resolvedAt,
    required DateTime updatedAt,
    required bool isCoveredByDecree,
    required List<Deadline> deadlines,
    required List<Contact> contacts,
    required List<Evidence> evidences,
  }) = _Complaint;

  factory Complaint.fromJson(Map<String, Object?> json) =>
      _$ComplaintFromJson(json);

  bool get isResolved => status == ComplaintStatus.resolved;

  /// Mesmo recorte que a API entrega na listagem.
  ComplaintSummary get summary => ComplaintSummary(
    id: id,
    companyName: companyName,
    subject: subject,
    status: status,
    registeredAt: registeredAt,
    nextDeadline: isResolved
        ? null
        : deadlines
              .where(
                (deadline) =>
                    deadline.status == DeadlineStatus.onTrack ||
                    deadline.status == DeadlineStatus.dueSoon,
              )
              .firstOrNull,
  );
}

/// Prazo da agenda, com a reclamação a que pertence.
@freezed
abstract class UpcomingDeadline with _$UpcomingDeadline {
  const factory UpcomingDeadline({
    required String complaintId,
    required String companyName,
    required String subject,
    required Deadline deadline,
  }) = _UpcomingDeadline;

  factory UpcomingDeadline.fromJson(Map<String, Object?> json) =>
      _$UpcomingDeadlineFromJson(json);
}
