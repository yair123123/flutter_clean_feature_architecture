import '../../../../core/storage/local_storage.dart';
import '../models/settings_model.dart';

abstract class SettingsLocalDataSource {
  Future<SettingsModel> fetch();
  Future<void> save(SettingsModel model);
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  SettingsLocalDataSourceImpl(this._storage);

  static const _languageCodeKey = 'settings.languageCode';
  static const _notificationsKey = 'settings.notificationsEnabled';

  final LocalStorage _storage;

  @override
  Future<SettingsModel> fetch() async {
    final languageCode = await _storage.getString(_languageCodeKey) ?? 'en';
    final notifications = await _storage.getBool(_notificationsKey) ?? true;

    return SettingsModel(
      languageCode: languageCode,
      notificationsEnabled: notifications,
    );
  }

  @override
  Future<void> save(SettingsModel model) async {
    await _storage.setString(_languageCodeKey, model.languageCode);
    await _storage.setBool(_notificationsKey, model.notificationsEnabled);
  }
}
