import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/error/result.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/settings_providers.dart';
import '../widgets/language_tile.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(settingsControllerProvider.notifier).loadSettings(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.languageSectionTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  LanguageTile(
                    title: l10n.englishLabel,
                    groupValue: state.settings.locale.languageCode,
                    value: 'en',
                    onSelected: (languageCode) async {
                      final result = await controller.updateLanguage(
                        Locale(languageCode),
                      );
                      _showResult(result, l10n.saveSuccess, l10n.genericError);
                    },
                  ),
                  LanguageTile(
                    title: l10n.hebrewLabel,
                    groupValue: state.settings.locale.languageCode,
                    value: 'he',
                    onSelected: (languageCode) async {
                      final result = await controller.updateLanguage(
                        Locale(languageCode),
                      );
                      _showResult(result, l10n.saveSuccess, l10n.genericError);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: SwitchListTile(
              title: Text(l10n.notificationsTitle),
              value: state.settings.notificationsEnabled,
              onChanged: (value) async {
                final result = await controller.updateNotifications(value);
                _showResult(result, l10n.saveSuccess, l10n.genericError);
              },
            ),
          ),
          if (state.isLoading)
            const Padding(
              padding: EdgeInsets.only(top: AppSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            ),
          if (state.errorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.md),
              child: Text(
                state.errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
    );
  }

  void _showResult(Result<void> result, String successText, String fallbackError) {
    final messenger = ScaffoldMessenger.of(context);

    result.fold(
      (_) => messenger.showSnackBar(SnackBar(content: Text(successText))),
      (failure) => messenger.showSnackBar(
        SnackBar(content: Text(failure.message.isEmpty ? fallbackError : failure.message)),
      ),
    );
  }
}
