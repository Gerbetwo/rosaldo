import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/domain/app_preferences.dart';
import 'features/settings/presentation/providers/settings_providers.dart';
import 'l10n/app_localizations.dart';

/// Root widget for the RodaSaldo offline-first financial ledger application.
class RodaSaldoApp extends ConsumerWidget {
  const RodaSaldoApp({super.key});

  ThemeMode _mapThemeMode(AppThemePreference mode) {
    return switch (mode) {
      AppThemePreference.system => ThemeMode.system,
      AppThemePreference.light => ThemeMode.light,
      AppThemePreference.dark => ThemeMode.dark,
    };
  }

  Locale? _mapLocale(AppLocalePreference locale) {
    return switch (locale) {
      AppLocalePreference.system => null,
      AppLocalePreference.en => const Locale('en'),
      AppLocalePreference.es => const Locale('es'),
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final prefs =
        ref.watch(appPreferencesProvider).value ??
        AppPreferencesData.defaults();

    return MaterialApp.router(
      onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _mapThemeMode(prefs.themeMode),
      locale: _mapLocale(prefs.localeCode),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
