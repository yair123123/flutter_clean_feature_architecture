import '../error/failure.dart';
import '../error/result.dart';

Future<Result<T>> asyncGuard<T>(Future<T> Function() action) async {
  try {
    final value = await action();
    return Success<T>(value);
  } catch (error) {
    return Error<T>(UnexpectedFailure(error.toString()));
  }
}
