// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resume_sections.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Education _$EducationFromJson(Map<String, dynamic> json) => Education(
  id: json['id'] as String,
  institution: json['institution'] as String? ?? '',
  degree: json['degree'] as String? ?? '',
  fieldOfStudy: json['fieldOfStudy'] as String? ?? '',
  startDate: json['startDate'] as String? ?? '',
  endDate: json['endDate'] as String? ?? '',
  grade: json['grade'] as String? ?? '',
  description: json['description'] as String? ?? '',
);

Map<String, dynamic> _$EducationToJson(Education instance) => <String, dynamic>{
  'id': instance.id,
  'institution': instance.institution,
  'degree': instance.degree,
  'fieldOfStudy': instance.fieldOfStudy,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'grade': instance.grade,
  'description': instance.description,
};

WorkExperience _$WorkExperienceFromJson(Map<String, dynamic> json) =>
    WorkExperience(
      id: json['id'] as String,
      company: json['company'] as String? ?? '',
      position: json['position'] as String? ?? '',
      location: json['location'] as String? ?? '',
      startDate: json['startDate'] as String? ?? '',
      endDate: json['endDate'] as String? ?? '',
      isCurrent: json['isCurrent'] as bool? ?? false,
      bulletPoints:
          (json['bulletPoints'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$WorkExperienceToJson(WorkExperience instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company': instance.company,
      'position': instance.position,
      'location': instance.location,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'isCurrent': instance.isCurrent,
      'bulletPoints': instance.bulletPoints,
    };

Project _$ProjectFromJson(Map<String, dynamic> json) => Project(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  role: json['role'] as String? ?? '',
  url: json['url'] as String? ?? '',
  description: json['description'] as String? ?? '',
  technologies:
      (json['technologies'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$ProjectToJson(Project instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'role': instance.role,
  'url': instance.url,
  'description': instance.description,
  'technologies': instance.technologies,
};

Skill _$SkillFromJson(Map<String, dynamic> json) => Skill(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  category: json['category'] as String? ?? '',
  level: (json['level'] as num?)?.toInt() ?? 3,
);

Map<String, dynamic> _$SkillToJson(Skill instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'level': instance.level,
};

Language _$LanguageFromJson(Map<String, dynamic> json) => Language(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  proficiency: json['proficiency'] as String? ?? '',
);

Map<String, dynamic> _$LanguageToJson(Language instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'proficiency': instance.proficiency,
};

Certificate _$CertificateFromJson(Map<String, dynamic> json) => Certificate(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  issuer: json['issuer'] as String? ?? '',
  date: json['date'] as String? ?? '',
  url: json['url'] as String? ?? '',
);

Map<String, dynamic> _$CertificateToJson(Certificate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'issuer': instance.issuer,
      'date': instance.date,
      'url': instance.url,
    };

Achievement _$AchievementFromJson(Map<String, dynamic> json) => Achievement(
  id: json['id'] as String,
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  date: json['date'] as String? ?? '',
);

Map<String, dynamic> _$AchievementToJson(Achievement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'date': instance.date,
    };

VolunteerExperience _$VolunteerExperienceFromJson(Map<String, dynamic> json) =>
    VolunteerExperience(
      id: json['id'] as String,
      organization: json['organization'] as String? ?? '',
      role: json['role'] as String? ?? '',
      startDate: json['startDate'] as String? ?? '',
      endDate: json['endDate'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );

Map<String, dynamic> _$VolunteerExperienceToJson(
  VolunteerExperience instance,
) => <String, dynamic>{
  'id': instance.id,
  'organization': instance.organization,
  'role': instance.role,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'description': instance.description,
};

Reference _$ReferenceFromJson(Map<String, dynamic> json) => Reference(
  id: json['id'] as String,
  name: json['name'] as String? ?? '',
  title: json['title'] as String? ?? '',
  company: json['company'] as String? ?? '',
  email: json['email'] as String? ?? '',
  phone: json['phone'] as String? ?? '',
);

Map<String, dynamic> _$ReferenceToJson(Reference instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'title': instance.title,
  'company': instance.company,
  'email': instance.email,
  'phone': instance.phone,
};

CustomSection _$CustomSectionFromJson(Map<String, dynamic> json) =>
    CustomSection(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );

Map<String, dynamic> _$CustomSectionToJson(CustomSection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
    };
