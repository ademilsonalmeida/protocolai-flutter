import 'package:freezed_annotation/freezed_annotation.dart';

import 'complaint.dart';
import 'json_dates.dart';

part 'drafts.freezed.dart';
part 'drafts.g.dart';

/// Reclamação preenchida pela pessoa, antes de a API responder.
@freezed
abstract class ComplaintDraft with _$ComplaintDraft {
  @ApiDateConverter()
  const factory ComplaintDraft({
    required String companyName,
    required CompanySector sector,
    required ComplaintCategory category,
    required String subject,
    required String description,
    required DateTime registeredAt,
  }) = _ComplaintDraft;

  factory ComplaintDraft.fromJson(Map<String, Object?> json) =>
      _$ComplaintDraftFromJson(json);

  factory ComplaintDraft.of(Complaint complaint) => ComplaintDraft(
    companyName: complaint.companyName,
    sector: complaint.sector,
    category: complaint.category,
    subject: complaint.subject,
    description: complaint.description,
    registeredAt: complaint.registeredAt,
  );
}

@freezed
abstract class ContactDraft with _$ContactDraft {
  @ApiDateConverter()
  const factory ContactDraft({
    required ContactChannel channel,
    required DateTime occurredAt,
    String? protocolNumber,
    String? attendantName,
    String? notes,
  }) = _ContactDraft;

  factory ContactDraft.fromJson(Map<String, Object?> json) =>
      _$ContactDraftFromJson(json);
}

/// Dados lidos de um print. Tudo é sugestão, para a pessoa conferir.
@freezed
abstract class PrintReading with _$PrintReading {
  @ApiDateConverter()
  const factory PrintReading({
    required String? companyName,
    required String? protocolNumber,
    required DateTime? occurredAt,
    required ContactChannel? channel,
    required String? summary,
  }) = _PrintReading;

  factory PrintReading.fromJson(Map<String, Object?> json) =>
      _$PrintReadingFromJson(json);
}
