import 'failure.dart';

sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Error<T>;

  R fold<R>(R Function(T data) onSuccess, R Function(Failure failure) onFailure) {
    final self = this;
    if (self is Success<T>) {
      return onSuccess(self.data);
    }
    return onFailure((self as Error<T>).failure);
  }
}

class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

class Error<T> extends Result<T> {
  const Error(this.failure);

  final Failure failure;
}
