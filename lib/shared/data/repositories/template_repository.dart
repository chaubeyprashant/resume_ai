import 'package:resume_ai/features/templates/data/template_catalog.dart';
import 'package:resume_ai/shared/models/resume_style.dart';

abstract class TemplateRepository {
  List<ResumeTemplate> getAllTemplates();
  ResumeTemplate? getTemplateById(String id);
  List<ResumeTemplate> getFreeTemplates();
  List<ResumeTemplate> getByCategory(TemplateCategory category);
}

class TemplateRepositoryImpl implements TemplateRepository {
  @override
  List<ResumeTemplate> getAllTemplates() => TemplateCatalog.templates;

  @override
  ResumeTemplate? getTemplateById(String id) {
    return TemplateCatalog.templates
        .where((t) => t.id == id)
        .firstOrNull;
  }

  @override
  List<ResumeTemplate> getFreeTemplates() {
    return TemplateCatalog.templates.where((t) => !t.isPremium).toList();
  }

  @override
  List<ResumeTemplate> getByCategory(TemplateCategory category) {
    return TemplateCatalog.templates
        .where((t) => t.category == category)
        .toList();
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
