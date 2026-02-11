# Flutter Clean Feature Architecture Template

A production-ready, **feature-first** Flutter template using **Clean Architecture** and **Riverpod**.

## Why this stack?
- **Riverpod**: scalable dependency injection + state management without code generation.
- **Dio**: robust HTTP client with interceptors, timeouts, and rich error mapping.
- **SharedPreferences**: minimal and sufficient for lightweight local persistence (settings, flags).

## Folder layout

```text
lib/
  app/
    app.dart
    bootstrap.dart
    providers.dart
    router.dart
  core/
    config/
      app_config.dart
    error/
      failure.dart
      result.dart
    l10n/
      l10n.dart
    logging/
      app_logger.dart
    network/
      app_http_client.dart
      connectivity_checker.dart
      network_exceptions.dart
    storage/
      local_storage.dart
      shared_preferences_storage.dart
    theme/
      app_colors.dart
      app_radius.dart
      app_spacing.dart
      app_theme.dart
      app_typography.dart
    utils/
      async_guard.dart
  features/
    settings/
      data/
        datasources/
          settings_local_datasource.dart
        models/
          settings_model.dart
        repositories/
          settings_repository_impl.dart
      domain/
        entities/
          app_settings.dart
        repositories/
          settings_repository.dart
        usecases/
          get_settings_usecase.dart
          save_settings_usecase.dart
      presentation/
        controllers/
          settings_controller.dart
        pages/
          settings_page.dart
        providers/
          settings_providers.dart
        widgets/
          language_tile.dart
  main.dart

test/
  core/
    result_test.dart
  features/settings/
    settings_repository_impl_test.dart

l10n/
  app_en.arb
  app_he.arb
l10n.yaml
```

## Clean architecture pattern per feature
Each feature owns:
- `domain`: entities + repository contracts + use cases.
- `data`: models + datasource + repository implementations.
- `presentation`: Riverpod providers + controllers/notifiers + UI.

## Example feature: Settings
Supports:
- Language selection (`en`/`he`)
- Notifications toggle
- Local persistence via SharedPreferences

## Bootstrap flow
1. `main.dart` calls `bootstrap()`.
2. `bootstrap.dart` initializes Flutter bindings and SharedPreferences.
3. `ProviderContainer` overrides infra providers.
4. `MaterialApp` uses theme, localization, and router.

## Add a new feature checklist
- [ ] Create `lib/features/<feature>/domain` with entities, repository contract, and use cases.
- [ ] Create `lib/features/<feature>/data` with models, datasources, and repository impl.
- [ ] Create `lib/features/<feature>/presentation` with providers, controller, and page(s).
- [ ] Register route in `app/router.dart`.
- [ ] Wire dependencies through feature providers.
- [ ] Add tests for repository + use cases + controller.
- [ ] Add localization keys to ARB files if UI text is introduced.

## Conventions
- Feature-first folders.
- One-direction dependency flow: `presentation -> domain`, `data -> domain`, never reverse.
- Result-based error handling (`Result<T>` + `Failure` hierarchy), avoid throwing into UI.
- Keep `core` generic and framework-light where possible.

## Run
```bash
flutter pub get
flutter test
flutter run
```
