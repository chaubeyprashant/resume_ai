class AppConstants {
  AppConstants._();

  static const String appName = 'ResumeAI';
  static const String hiveBoxResumes = 'resumes';
  static const String hiveBoxSettings = 'settings';
  static const String hiveBoxAiUsage = 'ai_usage';
  static const String secureKeyGemini = 'gemini_api_key';

  static const Duration autosaveInterval = Duration(seconds: 3);
  static const Duration debounceDuration = Duration(milliseconds: 500);

  static const int maxResumesFree = 5;
  static const int maxAiRequestsFree = 10;
  static const int freeTemplates = 2;

  static const List<String> supportedLocales = ['en', 'es'];
  static const List<String> pageSizes = ['A4', 'Letter'];

  static const List<String> fontFamilies = [
    'Inter',
    'Roboto',
    'Open Sans',
    'Lato',
    'Merriweather',
    'Source Sans 3',
  ];
}
