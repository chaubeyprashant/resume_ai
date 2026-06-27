// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resume_style.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResumeStyle _$ResumeStyleFromJson(Map<String, dynamic> json) => ResumeStyle(
  templateId: json['templateId'] as String? ?? 'modern',
  primaryColor: json['primaryColor'] as String? ?? '#2563EB',
  textColor: json['textColor'] as String? ?? '#1E293B',
  fontFamily: json['fontFamily'] as String? ?? 'Inter',
  fontSize: (json['fontSize'] as num?)?.toDouble() ?? 11.0,
  lineHeight: (json['lineHeight'] as num?)?.toDouble() ?? 1.4,
  marginTop: (json['marginTop'] as num?)?.toDouble() ?? 24.0,
  marginBottom: (json['marginBottom'] as num?)?.toDouble() ?? 24.0,
  marginLeft: (json['marginLeft'] as num?)?.toDouble() ?? 24.0,
  marginRight: (json['marginRight'] as num?)?.toDouble() ?? 24.0,
  pageSize: json['pageSize'] as String? ?? 'A4',
  headerStyle: json['headerStyle'] as String? ?? 'left',
  sectionOrder:
      (json['sectionOrder'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$ResumeSectionTypeEnumMap, e))
          .toList() ??
      const [
        ResumeSectionType.personalInfo,
        ResumeSectionType.summary,
        ResumeSectionType.workExperience,
        ResumeSectionType.education,
        ResumeSectionType.projects,
        ResumeSectionType.skills,
        ResumeSectionType.languages,
        ResumeSectionType.certificates,
        ResumeSectionType.achievements,
      ],
);

Map<String, dynamic> _$ResumeStyleToJson(ResumeStyle instance) =>
    <String, dynamic>{
      'templateId': instance.templateId,
      'primaryColor': instance.primaryColor,
      'textColor': instance.textColor,
      'fontFamily': instance.fontFamily,
      'fontSize': instance.fontSize,
      'lineHeight': instance.lineHeight,
      'marginTop': instance.marginTop,
      'marginBottom': instance.marginBottom,
      'marginLeft': instance.marginLeft,
      'marginRight': instance.marginRight,
      'pageSize': instance.pageSize,
      'headerStyle': instance.headerStyle,
      'sectionOrder': instance.sectionOrder
          .map((e) => _$ResumeSectionTypeEnumMap[e]!)
          .toList(),
    };

const _$ResumeSectionTypeEnumMap = {
  ResumeSectionType.personalInfo: 'personalInfo',
  ResumeSectionType.summary: 'summary',
  ResumeSectionType.education: 'education',
  ResumeSectionType.workExperience: 'workExperience',
  ResumeSectionType.projects: 'projects',
  ResumeSectionType.skills: 'skills',
  ResumeSectionType.languages: 'languages',
  ResumeSectionType.certificates: 'certificates',
  ResumeSectionType.achievements: 'achievements',
  ResumeSectionType.volunteer: 'volunteer',
  ResumeSectionType.references: 'references',
  ResumeSectionType.custom: 'custom',
};

ResumeTemplate _$ResumeTemplateFromJson(Map<String, dynamic> json) =>
    ResumeTemplate(
      id: json['id'] as String,
      name: json['name'] as String,
      category: $enumDecode(_$TemplateCategoryEnumMap, json['category']),
      isPremium: json['isPremium'] as bool? ?? false,
      defaultColor: json['defaultColor'] as String? ?? '#2563EB',
      defaultFont: json['defaultFont'] as String? ?? 'Inter',
      description:
          json['description'] as String? ?? 'Clean ATS-friendly layout',
    );

Map<String, dynamic> _$ResumeTemplateToJson(ResumeTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': _$TemplateCategoryEnumMap[instance.category]!,
      'isPremium': instance.isPremium,
      'defaultColor': instance.defaultColor,
      'defaultFont': instance.defaultFont,
      'description': instance.description,
    };

const _$TemplateCategoryEnumMap = {
  TemplateCategory.modern: 'modern',
  TemplateCategory.minimal: 'minimal',
  TemplateCategory.professional: 'professional',
  TemplateCategory.executive: 'executive',
  TemplateCategory.creative: 'creative',
  TemplateCategory.developer: 'developer',
  TemplateCategory.designer: 'designer',
  TemplateCategory.student: 'student',
  TemplateCategory.corporate: 'corporate',
  TemplateCategory.simple: 'simple',
};
