import 'package:json_annotation/json_annotation.dart';

part 'resume_sections.g.dart';

@JsonSerializable()
class Education {
  const Education({
    required this.id,
    this.institution = '',
    this.degree = '',
    this.fieldOfStudy = '',
    this.startDate = '',
    this.endDate = '',
    this.grade = '',
    this.description = '',
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  final String id;
  final String institution;
  final String degree;
  final String fieldOfStudy;
  final String startDate;
  final String endDate;
  final String grade;
  final String description;

  Map<String, dynamic> toJson() => _$EducationToJson(this);

  Education copyWith({
    String? id,
    String? institution,
    String? degree,
    String? fieldOfStudy,
    String? startDate,
    String? endDate,
    String? grade,
    String? description,
  }) {
    return Education(
      id: id ?? this.id,
      institution: institution ?? this.institution,
      degree: degree ?? this.degree,
      fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      grade: grade ?? this.grade,
      description: description ?? this.description,
    );
  }
}

@JsonSerializable()
class WorkExperience {
  const WorkExperience({
    required this.id,
    this.company = '',
    this.position = '',
    this.location = '',
    this.startDate = '',
    this.endDate = '',
    this.isCurrent = false,
    this.bulletPoints = const [],
  });

  factory WorkExperience.fromJson(Map<String, dynamic> json) =>
      _$WorkExperienceFromJson(json);

  final String id;
  final String company;
  final String position;
  final String location;
  final String startDate;
  final String endDate;
  final bool isCurrent;
  final List<String> bulletPoints;

  Map<String, dynamic> toJson() => _$WorkExperienceToJson(this);

  WorkExperience copyWith({
    String? id,
    String? company,
    String? position,
    String? location,
    String? startDate,
    String? endDate,
    bool? isCurrent,
    List<String>? bulletPoints,
  }) {
    return WorkExperience(
      id: id ?? this.id,
      company: company ?? this.company,
      position: position ?? this.position,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      bulletPoints: bulletPoints ?? this.bulletPoints,
    );
  }
}

@JsonSerializable()
class Project {
  const Project({
    required this.id,
    this.name = '',
    this.role = '',
    this.url = '',
    this.description = '',
    this.technologies = const [],
  });

  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);

  final String id;
  final String name;
  final String role;
  final String url;
  final String description;
  final List<String> technologies;

  Map<String, dynamic> toJson() => _$ProjectToJson(this);

  Project copyWith({
    String? id,
    String? name,
    String? role,
    String? url,
    String? description,
    List<String>? technologies,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      url: url ?? this.url,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
    );
  }
}

@JsonSerializable()
class Skill {
  const Skill({
    required this.id,
    this.name = '',
    this.category = '',
    this.level = 3,
  });

  factory Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);

  final String id;
  final String name;
  final String category;
  final int level;

  Map<String, dynamic> toJson() => _$SkillToJson(this);

  Skill copyWith({String? id, String? name, String? category, int? level}) {
    return Skill(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      level: level ?? this.level,
    );
  }
}

@JsonSerializable()
class Language {
  const Language({
    required this.id,
    this.name = '',
    this.proficiency = '',
  });

  factory Language.fromJson(Map<String, dynamic> json) =>
      _$LanguageFromJson(json);

  final String id;
  final String name;
  final String proficiency;

  Map<String, dynamic> toJson() => _$LanguageToJson(this);

  Language copyWith({String? id, String? name, String? proficiency}) {
    return Language(
      id: id ?? this.id,
      name: name ?? this.name,
      proficiency: proficiency ?? this.proficiency,
    );
  }
}

@JsonSerializable()
class Certificate {
  const Certificate({
    required this.id,
    this.name = '',
    this.issuer = '',
    this.date = '',
    this.url = '',
  });

  factory Certificate.fromJson(Map<String, dynamic> json) =>
      _$CertificateFromJson(json);

  final String id;
  final String name;
  final String issuer;
  final String date;
  final String url;

  Map<String, dynamic> toJson() => _$CertificateToJson(this);

  Certificate copyWith({
    String? id,
    String? name,
    String? issuer,
    String? date,
    String? url,
  }) {
    return Certificate(
      id: id ?? this.id,
      name: name ?? this.name,
      issuer: issuer ?? this.issuer,
      date: date ?? this.date,
      url: url ?? this.url,
    );
  }
}

@JsonSerializable()
class Achievement {
  const Achievement({
    required this.id,
    this.title = '',
    this.description = '',
    this.date = '',
  });

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);

  final String id;
  final String title;
  final String description;
  final String date;

  Map<String, dynamic> toJson() => _$AchievementToJson(this);

  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    String? date,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
    );
  }
}

@JsonSerializable()
class VolunteerExperience {
  const VolunteerExperience({
    required this.id,
    this.organization = '',
    this.role = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
  });

  factory VolunteerExperience.fromJson(Map<String, dynamic> json) =>
      _$VolunteerExperienceFromJson(json);

  final String id;
  final String organization;
  final String role;
  final String startDate;
  final String endDate;
  final String description;

  Map<String, dynamic> toJson() => _$VolunteerExperienceToJson(this);

  VolunteerExperience copyWith({
    String? id,
    String? organization,
    String? role,
    String? startDate,
    String? endDate,
    String? description,
  }) {
    return VolunteerExperience(
      id: id ?? this.id,
      organization: organization ?? this.organization,
      role: role ?? this.role,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
    );
  }
}

@JsonSerializable()
class Reference {
  const Reference({
    required this.id,
    this.name = '',
    this.title = '',
    this.company = '',
    this.email = '',
    this.phone = '',
  });

  factory Reference.fromJson(Map<String, dynamic> json) =>
      _$ReferenceFromJson(json);

  final String id;
  final String name;
  final String title;
  final String company;
  final String email;
  final String phone;

  Map<String, dynamic> toJson() => _$ReferenceToJson(this);

  Reference copyWith({
    String? id,
    String? name,
    String? title,
    String? company,
    String? email,
    String? phone,
  }) {
    return Reference(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      company: company ?? this.company,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }
}

@JsonSerializable()
class CustomSection {
  const CustomSection({
    required this.id,
    this.title = '',
    this.content = '',
  });

  factory CustomSection.fromJson(Map<String, dynamic> json) =>
      _$CustomSectionFromJson(json);

  final String id;
  final String title;
  final String content;

  Map<String, dynamic> toJson() => _$CustomSectionToJson(this);

  CustomSection copyWith({String? id, String? title, String? content}) {
    return CustomSection(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
    );
  }
}
