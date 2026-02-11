import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/usecases/get_settings_usecase.dart';
import '../../domain/usecases/save_settings_usecase.dart';

class SettingsState {
  const SettingsState({
    required this.settings,
    this.isLoading = false,
    this.errorMessage,
  });

  final AppSettings settings;
  final bool isLoading;
  final String? errorMessage;

  SettingsState copyWith({
    AppSettings? settings,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SettingsState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  static const initial = SettingsState(settings: AppSettings.defaultSettings);
}

class SettingsController extends StateNotifier<SettingsState> {
  SettingsController(this._getSettings, this._saveSettings)
      : super(SettingsState.initial);

  final GetSettingsUseCase _getSettings;
  final SaveSettingsUseCase _saveSettings;

  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _getSettings();
    state = result.fold(
      (data) => state.copyWith(settings: data, isLoading: false),
      (failure) =>
          state.copyWith(isLoading: false, errorMessage: failure.message),
    );
  }

  Future<Result<void>> updateLanguage(Locale locale) async {
    final updated = state.settings.copyWith(locale: locale);
    return _persist(updated);
  }

  Future<Result<void>> updateNotifications(bool value) async {
    final updated = state.settings.copyWith(notificationsEnabled: value);
    return _persist(updated);
  }

  Future<Result<void>> _persist(AppSettings updated) async {
    state = state.copyWith(settings: updated, clearError: true);
    final result = await _saveSettings(updated);

    if (result is Error<void>) {
      state = state.copyWith(errorMessage: result.failure.message);
    }

    return result;
  }
}
