import 'package:flutter/material.dart';

class AppSettings {
  const AppSettings({required this.locale, required this.notificationsEnabled});

  final Locale locale;
  final bool notificationsEnabled;

  AppSettings copyWith({Locale? locale, bool? notificationsEnabled}) {
    return AppSettings(
      locale: locale ?? this.locale,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  static const defaultSettings = AppSettings(
    locale: Locale('en'),
    notificationsEnabled: true,
  );
}
