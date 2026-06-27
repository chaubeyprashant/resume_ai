import 'package:json_annotation/json_annotation.dart';
import 'package:resume_ai/shared/models/personal_info.dart';
import 'package:resume_ai/shared/models/resume_sections.dart';
import 'package:resume_ai/shared/models/resume_style.dart';

part 'resume_model.g.dart';

enum ResumeStatus { active, archived }

@JsonSerializable()
class ResumeModel {
  const ResumeModel({
    required this.id,
    required this.userId,
    this.title = 'Untitled Resume',
    this.personalInfo = const PersonalInfo(),
    this.summary = '',
    this.education = const [],
    this.workExperience = const [],
    this.projects = const [],
    this.skills = const [],
    this.languages = const [],
    this.certificates = const [],
    this.achievements = const [],
    this.volunteerExperience = const [],
    this.references = const [],
    this.customSections = const [],
    this.style = const ResumeStyle(),
    this.atsScore = 0,
    this.status = ResumeStatus.active,
    required this.createdAt,
    required this.updatedAt,
    this.version = 1,
  });

  factory ResumeModel.fromJson(Map<String, dynamic> json) =>
      _$ResumeModelFromJson(json);

  factory ResumeModel.empty({required String id, required String userId}) {
    final now = DateTime.now();
    return ResumeModel(id: id, userId: userId, createdAt: now, updatedAt: now);
  }

  final String id;
  final String userId;
  final String title;
  final PersonalInfo personalInfo;
  final String summary;
  final List<Education> education;
  final List<WorkExperience> workExperience;
  final List<Project> projects;
  final List<Skill> skills;
  final List<Language> languages;
  final List<Certificate> certificates;
  final List<Achievement> achievements;
  final List<VolunteerExperience> volunteerExperience;
  final List<Reference> references;
  final List<CustomSection> customSections;
  final ResumeStyle style;
  final int atsScore;
  final ResumeStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;

  Map<String, dynamic> toJson() => _$ResumeModelToJson(this);

  ResumeModel copyWith({
    String? id,
    String? userId,
    String? title,
    PersonalInfo? personalInfo,
    String? summary,
    List<Education>? education,
    List<WorkExperience>? workExperience,
    List<Project>? projects,
    List<Skill>? skills,
    List<Language>? languages,
    List<Certificate>? certificates,
    List<Achievement>? achievements,
    List<VolunteerExperience>? volunteerExperience,
    List<Reference>? references,
    List<CustomSection>? customSections,
    ResumeStyle? style,
    int? atsScore,
    ResumeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? version,
  }) {
    return ResumeModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      personalInfo: personalInfo ?? this.personalInfo,
      summary: summary ?? this.summary,
      education: education ?? this.education,
      workExperience: workExperience ?? this.workExperience,
      projects: projects ?? this.projects,
      skills: skills ?? this.skills,
      languages: languages ?? this.languages,
      certificates: certificates ?? this.certificates,
      achievements: achievements ?? this.achievements,
      volunteerExperience: volunteerExperience ?? this.volunteerExperience,
      references: references ?? this.references,
      customSections: customSections ?? this.customSections,
      style: style ?? this.style,
      atsScore: atsScore ?? this.atsScore,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
    );
  }

  int get completionPercentage {
    var filled = 0;
    const total = 10;
    if (personalInfo.fullName.isNotEmpty) filled++;
    if (personalInfo.email.isNotEmpty) filled++;
    if (summary.isNotEmpty) filled++;
    if (education.isNotEmpty) filled++;
    if (workExperience.isNotEmpty) filled++;
    if (projects.isNotEmpty) filled++;
    if (skills.isNotEmpty) filled++;
    if (languages.isNotEmpty) filled++;
    if (certificates.isNotEmpty) filled++;
    if (achievements.isNotEmpty) filled++;
    return ((filled / total) * 100).round();
  }

  String get plainTextContent {
    final buffer = StringBuffer()
      ..writeln(personalInfo.fullName)
      ..writeln(personalInfo.jobTitle)
      ..writeln(summary)
      ..writeln(workExperience.map((e) => e.bulletPoints.join('\n')).join('\n'))
      ..writeln(skills.map((s) => s.name).join(', '));
    return buffer.toString();
  }
}
