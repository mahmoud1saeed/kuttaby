import 'failures.dart';

sealed class Result<T> {
  const Result();

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Failure failure) onFailure,
  }) => switch (this) {
    Success<T>(:final data) => onSuccess(data),
    Err<T>(:final failure) => onFailure(failure),
  };

  bool get isSuccess => this is Success<T>;

  T? get dataOrNull => switch (this) {
    Success<T>(:final data) => data,
    Err<T>() => null,
  };

  Failure? get failureOrNull => switch (this) {
    Success<T>() => null,
    Err<T>(:final failure) => failure,
  };
}

class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;
}
