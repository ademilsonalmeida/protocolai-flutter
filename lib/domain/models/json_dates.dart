import 'package:json_annotation/json_annotation.dart';

import '../brasilia_time.dart';

/// Instantes em UTC no aplicativo e com o deslocamento de Brasília na API.
class ApiDateConverter implements JsonConverter<DateTime, String> {
  const ApiDateConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(json).toUtc();

  @override
  String toJson(DateTime object) => toApiDate(object);
}
