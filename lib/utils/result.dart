import 'app_failure.dart';

/// Resultado de uma operação que pode falhar sem lançar exceção.
///
/// ```dart
/// switch (await repository.refresh()) {
///   case Ok(:final value): show(value);
///   case Failure(:final reason): explain(reason.message);
/// }
/// ```
sealed class Result<T> {
  const Result();

  Result<R> map<R>(R Function(T value) convert) => switch (this) {
    Ok(:final value) => Ok(convert(value)),
    Failure(:final reason) => Failure(reason),
  };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.reason);

  final AppFailure reason;
}
