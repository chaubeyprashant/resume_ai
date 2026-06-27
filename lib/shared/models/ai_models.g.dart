// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AtsReport _$AtsReportFromJson(Map<String, dynamic> json) => AtsReport(
  score: (json['score'] as num?)?.toInt() ?? 0,
  keywords:
      (json['keywords'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  missingKeywords:
      (json['missingKeywords'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  suggestions:
      (json['suggestions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  weakBullets:
      (json['weakBullets'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  actionVerbs:
      (json['actionVerbs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  readability: json['readability'] as String? ?? '',
  length: json['length'] as String? ?? '',
);

Map<String, dynamic> _$AtsReportToJson(AtsReport instance) => <String, dynamic>{
  'score': instance.score,
  'keywords': instance.keywords,
  'missingKeywords': instance.missingKeywords,
  'suggestions': instance.suggestions,
  'weakBullets': instance.weakBullets,
  'actionVerbs': instance.actionVerbs,
  'readability': instance.readability,
  'length': instance.length,
};

JobAnalysis _$JobAnalysisFromJson(Map<String, dynamic> json) => JobAnalysis(
  skills:
      (json['skills'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  keywords:
      (json['keywords'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  responsibilities:
      (json['responsibilities'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  suggestedResumeChanges:
      (json['suggestedResumeChanges'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$JobAnalysisToJson(JobAnalysis instance) =>
    <String, dynamic>{
      'skills': instance.skills,
      'keywords': instance.keywords,
      'responsibilities': instance.responsibilities,
      'suggestedResumeChanges': instance.suggestedResumeChanges,
    };

TailorSuggestion _$TailorSuggestionFromJson(Map<String, dynamic> json) =>
    TailorSuggestion(
      summarySuggestion: json['summarySuggestion'] as String? ?? '',
      experienceBullets:
          (json['experienceBullets'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      skillsToAdd:
          (json['skillsToAdd'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      keywordsToInclude:
          (json['keywordsToInclude'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TailorSuggestionToJson(TailorSuggestion instance) =>
    <String, dynamic>{
      'summarySuggestion': instance.summarySuggestion,
      'experienceBullets': instance.experienceBullets,
      'skillsToAdd': instance.skillsToAdd,
      'keywordsToInclude': instance.keywordsToInclude,
    };

CoverLetterRequest _$CoverLetterRequestFromJson(Map<String, dynamic> json) =>
    CoverLetterRequest(
      resumeId: json['resumeId'] as String,
      companyName: json['companyName'] as String? ?? '',
      position: json['position'] as String? ?? '',
      jobDescription: json['jobDescription'] as String? ?? '',
    );

Map<String, dynamic> _$CoverLetterRequestToJson(CoverLetterRequest instance) =>
    <String, dynamic>{
      'resumeId': instance.resumeId,
      'companyName': instance.companyName,
      'position': instance.position,
      'jobDescription': instance.jobDescription,
    };
