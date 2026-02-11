enum AppFlavor { dev, prod }

class AppConfig {
  const AppConfig({required this.flavor, required this.apiBaseUrl});

  final AppFlavor flavor;
  final String apiBaseUrl;

  bool get isDev => flavor == AppFlavor.dev;

  static AppConfig forFlavor(AppFlavor flavor) {
    switch (flavor) {
      case AppFlavor.dev:
        return const AppConfig(
          flavor: AppFlavor.dev,
          apiBaseUrl: 'https://api-dev.example.com',
        );
      case AppFlavor.prod:
        return const AppConfig(
          flavor: AppFlavor.prod,
          apiBaseUrl: 'https://api.example.com',
        );
    }
  }
}
