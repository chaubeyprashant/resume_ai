import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_ai/shared/data/repositories/resume_repository.dart';
import 'package:resume_ai/shared/models/resume_model.dart';
import 'package:resume_ai/shared/services/hive_service.dart';

final resumeRepositoryProvider = Provider<ResumeRepository>((ref) {
  return ResumeRepositoryImpl(ref.watch(hiveServiceProvider));
});

final resumesProvider = FutureProvider<List<ResumeModel>>((ref) async {
  return ref.watch(resumeRepositoryProvider).getResumes();
});

final resumeProvider =
    FutureProvider.family<ResumeModel?, String>((ref, id) async {
  return ref.watch(resumeRepositoryProvider).getResumeById(id);
});

class ResumeEditorNotifier extends StateNotifier<AsyncValue<ResumeModel?>> {
  ResumeEditorNotifier(this._repository, this._resumeId)
      : super(const AsyncLoading()) {
    _load();
  }

  final ResumeRepository _repository;
  final String _resumeId;

  Future<void> _load() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.getResumeById(_resumeId));
  }

  Future<void> update(ResumeModel resume) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.saveResume(resume));
  }

  Future<void> autosave(ResumeModel resume) async {
    final saved = await _repository.saveResume(resume);
    state = AsyncData(saved);
  }
}

final resumeEditorProvider = StateNotifierProvider.family<
    ResumeEditorNotifier, AsyncValue<ResumeModel?>, String>((ref, id) {
  return ResumeEditorNotifier(ref.watch(resumeRepositoryProvider), id);
});

final dashboardActionsProvider = Provider<DashboardActions>((ref) {
  return DashboardActions(ref);
});

class DashboardActions {
  DashboardActions(this._ref);

  final Ref _ref;

  Future<ResumeModel> createResume(String userId) async {
    final resume = await _ref
        .read(resumeRepositoryProvider)
        .createResume(userId, title: 'New Resume');
    _ref.invalidate(resumesProvider);
    return resume;
  }

  Future<void> duplicate(String id, String userId) async {
    await _ref.read(resumeRepositoryProvider).duplicateResume(id, userId);
    _ref.invalidate(resumesProvider);
  }

  Future<void> delete(String id) async {
    await _ref.read(resumeRepositoryProvider).deleteResume(id);
    _ref.invalidate(resumesProvider);
  }

  Future<void> archive(String id) async {
    await _ref.read(resumeRepositoryProvider).archiveResume(id);
    _ref.invalidate(resumesProvider);
  }
}
