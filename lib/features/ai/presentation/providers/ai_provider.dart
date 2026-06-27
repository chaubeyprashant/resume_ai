import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_ai/shared/models/ai_models.dart';
import 'package:resume_ai/shared/models/user_settings.dart';
import 'package:resume_ai/shared/services/ai_service.dart';

class AiAssistState {
  const AiAssistState({this.isLoading = false, this.error});

  final bool isLoading;
  final String? error;

  AiAssistState copyWith({bool? isLoading, String? error}) {
    return AiAssistState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class AiAssistNotifier extends StateNotifier<AiAssistState> {
  AiAssistNotifier(this._aiService, this._isPremium)
      : super(const AiAssistState());

  final AiService _aiService;
  final bool _isPremium;

  Future<String?> improveText(String text) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _aiService.improveGrammar(text, isPremium: _isPremium);
      state = state.copyWith(isLoading: false);
      return result;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return null;
    }
  }
}

final settingsProvider = StateProvider<UserSettings>((_) {
  return const UserSettings();
});

final isPremiumProvider = Provider<bool>((ref) {
  return ref.watch(settingsProvider).isPremium;
});

final aiAssistProvider =
    StateNotifierProvider<AiAssistNotifier, AiAssistState>((ref) {
  return AiAssistNotifier(
    ref.watch(aiServiceProvider),
    ref.watch(isPremiumProvider),
  );
});

final aiServiceActionsProvider = Provider<AiServiceActions>((ref) {
  return AiServiceActions(ref.watch(aiServiceProvider), ref);
});

class AiServiceActions {
  AiServiceActions(this._aiService, this._ref);

  final AiService _aiService;
  final Ref _ref;

  bool get _isPremium => _ref.read(isPremiumProvider);

  Future<String> improveSummary(String input) =>
      _aiService.improveSummary(input, isPremium: _isPremium);

  Future<String> improveWorkExperience(String input) =>
      _aiService.improveWorkExperience(input, isPremium: _isPremium);

  Future<AtsReport> analyzeAts(String resumeText) =>
      _aiService.analyzeAts(resumeText, isPremium: _isPremium);

  Future<JobAnalysis> analyzeJob(String jobDescription) =>
      _aiService.analyzeJobDescription(jobDescription, isPremium: _isPremium);

  Future<String> generateCoverLetter(CoverLetterRequest request, String resume) =>
      _aiService.generateCoverLetter(request, resume, isPremium: _isPremium);

  Future<List<String>> interviewQuestions(String resume) =>
      _aiService.generateInterviewQuestions(resume, isPremium: _isPremium);
}
