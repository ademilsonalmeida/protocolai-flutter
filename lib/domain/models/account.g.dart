// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UserProfile', json, ($checkedConvert) {
      final val = _UserProfile(
        name: $checkedConvert('name', (v) => v as String),
        email: $checkedConvert('email', (v) => v as String),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => const ApiDateConverter().fromJson(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'createdAt': const ApiDateConverter().toJson(instance.createdAt),
    };

_Session _$SessionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Session', json, ($checkedConvert) {
      final val = _Session(
        userId: $checkedConvert('userId', (v) => v as String),
        accessToken: $checkedConvert('accessToken', (v) => v as String),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => DateTime.parse(v as String),
        ),
        refreshToken: $checkedConvert('refreshToken', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SessionToJson(_Session instance) => <String, dynamic>{
  'userId': instance.userId,
  'accessToken': instance.accessToken,
  'expiresAt': instance.expiresAt.toIso8601String(),
  'refreshToken': instance.refreshToken,
};
