import 'package:flutter/material.dart';

import '../../domain/entities/app_settings.dart';

class SettingsModel {
  const SettingsModel({
    required this.languageCode,
    required this.notificationsEnabled,
  });

  final String languageCode;
  final bool notificationsEnabled;

  factory SettingsModel.fromEntity(AppSettings entity) {
    return SettingsModel(
      languageCode: entity.locale.languageCode,
      notificationsEnabled: entity.notificationsEnabled,
    );
  }

  AppSettings toEntity() {
    return AppSettings(
      locale: Locale(languageCode),
      notificationsEnabled: notificationsEnabled,
    );
  }
}
