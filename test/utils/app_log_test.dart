import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/utils/app_log.dart';

void main() {
  test('a rota registrada não tem identificador nem consulta', () {
    const id = '0197c2a4-6f0e-7b11-9c55-2f6d1f0a8e21';

    expect(
      loggablePath('/complaints/$id/contacts?page=1'),
      '/complaints/:id/contacts',
    );
  });
}
