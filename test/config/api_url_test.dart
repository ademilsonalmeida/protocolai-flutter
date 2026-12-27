import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/config/api_url.dart';

void main() {
  Uri resolve(
    String configured, {
    bool isRelease = false,
    TargetPlatform platform = TargetPlatform.android,
  }) => resolveApiUrl(configured, isRelease: isRelease, platform: platform);

  test('em desenvolvimento aponta para o computador', () {
    expect(resolve('').toString(), 'http://10.0.2.2:8080');
    expect(
      resolve('', platform: TargetPlatform.iOS).toString(),
      'http://localhost:8080',
    );
  });

  test('aceita https e http local', () {
    expect(resolve('https://api.example.com').host, 'api.example.com');
    expect(resolve('http://127.0.0.1:9000').port, 9000);
  });

  test('release sem endereço não inicia', () {
    expect(() => resolve('', isRelease: true), throwsArgumentError);
  });

  for (final value in ['http://example.com', 'example.com', 'ftp://x', '::']) {
    test('recusa $value e cita o valor', () {
      expect(
        () => resolve(value),
        throwsA(
          isArgumentError.having((e) => '$e', 'mensagem', contains(value)),
        ),
      );
    });
  }
}
