// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drafts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComplaintDraft _$ComplaintDraftFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ComplaintDraft', json, ($checkedConvert) {
      final val = _ComplaintDraft(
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
        registeredAt: $checkedConvert(
          'registeredAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ComplaintDraftToJson(_ComplaintDraft instance) =>
    <String, dynamic>{
      'companyName': instance.companyName,
      'sector': _$CompanySectorEnumMap[instance.sector]!,
      'category': _$ComplaintCategoryEnumMap[instance.category]!,
      'subject': instance.subject,
      'description': instance.description,
      'registeredAt': const ApiDateConverter().toJson(instance.registeredAt),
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

_ContactDraft _$ContactDraftFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ContactDraft', json, ($checkedConvert) {
      final val = _ContactDraft(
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
      );
      return val;
    });

Map<String, dynamic> _$ContactDraftToJson(_ContactDraft instance) =>
    <String, dynamic>{
      'channel': _$ContactChannelEnumMap[instance.channel]!,
      'occurredAt': const ApiDateConverter().toJson(instance.occurredAt),
      'protocolNumber': instance.protocolNumber,
      'attendantName': instance.attendantName,
      'notes': instance.notes,
    };

const _$ContactChannelEnumMap = {
  ContactChannel.phone: 'Phone',
  ContactChannel.chat: 'Chat',
  ContactChannel.messaging: 'Messaging',
  ContactChannel.email: 'Email',
  ContactChannel.inPerson: 'InPerson',
};

_PrintReading _$PrintReadingFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PrintReading', json, ($checkedConvert) {
      final val = _PrintReading(
        companyName: $checkedConvert('companyName', (v) => v as String?),
        protocolNumber: $checkedConvert('protocolNumber', (v) => v as String?),
        occurredAt: $checkedConvert(
          'occurredAt',
          (v) => _$JsonConverterFromJson<String, DateTime>(
            v,
            const ApiDateConverter().fromJson,
          ),
        ),
        channel: $checkedConvert(
          'channel',
          (v) => $enumDecodeNullable(_$ContactChannelEnumMap, v),
        ),
        summary: $checkedConvert('summary', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$PrintReadingToJson(_PrintReading instance) =>
    <String, dynamic>{
      'companyName': instance.companyName,
      'protocolNumber': instance.protocolNumber,
      'occurredAt': _$JsonConverterToJson<String, DateTime>(
        instance.occurredAt,
        const ApiDateConverter().toJson,
      ),
      'channel': _$ContactChannelEnumMap[instance.channel],
      'summary': instance.summary,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
