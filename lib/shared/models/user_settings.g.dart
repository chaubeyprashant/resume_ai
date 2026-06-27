// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) => UserSettings(
  themeMode:
      $enumDecodeNullable(_$ThemeModePreferenceEnumMap, json['themeMode']) ??
      ThemeModePreference.system,
  locale:
      $enumDecodeNullable(_$AppLocaleEnumMap, json['locale']) ?? AppLocale.en,
  isPremium: json['isPremium'] as bool? ?? false,
  aiUsageToday: (json['aiUsageToday'] as num?)?.toInt() ?? 0,
  aiUsageResetDate: json['aiUsageResetDate'] == null
      ? null
      : DateTime.parse(json['aiUsageResetDate'] as String),
);

Map<String, dynamic> _$UserSettingsToJson(UserSettings instance) =>
    <String, dynamic>{
      'themeMode': _$ThemeModePreferenceEnumMap[instance.themeMode]!,
      'locale': _$AppLocaleEnumMap[instance.locale]!,
      'isPremium': instance.isPremium,
      'aiUsageToday': instance.aiUsageToday,
      'aiUsageResetDate': instance.aiUsageResetDate?.toIso8601String(),
    };

const _$ThemeModePreferenceEnumMap = {
  ThemeModePreference.system: 'system',
  ThemeModePreference.light: 'light',
  ThemeModePreference.dark: 'dark',
};

const _$AppLocaleEnumMap = {AppLocale.en: 'en', AppLocale.es: 'es'};
