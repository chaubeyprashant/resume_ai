// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resume_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResumeModel _$ResumeModelFromJson(Map<String, dynamic> json) => ResumeModel(
  id: json['id'] as String,
  userId: json['userId'] as String,
  title: json['title'] as String? ?? 'Untitled Resume',
  personalInfo: json['personalInfo'] == null
      ? const PersonalInfo()
      : PersonalInfo.fromJson(json['personalInfo'] as Map<String, dynamic>),
  summary: json['summary'] as String? ?? '',
  education:
      (json['education'] as List<dynamic>?)
          ?.map((e) => Education.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  workExperience:
      (json['workExperience'] as List<dynamic>?)
          ?.map((e) => WorkExperience.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  projects:
      (json['projects'] as List<dynamic>?)
          ?.map((e) => Project.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  skills:
      (json['skills'] as List<dynamic>?)
          ?.map((e) => Skill.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  languages:
      (json['languages'] as List<dynamic>?)
          ?.map((e) => Language.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  certificates:
      (json['certificates'] as List<dynamic>?)
          ?.map((e) => Certificate.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  achievements:
      (json['achievements'] as List<dynamic>?)
          ?.map((e) => Achievement.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  volunteerExperience:
      (json['volunteerExperience'] as List<dynamic>?)
          ?.map((e) => VolunteerExperience.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  references:
      (json['references'] as List<dynamic>?)
          ?.map((e) => Reference.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  customSections:
      (json['customSections'] as List<dynamic>?)
          ?.map((e) => CustomSection.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  style: json['style'] == null
      ? const ResumeStyle()
      : ResumeStyle.fromJson(json['style'] as Map<String, dynamic>),
  atsScore: (json['atsScore'] as num?)?.toInt() ?? 0,
  status:
      $enumDecodeNullable(_$ResumeStatusEnumMap, json['status']) ??
      ResumeStatus.active,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$ResumeModelToJson(ResumeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'personalInfo': instance.personalInfo,
      'summary': instance.summary,
      'education': instance.education,
      'workExperience': instance.workExperience,
      'projects': instance.projects,
      'skills': instance.skills,
      'languages': instance.languages,
      'certificates': instance.certificates,
      'achievements': instance.achievements,
      'volunteerExperience': instance.volunteerExperience,
      'references': instance.references,
      'customSections': instance.customSections,
      'style': instance.style,
      'atsScore': instance.atsScore,
      'status': _$ResumeStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'version': instance.version,
    };

const _$ResumeStatusEnumMap = {
  ResumeStatus.active: 'active',
  ResumeStatus.archived: 'archived',
};
