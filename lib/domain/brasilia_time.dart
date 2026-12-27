import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:timezone/timezone.dart';

const _locale = 'pt_BR';

late final Location _brasilia;

/// Carrega fusos e nomes de meses. Chame uma vez antes de usar as funções
/// deste arquivo.
Future<void> initializeBrasiliaTime() async {
  timezone_data.initializeTimeZones();
  _brasilia = getLocation('America/Sao_Paulo');
  await initializeDateFormatting(_locale);
}

/// O mesmo instante, com dia e hora de Brasília.
TZDateTime toBrasilia(DateTime instant) => TZDateTime.from(instant, _brasilia);

/// Instante de um dia e hora de Brasília.
TZDateTime brasiliaDateTime(
  int year,
  int month,
  int day, [
  int hour = 0,
  int minute = 0,
]) => TZDateTime(_brasilia, year, month, day, hour, minute);

/// "9 de novembro de 2026"
String formatDate(DateTime instant) =>
    DateFormat("d 'de' MMMM 'de' y", _locale).format(toBrasilia(instant));

/// "9 de novembro de 2026 às 14:20"
String formatDateTime(DateTime instant) => DateFormat(
  "d 'de' MMMM 'de' y 'às' HH:mm",
  _locale,
).format(toBrasilia(instant));

/// Data com o deslocamento que a API exige: `2026-11-02T10:00:00-03:00`.
String toApiDate(DateTime instant) {
  final local = toBrasilia(instant);
  final offset = local.timeZoneOffset;
  final sign = offset.isNegative ? '-' : '+';
  final hours = _twoDigits(offset.inHours.abs());
  final minutes = _twoDigits(offset.inMinutes.abs() % 60);
  final dateTime = DateFormat('yyyy-MM-ddTHH:mm:ss').format(local);
  return '$dateTime$sign$hours:$minutes';
}

/// Distância até um instante: "em 3 dias", "amanhã", "há 5 horas", "agora".
String relativeTo(DateTime instant, DateTime now) {
  final difference = instant.difference(now);
  final days = _dayNumber(instant) - _dayNumber(now);
  if (difference.abs() >= const Duration(days: 1) || days.abs() > 1) {
    return _relativeDays(days);
  }

  final hours = difference.inHours;
  if (hours != 0) {
    return _relative(hours, 'hora', 'horas');
  }

  final minutes = difference.inMinutes;
  return minutes == 0 ? 'agora' : _relative(minutes, 'minuto', 'minutos');
}

String _relativeDays(int days) => switch (days) {
  0 => 'hoje',
  1 => 'amanhã',
  -1 => 'ontem',
  _ => _relative(days, 'dia', 'dias'),
};

String _relative(int amount, String singular, String plural) {
  final unit = amount.abs() == 1 ? singular : plural;
  return amount < 0 ? 'há ${-amount} $unit' : 'em $amount $unit';
}

int _dayNumber(DateTime instant) {
  final local = toBrasilia(instant);
  final midnight = DateTime.utc(local.year, local.month, local.day);
  return midnight.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
}

String _twoDigits(int number) => number.toString().padLeft(2, '0');
