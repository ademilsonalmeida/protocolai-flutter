import 'package:flutter/foundation.dart';

import 'app_failure.dart';
import 'app_log.dart';
import 'result.dart';

/// Ação de um view model, com o andamento e o resultado observáveis pela view.
///
/// Uma nova execução é ignorada enquanto a anterior não termina.
abstract class Command<T> extends ChangeNotifier {
  bool _isRunning = false;
  bool _isDisposed = false;
  Result<T>? _result;

  bool get isRunning => _isRunning;

  Result<T>? get result => _result;

  AppFailure? get failure => switch (_result) {
    Failure(:final reason) => reason,
    _ => null,
  };

  Future<void> _run(Future<Result<T>> Function() action) async {
    if (_isRunning) {
      return;
    }

    _isRunning = true;
    _result = null;
    _notify();
    try {
      _result = await action();
    } on Exception catch (error) {
      logEvent(LogLevel.error, 'command_failed', {
        'error': error.runtimeType.toString(),
      });
      _result = Failure<T>(const UnexpectedFailure());
    } finally {
      _isRunning = false;
      _notify();
    }
  }

  void _notify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}

/// Ação sem argumento.
class Command0<T> extends Command<T> {
  Command0(this._action);

  final Future<Result<T>> Function() _action;

  Future<void> execute() => _run(_action);
}

/// Ação com um argumento.
class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final Future<Result<T>> Function(A argument) _action;

  Future<void> execute(A argument) => _run(() => _action(argument));
}
