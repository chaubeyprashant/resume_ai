import 'package:json_annotation/json_annotation.dart';

part 'ai_models.g.dart';

@JsonSerializable()
class AtsReport {
  const AtsReport({
    this.score = 0,
    this.keywords = const [],
    this.missingKeywords = const [],
    this.suggestions = const [],
    this.weakBullets = const [],
    this.actionVerbs = const [],
    this.readability = '',
    this.length = '',
  });

  factory AtsReport.fromJson(Map<String, dynamic> json) =>
      _$AtsReportFromJson(json);

  final int score;
  final List<String> keywords;
  final List<String> missingKeywords;
  final List<String> suggestions;
  final List<String> weakBullets;
  final List<String> actionVerbs;
  final String readability;
  final String length;

  Map<String, dynamic> toJson() => _$AtsReportToJson(this);
}

@JsonSerializable()
class JobAnalysis {
  const JobAnalysis({
    this.skills = const [],
    this.keywords = const [],
    this.responsibilities = const [],
    this.suggestedResumeChanges = const [],
  });

  factory JobAnalysis.fromJson(Map<String, dynamic> json) =>
      _$JobAnalysisFromJson(json);

  final List<String> skills;
  final List<String> keywords;
  final List<String> responsibilities;
  final List<String> suggestedResumeChanges;

  Map<String, dynamic> toJson() => _$JobAnalysisToJson(this);
}

@JsonSerializable()
class TailorSuggestion {
  const TailorSuggestion({
    this.summarySuggestion = '',
    this.experienceBullets = const [],
    this.skillsToAdd = const [],
    this.keywordsToInclude = const [],
  });

  factory TailorSuggestion.fromJson(Map<String, dynamic> json) =>
      _$TailorSuggestionFromJson(json);

  final String summarySuggestion;
  final List<String> experienceBullets;
  final List<String> skillsToAdd;
  final List<String> keywordsToInclude;

  Map<String, dynamic> toJson() => _$TailorSuggestionToJson(this);
}

@JsonSerializable()
class CoverLetterRequest {
  const CoverLetterRequest({
    required this.resumeId,
    this.companyName = '',
    this.position = '',
    this.jobDescription = '',
  });

  factory CoverLetterRequest.fromJson(Map<String, dynamic> json) =>
      _$CoverLetterRequestFromJson(json);

  final String resumeId;
  final String companyName;
  final String position;
  final String jobDescription;

  Map<String, dynamic> toJson() => _$CoverLetterRequestToJson(this);
}

enum AiTaskType {
  summary,
  workExperience,
  project,
  skills,
  coverLetter,
  atsCheck,
  jobAnalysis,
  tailor,
  interviewQuestions,
  achievement,
  grammar,
}
