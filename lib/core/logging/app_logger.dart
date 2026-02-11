import 'package:flutter/foundation.dart';

abstract class AppLogger {
  void debug(String message);
  void error(String message, {Object? error, StackTrace? stackTrace});
}

class ConsoleLogger implements AppLogger {
  const ConsoleLogger({this.enableDebug = true});

  final bool enableDebug;

  @override
  void debug(String message) {
    if (enableDebug) {
      debugPrint('[DEBUG] $message');
    }
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    debugPrint('[ERROR] $message');
    if (error != null) {
      debugPrint('Cause: $error');
    }
    if (stackTrace != null) {
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
