import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/app_failure.dart';
import '../../utils/command.dart';
import '../../utils/result.dart';
import 'sheet.dart';

/// Aviso curto no rodapé.
void showNotice(BuildContext context, String message) =>
    _show(ScaffoldMessenger.of(context), message);

/// Copia e confirma com um aviso curto.
Future<void> copyText(BuildContext context, String text, String notice) async {
  final messenger = ScaffoldMessenger.of(context);
  await Clipboard.setData(ClipboardData(text: text));
  _show(messenger, notice);
}

/// Espera uma ação sem formulário e avisa como terminou.
///
/// O item que originou a ação pode sair da tela antes do fim, por isso o aviso
/// não depende do [context] dele depois da espera.
Future<void> announce<T>(
  BuildContext context,
  Command<T> command,
  Future<void> execution, {
  String? success,
  void Function(T value)? onDone,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  await execution;
  switch (command.result) {
    case Ok(:final value):
      if (success != null) {
        _show(messenger, success);
      }
      onDone?.call(value);
    case Failure(:final reason):
      _show(messenger, reason.message);
    case null:
      break;
  }
}

void _show(ScaffoldMessengerState messenger, String message) => messenger
  ..hideCurrentSnackBar()
  ..showSnackBar(SnackBar(content: Text(message)));

/// Explica por que a tela pode estar desatualizada.
class RefreshNotice extends StatelessWidget {
  const RefreshNotice(this.failure, {super.key});

  final AppFailure? failure;

  @override
  Widget build(BuildContext context) => switch (failure) {
    null => const SizedBox.shrink(),
    final failure => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Notice(
        failure is OfflineFailure
            ? 'Sem conexão. Mostrando os dados salvos neste aparelho.'
            : failure.message,
      ),
    ),
  };
}

/// Indicador de espera no lugar do conteúdo.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(32),
      child: CircularProgressIndicator(semanticsLabel: 'Carregando'),
    ),
  );
}
