import 'package:resume_ai/shared/models/resume_model.dart';
import 'package:resume_ai/shared/services/hive_service.dart';
import 'package:uuid/uuid.dart';

abstract class ResumeRepository {
  Future<List<ResumeModel>> getResumes({bool includeArchived = false});
  Future<ResumeModel?> getResumeById(String id);
  Future<ResumeModel> createResume(String userId, {String? title});
  Future<ResumeModel> saveResume(ResumeModel resume);
  Future<void> deleteResume(String id);
  Future<ResumeModel> duplicateResume(String id, String userId);
  Future<ResumeModel> archiveResume(String id);
  Future<ResumeModel> restoreResume(String id);
  Future<void> syncWithRemote(String userId);
}

class ResumeRepositoryImpl implements ResumeRepository {
  ResumeRepositoryImpl(this._hiveService);

  final HiveService _hiveService;
  final _uuid = const Uuid();

  @override
  Future<List<ResumeModel>> getResumes({bool includeArchived = false}) async {
    final all = _hiveService.getAllResumes();
    final resumes = all.map(ResumeModel.fromJson).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    if (includeArchived) return resumes;
    return resumes.where((r) => r.status == ResumeStatus.active).toList();
  }

  @override
  Future<ResumeModel?> getResumeById(String id) async {
    final data = _hiveService.getResume(id);
    if (data == null) return null;
    return ResumeModel.fromJson(data);
  }

  @override
  Future<ResumeModel> createResume(String userId, {String? title}) async {
    final resume = ResumeModel.empty(
      id: _uuid.v4(),
      userId: userId,
    ).copyWith(title: title ?? 'Untitled Resume');
    await saveResume(resume);
    return resume;
  }

  @override
  Future<ResumeModel> saveResume(ResumeModel resume) async {
    final updated = resume.copyWith(updatedAt: DateTime.now());
    await _hiveService.saveResume(updated.id, updated.toJson());
    return updated;
  }

  @override
  Future<void> deleteResume(String id) async {
    await _hiveService.deleteResume(id);
  }

  @override
  Future<ResumeModel> duplicateResume(String id, String userId) async {
    final original = await getResumeById(id);
    if (original == null) throw StateError('Resume not found');
    final copy = original.copyWith(
      id: _uuid.v4(),
      title: '${original.title} (Copy)',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return saveResume(copy);
  }

  @override
  Future<ResumeModel> archiveResume(String id) async {
    final resume = await getResumeById(id);
    if (resume == null) throw StateError('Resume not found');
    return saveResume(resume.copyWith(status: ResumeStatus.archived));
  }

  @override
  Future<ResumeModel> restoreResume(String id) async {
    final resume = await getResumeById(id);
    if (resume == null) throw StateError('Resume not found');
    return saveResume(resume.copyWith(status: ResumeStatus.active));
  }

  @override
  Future<void> syncWithRemote(String userId) async {
    // Remote sync handled by cloud repository layer when authenticated.
  }
}
