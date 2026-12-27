import 'dart:convert';
import 'dart:developer' as developer;

enum LogLevel {
  info(800),
  warn(900),
  error(1000);

  const LogLevel(this.value);

  final int value;
}

/// Registro estruturado. Não recebe conteúdo do usuário, tokens nem e-mail.
void logEvent(
  LogLevel level,
  String event, [
  Map<String, Object?> fields = const {},
]) => developer.log(
  jsonEncode({'level': level.name, 'event': event, ...fields}),
  name: 'protocolai',
  level: level.value,
);

final _identifier = RegExp(
  '[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}',
  caseSensitive: false,
);

/// Rota sem identificadores nem consulta: `/complaints/:id/contacts`.
String loggablePath(String path) =>
    path.split('?').first.replaceAll(_identifier, ':id');
