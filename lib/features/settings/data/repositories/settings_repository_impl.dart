import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_datasource.dart';
import '../models/settings_model.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._localDataSource);

  final SettingsLocalDataSource _localDataSource;

  @override
  Future<Result<AppSettings>> getSettings() async {
    try {
      final model = await _localDataSource.fetch();
      return Success(model.toEntity());
    } catch (e) {
      return Error(StorageFailure('Failed to read settings: $e'));
    }
  }

  @override
  Future<Result<void>> updateSettings(AppSettings settings) async {
    try {
      final model = SettingsModel.fromEntity(settings);
      await _localDataSource.save(model);
      return const Success(null);
    } catch (e) {
      return Error(StorageFailure('Failed to save settings: $e'));
    }
  }
}
