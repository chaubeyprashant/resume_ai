import 'package:json_annotation/json_annotation.dart';

part 'resume_style.g.dart';

enum ResumeSectionType {
  personalInfo,
  summary,
  education,
  workExperience,
  projects,
  skills,
  languages,
  certificates,
  achievements,
  volunteer,
  references,
  custom,
}

enum TemplateCategory {
  modern,
  minimal,
  professional,
  executive,
  creative,
  developer,
  designer,
  student,
  corporate,
  simple,
}

@JsonSerializable()
class ResumeStyle {
  const ResumeStyle({
    this.templateId = 'modern',
    this.primaryColor = '#2563EB',
    this.textColor = '#1E293B',
    this.fontFamily = 'Inter',
    this.fontSize = 11.0,
    this.lineHeight = 1.4,
    this.marginTop = 24.0,
    this.marginBottom = 24.0,
    this.marginLeft = 24.0,
    this.marginRight = 24.0,
    this.pageSize = 'A4',
    this.headerStyle = 'left',
    this.sectionOrder = const [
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
  });

  factory ResumeStyle.fromJson(Map<String, dynamic> json) =>
      _$ResumeStyleFromJson(json);

  final String templateId;
  final String primaryColor;
  final String textColor;
  final String fontFamily;
  final double fontSize;
  final double lineHeight;
  final double marginTop;
  final double marginBottom;
  final double marginLeft;
  final double marginRight;
  final String pageSize;
  final String headerStyle;
  final List<ResumeSectionType> sectionOrder;

  Map<String, dynamic> toJson() => _$ResumeStyleToJson(this);

  ResumeStyle copyWith({
    String? templateId,
    String? primaryColor,
    String? textColor,
    String? fontFamily,
    double? fontSize,
    double? lineHeight,
    double? marginTop,
    double? marginBottom,
    double? marginLeft,
    double? marginRight,
    String? pageSize,
    String? headerStyle,
    List<ResumeSectionType>? sectionOrder,
  }) {
    return ResumeStyle(
      templateId: templateId ?? this.templateId,
      primaryColor: primaryColor ?? this.primaryColor,
      textColor: textColor ?? this.textColor,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSize: fontSize ?? this.fontSize,
      lineHeight: lineHeight ?? this.lineHeight,
      marginTop: marginTop ?? this.marginTop,
      marginBottom: marginBottom ?? this.marginBottom,
      marginLeft: marginLeft ?? this.marginLeft,
      marginRight: marginRight ?? this.marginRight,
      pageSize: pageSize ?? this.pageSize,
      headerStyle: headerStyle ?? this.headerStyle,
      sectionOrder: sectionOrder ?? this.sectionOrder,
    );
  }
}

@JsonSerializable()
class ResumeTemplate {
  const ResumeTemplate({
    required this.id,
    required this.name,
    required this.category,
    this.isPremium = false,
    this.defaultColor = '#2563EB',
    this.defaultFont = 'Inter',
    this.description = 'Clean ATS-friendly layout',
  });

  factory ResumeTemplate.fromJson(Map<String, dynamic> json) =>
      _$ResumeTemplateFromJson(json);

  final String id;
  final String name;
  final TemplateCategory category;
  final bool isPremium;
  final String defaultColor;
  final String defaultFont;
  final String description;

  Map<String, dynamic> toJson() => _$ResumeTemplateToJson(this);
}
