import '../../../../core/error/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class SaveSettingsUseCase {
  const SaveSettingsUseCase(this._repository);

  final SettingsRepository _repository;

  Future<Result<void>> call(AppSettings settings) {
    return _repository.updateSettings(settings);
  }
}
