/// Application configuration loaded from environment / secure storage.
class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    required this.geminiApiKey,
    this.enableAds = true,
    this.freeAiRequestsPerDay = 10,
    this.freeTemplateCount = 2,
  });

  final String supabaseUrl;
  final String supabaseAnonKey;
  final String geminiApiKey;
  final bool enableAds;
  final int freeAiRequestsPerDay;
  final int freeTemplateCount;

  static const String envSupabaseUrl = 'SUPABASE_URL';
  static const String envSupabaseAnonKey = 'SUPABASE_ANON_KEY';
  static const String envGeminiApiKey = 'GEMINI_API_KEY';

  bool get isConfigured =>
      supabaseUrl.isNotEmpty &&
      supabaseAnonKey.isNotEmpty &&
      geminiApiKey.isNotEmpty;
}
