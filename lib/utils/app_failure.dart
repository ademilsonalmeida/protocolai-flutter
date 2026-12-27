/// Falha esperada, com a mensagem que a pessoa vai ler.
sealed class AppFailure {
  const AppFailure(this.message);

  final String message;
}

/// A API não foi alcançada ou não respondeu a tempo.
final class OfflineFailure extends AppFailure {
  const OfflineFailure()
    : super(
        'Sem conexão com o Protocolaí. Verifique a internet e tente de novo.',
      );
}

/// A API recusou o pedido. O [code] é estável; a mensagem é para leitura.
final class ApiFailure extends AppFailure {
  const ApiFailure({
    required this.status,
    required this.code,
    required String message,
    this.fieldErrors = const {},
  }) : super(message);

  final int status;
  final String code;
  final Map<String, String> fieldErrors;

  /// Motivos por campo, quando existem; senão, a mensagem geral.
  String get details =>
      fieldErrors.isEmpty ? message : fieldErrors.values.join(' ');

  /// Vale a pena repetir o mesmo pedido mais tarde.
  bool get isTemporary =>
      status >= 500 || status == 429 || code == 'CONCURRENT_UPDATE';
}

final class SessionExpiredFailure extends AppFailure {
  const SessionExpiredFailure() : super('Sua sessão terminou. Entre de novo.');
}

/// Recusado no aparelho, antes de qualquer chamada.
final class InvalidInputFailure extends AppFailure {
  const InvalidInputFailure(super.message);
}

/// Defeito ou resposta fora do contrato. O detalhe vai para o log.
final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure([
    super.message = 'Algo deu errado no aplicativo. Tente de novo.',
  ]);
}
