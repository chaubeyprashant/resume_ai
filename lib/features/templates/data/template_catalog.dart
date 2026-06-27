import 'package:resume_ai/shared/models/resume_style.dart';

class TemplateCatalog {
  TemplateCatalog._();

  static const List<ResumeTemplate> templates = [
    ResumeTemplate(
      id: 'modern',
      name: 'Modern',
      category: TemplateCategory.modern,
      defaultColor: '#2563EB',
      description: 'Clean modern layout with bold headers',
    ),
    ResumeTemplate(
      id: 'minimal',
      name: 'Minimal',
      category: TemplateCategory.minimal,
      defaultColor: '#111827',
      description: 'Minimalist single-column ATS layout',
    ),
    ResumeTemplate(
      id: 'professional',
      name: 'Professional',
      category: TemplateCategory.professional,
      defaultColor: '#1D4ED8',
      description: 'Traditional professional format',
    ),
    ResumeTemplate(
      id: 'executive',
      name: 'Executive',
      category: TemplateCategory.executive,
      isPremium: true,
      defaultColor: '#0F172A',
      description: 'Executive-level polished design',
    ),
    ResumeTemplate(
      id: 'creative',
      name: 'Creative',
      category: TemplateCategory.creative,
      isPremium: true,
      defaultColor: '#7C3AED',
      description: 'Creative layout with accent colors',
    ),
    ResumeTemplate(
      id: 'developer',
      name: 'Developer',
      category: TemplateCategory.developer,
      defaultColor: '#059669',
      description: 'Optimized for software engineers',
    ),
    ResumeTemplate(
      id: 'designer',
      name: 'Designer',
      category: TemplateCategory.designer,
      isPremium: true,
      defaultColor: '#DB2777',
      description: 'Portfolio-focused designer template',
    ),
    ResumeTemplate(
      id: 'student',
      name: 'Student',
      category: TemplateCategory.student,
      defaultColor: '#0891B2',
      description: 'Education-first student resume',
    ),
    ResumeTemplate(
      id: 'corporate',
      name: 'Corporate',
      category: TemplateCategory.corporate,
      isPremium: true,
      defaultColor: '#334155',
      description: 'Corporate formal structure',
    ),
    ResumeTemplate(
      id: 'simple',
      name: 'Simple',
      category: TemplateCategory.simple,
      defaultColor: '#000000',
      description: 'Plain text-friendly simple layout',
    ),
    ResumeTemplate(
      id: 'modern-blue',
      name: 'Modern Blue',
      category: TemplateCategory.modern,
      isPremium: true,
      defaultColor: '#1E40AF',
    ),
    ResumeTemplate(
      id: 'minimal-gray',
      name: 'Minimal Gray',
      category: TemplateCategory.minimal,
      isPremium: true,
      defaultColor: '#4B5563',
    ),
    ResumeTemplate(
      id: 'tech-stack',
      name: 'Tech Stack',
      category: TemplateCategory.developer,
      isPremium: true,
      defaultColor: '#047857',
    ),
    ResumeTemplate(
      id: 'fresh-graduate',
      name: 'Fresh Graduate',
      category: TemplateCategory.student,
      isPremium: true,
      defaultColor: '#0284C7',
    ),
    ResumeTemplate(
      id: 'leadership',
      name: 'Leadership',
      category: TemplateCategory.executive,
      isPremium: true,
      defaultColor: '#312E81',
    ),
  ];
}
