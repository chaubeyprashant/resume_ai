import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_ai/core/router/app_router.dart';
import 'package:resume_ai/core/theme/app_theme.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/shared/models/user_settings.dart';

class ResumeAiApp extends ConsumerWidget {
  const ResumeAiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final settings = ref.watch(settingsProvider);

    final themeMode = switch (settings.themeMode) {
      ThemeModePreference.light => ThemeMode.light,
      ThemeModePreference.dark => ThemeMode.dark,
      ThemeModePreference.system => ThemeMode.system,
    };

    final locale = switch (settings.locale) {
      AppLocale.en => const Locale('en'),
      AppLocale.es => const Locale('es'),
    };

    return MaterialApp.router(
      title: 'ResumeAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
