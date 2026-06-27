import 'package:json_annotation/json_annotation.dart';

part 'user_settings.g.dart';

enum ThemeModePreference { system, light, dark }

enum AppLocale { en, es }

@JsonSerializable()
class UserSettings {
  const UserSettings({
    this.themeMode = ThemeModePreference.system,
    this.locale = AppLocale.en,
    this.isPremium = false,
    this.aiUsageToday = 0,
    this.aiUsageResetDate,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);

  final ThemeModePreference themeMode;
  final AppLocale locale;
  final bool isPremium;
  final int aiUsageToday;
  final DateTime? aiUsageResetDate;

  Map<String, dynamic> toJson() => _$UserSettingsToJson(this);

  UserSettings copyWith({
    ThemeModePreference? themeMode,
    AppLocale? locale,
    bool? isPremium,
    int? aiUsageToday,
    DateTime? aiUsageResetDate,
  }) {
    return UserSettings(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      isPremium: isPremium ?? this.isPremium,
      aiUsageToday: aiUsageToday ?? this.aiUsageToday,
      aiUsageResetDate: aiUsageResetDate ?? this.aiUsageResetDate,
    );
  }
}
