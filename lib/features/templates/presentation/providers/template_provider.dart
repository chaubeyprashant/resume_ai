import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_ai/shared/data/repositories/template_repository.dart';
import 'package:resume_ai/shared/models/resume_style.dart';

final templateRepositoryProvider = Provider<TemplateRepository>((ref) {
  return TemplateRepositoryImpl();
});

final templatesProvider = Provider<List<ResumeTemplate>>((ref) {
  return ref.watch(templateRepositoryProvider).getAllTemplates();
});

final freeTemplatesProvider = Provider<List<ResumeTemplate>>((ref) {
  return ref.watch(templateRepositoryProvider).getFreeTemplates();
});
