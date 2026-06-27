import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:resume_ai/core/constants/ai_prompts.dart';
import 'package:resume_ai/core/constants/app_constants.dart';
import 'package:resume_ai/core/error/exceptions.dart';
import 'package:resume_ai/core/utils/validators.dart';
import 'package:resume_ai/shared/models/ai_models.dart';
import 'package:resume_ai/shared/services/hive_service.dart';
import 'package:resume_ai/shared/services/supabase_service.dart';

final aiServiceProvider = Provider<AiService>((ref) {
  return AiService(
    ref.watch(secureConfigServiceProvider),
    ref.watch(hiveServiceProvider),
  );
});

class AiService {
  AiService(this._configService, this._hiveService);

  final SecureConfigService _configService;
  final HiveService _hiveService;

  Future<void> _checkUsageLimit({required bool isPremium}) async {
    await _hiveService.resetAiUsageIfNeeded();
    if (isPremium) return;
    if (_hiveService.getAiUsageToday() >= AppConstants.maxAiRequestsFree) {
      throw const AiException('Daily AI limit reached. Upgrade for unlimited access.');
    }
  }

  Future<void> _trackUsage() => _hiveService.incrementAiUsage();

  Future<GenerativeModel> _getModel() async {
    final apiKey = await _configService.getGeminiApiKey();
    if (apiKey.isEmpty) {
      throw const AiException('Gemini API key not configured');
    }
    return GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: apiKey,
      systemInstruction: Content.system(AiPrompts.systemPrompt),
    );
  }

  Future<String> _generate(String prompt, {required bool isPremium}) async {
    await _checkUsageLimit(isPremium: isPremium);
    final model = await _getModel();
    final sanitized = Validators.sanitizePrompt(prompt);
    final response = await model.generateContent([Content.text(sanitized)]);
    await _trackUsage();
    return response.text?.trim() ?? '';
  }

  Future<String> improveSummary(String input, {required bool isPremium}) =>
      _generate(AiPrompts.improveSummary(input), isPremium: isPremium);

  Future<String> improveWorkExperience(String input, {required bool isPremium}) =>
      _generate(AiPrompts.improveWorkExperience(input), isPremium: isPremium);

  Future<String> improveProject(String input, {required bool isPremium}) =>
      _generate(AiPrompts.improveProject(input), isPremium: isPremium);

  Future<List<String>> suggestSkills(
    String resumeContext, {
    required bool isPremium,
  }) async {
    final result = await _generate(
      AiPrompts.suggestSkills(resumeContext),
      isPremium: isPremium,
    );
    return result.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }

  Future<String> generateCoverLetter(
    CoverLetterRequest request,
    String resumeText, {
    required bool isPremium,
  }) =>
      _generate(
        AiPrompts.generateCoverLetter(
          resume: resumeText,
          company: request.companyName,
          position: request.position,
          jobDescription: request.jobDescription,
        ),
        isPremium: isPremium,
      );

  Future<AtsReport> analyzeAts(String resumeText, {required bool isPremium}) async {
    final result = await _generate(
      AiPrompts.atsAnalysis(resumeText),
      isPremium: isPremium,
    );
    return _parseJson(result, AtsReport.fromJson);
  }

  Future<JobAnalysis> analyzeJobDescription(
    String jobDescription, {
    required bool isPremium,
  }) async {
    final result = await _generate(
      AiPrompts.jobDescriptionAnalysis(jobDescription),
      isPremium: isPremium,
    );
    return _parseJson(result, JobAnalysis.fromJson);
  }

  Future<TailorSuggestion> tailorResume({
    required String resume,
    required String jobDescription,
    required bool isPremium,
  }) async {
    final result = await _generate(
      AiPrompts.tailorResume(resume: resume, jobDescription: jobDescription),
      isPremium: isPremium,
    );
    return _parseJson(result, TailorSuggestion.fromJson);
  }

  Future<List<String>> generateInterviewQuestions(
    String resume, {
    required bool isPremium,
  }) async {
    final result = await _generate(
      AiPrompts.interviewQuestions(resume),
      isPremium: isPremium,
    );
    return result
        .split('\n')
        .map((line) => line.replaceFirst(RegExp(r'^\d+\.\s*'), '').trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  Future<String> quantifyAchievement(String input, {required bool isPremium}) =>
      _generate(AiPrompts.quantifyAchievement(input), isPremium: isPremium);

  Future<String> improveGrammar(String input, {required bool isPremium}) =>
      _generate(AiPrompts.improveGrammar(input), isPremium: isPremium);

  T _parseJson<T>(String raw, T Function(Map<String, dynamic>) fromJson) {
    try {
      final cleaned = raw
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();
      final map = jsonDecode(cleaned) as Map<String, dynamic>;
      return fromJson(map);
    } catch (_) {
      throw const AiException('Failed to parse AI response');
    }
  }
}
