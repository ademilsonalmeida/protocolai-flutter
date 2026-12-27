import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/domain/brasilia_time.dart';

void main() {
  test('envia o deslocamento da época', () {
    expect(
      toApiDate(brasiliaDateTime(2026, 11, 2, 10)),
      '2026-11-02T10:00:00-03:00',
    );
    expect(
      toApiDate(brasiliaDateTime(2018, 12, 2, 10)),
      '2018-12-02T10:00:00-02:00',
    );
  });

  test('mostra o dia de Brasília, não o de UTC', () {
    final instant = DateTime.utc(2026, 11, 10, 1, 5);
    expect(formatDate(instant), '9 de novembro de 2026');
    expect(formatDateTime(instant), '9 de novembro de 2026 às 22:05');
  });

  group('distância', () {
    final now = brasiliaDateTime(2026, 11, 9, 12);
    for (final (instant, expected) in [
      (brasiliaDateTime(2026, 11, 12, 23, 59), 'em 3 dias'),
      (brasiliaDateTime(2026, 11, 10, 23, 59), 'amanhã'),
      (brasiliaDateTime(2026, 11, 9, 23, 59), 'em 11 horas'),
      (brasiliaDateTime(2026, 11, 9, 7), 'há 5 horas'),
      (brasiliaDateTime(2026, 11, 9, 11), 'há 1 hora'),
      (brasiliaDateTime(2026, 11, 9, 12, 20), 'em 20 minutos'),
      (brasiliaDateTime(2026, 11, 8, 7), 'ontem'),
      (brasiliaDateTime(2026, 11, 1), 'há 8 dias'),
      (now, 'agora'),
    ]) {
      test(expected, () => expect(relativeTo(instant, now), expected));
    }
  });
}
