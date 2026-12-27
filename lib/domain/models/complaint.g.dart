// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complaint.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Deadline _$DeadlineFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Deadline', json, ($checkedConvert) {
      final val = _Deadline(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$DeadlineKindEnumMap, v),
        ),
        legalBasis: $checkedConvert('legalBasis', (v) => v as String),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
        dueAt: $checkedConvert(
          'dueAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$DeadlineStatusEnumMap, v),
        ),
        contactId: $checkedConvert('contactId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$DeadlineToJson(_Deadline instance) => <String, dynamic>{
  'kind': _$DeadlineKindEnumMap[instance.kind]!,
  'legalBasis': instance.legalBasis,
  'startsAt': const ApiDateConverter().toJson(instance.startsAt),
  'dueAt': const ApiDateConverter().toJson(instance.dueAt),
  'status': _$DeadlineStatusEnumMap[instance.status]!,
  'contactId': instance.contactId,
};

const _$DeadlineKindEnumMap = {
  DeadlineKind.providerResponse: 'ProviderResponse',
  DeadlineKind.chargeSuspension: 'ChargeSuspension',
  DeadlineKind.historyDelivery: 'HistoryDelivery',
  DeadlineKind.recordingRetention: 'RecordingRetention',
};

const _$DeadlineStatusEnumMap = {
  DeadlineStatus.onTrack: 'OnTrack',
  DeadlineStatus.dueSoon: 'DueSoon',
  DeadlineStatus.overdue: 'Overdue',
  DeadlineStatus.fulfilled: 'Fulfilled',
  DeadlineStatus.fulfilledLate: 'FulfilledLate',
};

_Contact _$ContactFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Contact', json, ($checkedConvert) {
      final val = _Contact(
        id: $checkedConvert('id', (v) => v as String),
        channel: $checkedConvert(
          'channel',
          (v) => $enumDecode(_$ContactChannelEnumMap, v),
        ),
        occurredAt: $checkedConvert(
          'occurredAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
        protocolNumber: $checkedConvert('protocolNumber', (v) => v as String?),
        attendantName: $checkedConvert('attendantName', (v) => v as String?),
        notes: $checkedConvert('notes', (v) => v as String?),
        recordingRequestedAt: $checkedConvert(
          'recordingRequestedAt',
          (v) => _$JsonConverterFromJson<String, DateTime>(
            v,
            const ApiDateConverter().fromJson,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ContactToJson(_Contact instance) => <String, dynamic>{
  'id': instance.id,
  'channel': _$ContactChannelEnumMap[instance.channel]!,
  'occurredAt': const ApiDateConverter().toJson(instance.occurredAt),
  'protocolNumber': instance.protocolNumber,
  'attendantName': instance.attendantName,
  'notes': instance.notes,
  'recordingRequestedAt': _$JsonConverterToJson<String, DateTime>(
    instance.recordingRequestedAt,
    const ApiDateConverter().toJson,
  ),
};

const _$ContactChannelEnumMap = {
  ContactChannel.phone: 'Phone',
  ContactChannel.chat: 'Chat',
  ContactChannel.messaging: 'Messaging',
  ContactChannel.email: 'Email',
  ContactChannel.inPerson: 'InPerson',
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

_Evidence _$EvidenceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Evidence', json, ($checkedConvert) {
      final val = _Evidence(
        id: $checkedConvert('id', (v) => v as String),
        fileName: $checkedConvert('fileName', (v) => v as String),
        sizeInBytes: $checkedConvert('sizeInBytes', (v) => (v as num).toInt()),
        sha256: $checkedConvert('sha256', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String?),
        uploadedAt: $checkedConvert(
          'uploadedAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$EvidenceToJson(_Evidence instance) => <String, dynamic>{
  'id': instance.id,
  'fileName': instance.fileName,
  'sizeInBytes': instance.sizeInBytes,
  'sha256': instance.sha256,
  'description': instance.description,
  'uploadedAt': const ApiDateConverter().toJson(instance.uploadedAt),
};

_ComplaintSummary _$ComplaintSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ComplaintSummary', json, ($checkedConvert) {
      final val = _ComplaintSummary(
        id: $checkedConvert('id', (v) => v as String),
        companyName: $checkedConvert('companyName', (v) => v as String),
        subject: $checkedConvert('subject', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$ComplaintStatusEnumMap, v),
        ),
        registeredAt: $checkedConvert(
          'registeredAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
        nextDeadline: $checkedConvert(
          'nextDeadline',
          (v) =>
              v == null ? null : Deadline.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ComplaintSummaryToJson(_ComplaintSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'companyName': instance.companyName,
      'subject': instance.subject,
      'status': _$ComplaintStatusEnumMap[instance.status]!,
      'registeredAt': const ApiDateConverter().toJson(instance.registeredAt),
      'nextDeadline': instance.nextDeadline?.toJson(),
    };

const _$ComplaintStatusEnumMap = {
  ComplaintStatus.open: 'Open',
  ComplaintStatus.answered: 'Answered',
  ComplaintStatus.resolved: 'Resolved',
};

_Complaint _$ComplaintFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Complaint',
  json,
  ($checkedConvert) {
    final val = _Complaint(
      id: $checkedConvert('id', (v) => v as String),
      companyName: $checkedConvert('companyName', (v) => v as String),
      sector: $checkedConvert(
        'sector',
        (v) => $enumDecode(_$CompanySectorEnumMap, v),
      ),
      category: $checkedConvert(
        'category',
        (v) => $enumDecode(_$ComplaintCategoryEnumMap, v),
      ),
      subject: $checkedConvert('subject', (v) => v as String),
      description: $checkedConvert('description', (v) => v as String),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$ComplaintStatusEnumMap, v),
      ),
      registeredAt: $checkedConvert(
        'registeredAt',
        (v) => const ApiDateConverter().fromJson(v as String),
      ),
      answeredAt: $checkedConvert(
        'answeredAt',
        (v) => _$JsonConverterFromJson<String, DateTime>(
          v,
          const ApiDateConverter().fromJson,
        ),
      ),
      answerSummary: $checkedConvert('answerSummary', (v) => v as String?),
      chargeSuspendedAt: $checkedConvert(
        'chargeSuspendedAt',
        (v) => _$JsonConverterFromJson<String, DateTime>(
          v,
          const ApiDateConverter().fromJson,
        ),
      ),
      historyRequestedAt: $checkedConvert(
        'historyRequestedAt',
        (v) => _$JsonConverterFromJson<String, DateTime>(
          v,
          const ApiDateConverter().fromJson,
        ),
      ),
      historyReceivedAt: $checkedConvert(
        'historyReceivedAt',
        (v) => _$JsonConverterFromJson<String, DateTime>(
          v,
          const ApiDateConverter().fromJson,
        ),
      ),
      resolvedAt: $checkedConvert(
        'resolvedAt',
        (v) => _$JsonConverterFromJson<String, DateTime>(
          v,
          const ApiDateConverter().fromJson,
        ),
      ),
      updatedAt: $checkedConvert(
        'updatedAt',
        (v) => const ApiDateConverter().fromJson(v as String),
      ),
      isCoveredByDecree: $checkedConvert('isCoveredByDecree', (v) => v as bool),
      deadlines: $checkedConvert(
        'deadlines',
        (v) => (v as List<dynamic>)
            .map((e) => Deadline.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      contacts: $checkedConvert(
        'contacts',
        (v) => (v as List<dynamic>)
            .map((e) => Contact.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      evidences: $checkedConvert(
        'evidences',
        (v) => (v as List<dynamic>)
            .map((e) => Evidence.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$ComplaintToJson(_Complaint instance) =>
    <String, dynamic>{
      'id': instance.id,
      'companyName': instance.companyName,
      'sector': _$CompanySectorEnumMap[instance.sector]!,
      'category': _$ComplaintCategoryEnumMap[instance.category]!,
      'subject': instance.subject,
      'description': instance.description,
      'status': _$ComplaintStatusEnumMap[instance.status]!,
      'registeredAt': const ApiDateConverter().toJson(instance.registeredAt),
      'answeredAt': _$JsonConverterToJson<String, DateTime>(
        instance.answeredAt,
        const ApiDateConverter().toJson,
      ),
      'answerSummary': instance.answerSummary,
      'chargeSuspendedAt': _$JsonConverterToJson<String, DateTime>(
        instance.chargeSuspendedAt,
        const ApiDateConverter().toJson,
      ),
      'historyRequestedAt': _$JsonConverterToJson<String, DateTime>(
        instance.historyRequestedAt,
        const ApiDateConverter().toJson,
      ),
      'historyReceivedAt': _$JsonConverterToJson<String, DateTime>(
        instance.historyReceivedAt,
        const ApiDateConverter().toJson,
      ),
      'resolvedAt': _$JsonConverterToJson<String, DateTime>(
        instance.resolvedAt,
        const ApiDateConverter().toJson,
      ),
      'updatedAt': const ApiDateConverter().toJson(instance.updatedAt),
      'isCoveredByDecree': instance.isCoveredByDecree,
      'deadlines': instance.deadlines.map((e) => e.toJson()).toList(),
      'contacts': instance.contacts.map((e) => e.toJson()).toList(),
      'evidences': instance.evidences.map((e) => e.toJson()).toList(),
    };

const _$CompanySectorEnumMap = {
  CompanySector.federallyRegulated: 'FederallyRegulated',
  CompanySector.digitalFinancialService: 'DigitalFinancialService',
  CompanySector.other: 'Other',
};

const _$ComplaintCategoryEnumMap = {
  ComplaintCategory.general: 'General',
  ComplaintCategory.undueCharge: 'UndueCharge',
  ComplaintCategory.unsolicitedService: 'UnsolicitedService',
  ComplaintCategory.cancellation: 'Cancellation',
};

_UpcomingDeadline _$UpcomingDeadlineFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UpcomingDeadline', json, ($checkedConvert) {
      final val = _UpcomingDeadline(
        complaintId: $checkedConvert('complaintId', (v) => v as String),
        companyName: $checkedConvert('companyName', (v) => v as String),
        subject: $checkedConvert('subject', (v) => v as String),
        deadline: $checkedConvert(
          'deadline',
          (v) => Deadline.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UpcomingDeadlineToJson(_UpcomingDeadline instance) =>
    <String, dynamic>{
      'complaintId': instance.complaintId,
      'companyName': instance.companyName,
      'subject': instance.subject,
      'deadline': instance.deadline.toJson(),
    };
