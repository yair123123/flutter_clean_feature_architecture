import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/config/app_config.dart';
import '../core/logging/app_logger.dart';
import '../core/network/app_http_client.dart';
import '../core/network/connectivity_checker.dart';
import '../core/storage/local_storage.dart';
import '../core/storage/shared_preferences_storage.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.forFlavor(AppFlavor.dev);
});

final loggerProvider = Provider<AppLogger>((ref) {
  final config = ref.watch(appConfigProvider);
  return ConsoleLogger(enableDebug: config.isDev);
});

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden in bootstrap');
});

final localStorageProvider = Provider<LocalStorage>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SharedPreferencesStorage(prefs);
});

final dioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  return AppHttpClient(baseUrl: config.apiBaseUrl).instance;
});

final connectivityCheckerProvider = Provider<ConnectivityChecker>((ref) {
  return const DefaultConnectivityChecker();
});
