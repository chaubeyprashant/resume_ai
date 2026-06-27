import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:resume_ai/core/router/routes.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/features/authentication/presentation/providers/auth_provider.dart';
import 'package:resume_ai/shared/models/user_settings.dart';
import 'package:resume_ai/shared/services/supabase_service.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _SectionHeader('Appearance'),
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: settings.themeMode == ThemeModePreference.dark,
            onChanged: (value) {
              ref.read(settingsProvider.notifier).state = settings.copyWith(
                    themeMode: value
                        ? ThemeModePreference.dark
                        : ThemeModePreference.light,
                  );
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Language'),
            subtitle: Text(settings.locale.name.toUpperCase()),
            onTap: () {
              ref.read(settingsProvider.notifier).state = settings.copyWith(
                    locale: settings.locale == AppLocale.en
                        ? AppLocale.es
                        : AppLocale.en,
                  );
            },
          ),
          const _SectionHeader('Account'),
          ListTile(
            leading: const Icon(Icons.star_outline),
            title: const Text('Subscription'),
            subtitle: const Text('Free Plan — Premium coming soon'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy Policy'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.rate_review_outlined),
            title: const Text('Rate App'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text('Delete Account', style: TextStyle(color: Colors.red)),
            onTap: () async {
              await ref.read(supabaseServiceProvider).deleteAccount();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
          const _SectionHeader('Session'),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () async {
              await ref.read(authNotifierProvider.notifier).signOut();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
