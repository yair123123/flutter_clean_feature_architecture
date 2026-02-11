import 'package:flutter/material.dart';

import '../features/settings/presentation/pages/settings_page.dart';

class AppRouter {
  const AppRouter._();

  static const settings = '/';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouter.settings:
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const SettingsPage(),
          settings: settings,
        );
    }
  }
}
