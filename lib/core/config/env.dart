import 'package:resume_ai/core/config/app_config.dart';

/// Reads secrets from compile-time environment variables.
/// Pass via: flutter run --dart-define=SUPABASE_URL=... --dart-define=GEMINI_API_KEY=...
class Env {
  Env._();

  static AppConfig load() {
    return AppConfig(
      supabaseUrl: const String.fromEnvironment(AppConfig.envSupabaseUrl),
      supabaseAnonKey: const String.fromEnvironment(AppConfig.envSupabaseAnonKey),
      geminiApiKey: const String.fromEnvironment(AppConfig.envGeminiApiKey),
    );
  }
}
