import 'package:flutter_clean_feature_architecture/core/error/failure.dart';
import 'package:flutter_clean_feature_architecture/core/error/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Result', () {
    test('fold returns success value when Success', () {
      const result = Success<int>(7);

      final message = result.fold(
        (value) => 'value: $value',
        (failure) => failure.message,
      );

      expect(message, 'value: 7');
    });

    test('fold returns failure value when Error', () {
      const result = Error<int>(ValidationFailure('bad input'));

      final message = result.fold(
        (value) => 'value: $value',
        (failure) => failure.message,
      );

      expect(message, 'bad input');
    });
  });
}
