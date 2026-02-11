import 'dart:io';

import 'package:flutter/foundation.dart';

abstract class ConnectivityChecker {
  Future<bool> get isConnected;
}

class DefaultConnectivityChecker implements ConnectivityChecker {
  const DefaultConnectivityChecker();

  @override
  Future<bool> get isConnected async {
    if (kIsWeb) {
      return true;
    }

    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }
}
