import 'package:flutter/material.dart';
import 'package:flutter_clean_feature_architecture/core/storage/local_storage.dart';
import 'package:flutter_clean_feature_architecture/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:flutter_clean_feature_architecture/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:flutter_clean_feature_architecture/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';

class InMemoryStorage implements LocalStorage {
  final Map<String, Object> _data = {};

  @override
  Future<bool?> getBool(String key) async => _data[key] as bool?;

  @override
  Future<String?> getString(String key) async => _data[key] as String?;

  @override
  Future<void> setBool(String key, bool value) async {
    _data[key] = value;
  }

  @override
  Future<void> setString(String key, String value) async {
    _data[key] = value;
  }
}

void main() {
  test('settings repository persists and reads settings', () async {
    final dataSource = SettingsLocalDataSourceImpl(InMemoryStorage());
    final repository = SettingsRepositoryImpl(dataSource);

    const settings = AppSettings(
      locale: Locale('he'),
      notificationsEnabled: false,
    );

    final saveResult = await repository.updateSettings(settings);
    expect(saveResult.isSuccess, isTrue);

    final getResult = await repository.getSettings();
    expect(getResult.isSuccess, isTrue);

    getResult.fold(
      (value) {
        expect(value.locale.languageCode, 'he');
        expect(value.notificationsEnabled, isFalse);
      },
      (_) => fail('Expected successful settings retrieval'),
    );
  });
}
