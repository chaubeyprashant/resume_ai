import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/shared/models/personal_info.dart';
import 'package:resume_ai/shared/models/resume_sections.dart';
import 'package:resume_ai/shared/presentation/widgets/section_card.dart';
import 'package:uuid/uuid.dart';

class PersonalInfoEditor extends StatelessWidget {
  const PersonalInfoEditor({
    super.key,
    required this.info,
    required this.onChanged,
  });

  final PersonalInfo info;
  final ValueChanged<PersonalInfo> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Field('Full Name', info.fullName, (v) => onChanged(info.copyWith(fullName: v))),
        _Field('Job Title', info.jobTitle, (v) => onChanged(info.copyWith(jobTitle: v))),
        _Field('Email', info.email, (v) => onChanged(info.copyWith(email: v))),
        _Field('Phone', info.phone, (v) => onChanged(info.copyWith(phone: v))),
        _Field('LinkedIn', info.linkedIn, (v) => onChanged(info.copyWith(linkedIn: v))),
        _Field('GitHub', info.github, (v) => onChanged(info.copyWith(github: v))),
        _Field('Portfolio', info.portfolio, (v) => onChanged(info.copyWith(portfolio: v))),
      ],
    );
  }
}

class SummaryEditor extends HookConsumerWidget {
  const SummaryEditor({
    super.key,
    required this.summary,
    required this.onChanged,
    required this.onAiImprove,
  });

  final String summary;
  final ValueChanged<String> onChanged;
  final Future<void> Function() onAiImprove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController(text: summary);
    useEffect(() {
      controller.text = summary;
      return null;
    }, [summary]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(hintText: 'Write a brief professional summary...'),
          onChanged: onChanged,
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: onAiImprove,
          icon: const Icon(Icons.auto_awesome, size: 18),
          label: const Text('Generate with AI'),
        ),
      ],
    );
  }
}

class WorkExperienceSection extends HookConsumerWidget {
  const WorkExperienceSection({
    super.key,
    required this.experiences,
    required this.onChanged,
  });

  final List<WorkExperience> experiences;
  final ValueChanged<List<WorkExperience>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionCard(
      title: 'Work Experience',
      trailing: IconButton(
        icon: const Icon(Icons.add),
        onPressed: () {
          onChanged([
            ...experiences,
            WorkExperience(id: const Uuid().v4()),
          ]);
        },
      ),
      child: Column(
        children: experiences.map((exp) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _Field('Company', exp.company, (v) => _update(exp.copyWith(company: v))),
                  _Field('Position', exp.position, (v) => _update(exp.copyWith(position: v))),
                  _Field(
                    'Bullet Points (one per line)',
                    exp.bulletPoints.join('\n'),
                    (v) => _update(exp.copyWith(
                      bulletPoints: v.split('\n').where((l) => l.trim().isNotEmpty).toList(),
                    )),
                    maxLines: 5,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () async {
                        final text = exp.bulletPoints.join('\n');
                        if (text.isEmpty) return;
                        final result = await ref
                            .read(aiServiceActionsProvider)
                            .improveWorkExperience(text);
                        _update(exp.copyWith(
                          bulletPoints: result.split('\n').where((l) => l.trim().isNotEmpty).toList(),
                        ));
                      },
                      icon: const Icon(Icons.auto_awesome, size: 16),
                      label: const Text('AI Improve'),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _update(WorkExperience updated) {
    onChanged(experiences.map((e) => e.id == updated.id ? updated : e).toList());
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({
    super.key,
    required this.education,
    required this.onChanged,
  });

  final List<Education> education;
  final ValueChanged<List<Education>> onChanged;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Education',
      trailing: IconButton(
        icon: const Icon(Icons.add),
        onPressed: () => onChanged([...education, Education(id: const Uuid().v4())]),
      ),
      child: Column(
        children: education.map((edu) {
          return Column(
            children: [
              _Field('Institution', edu.institution, (v) => _update(edu.copyWith(institution: v))),
              _Field('Degree', edu.degree, (v) => _update(edu.copyWith(degree: v))),
              _Field('Field', edu.fieldOfStudy, (v) => _update(edu.copyWith(fieldOfStudy: v))),
            ],
          );
        }).toList(),
      ),
    );
  }

  void _update(Education updated) {
    onChanged(education.map((e) => e.id == updated.id ? updated : e).toList());
  }
}

class ProjectsSection extends HookConsumerWidget {
  const ProjectsSection({
    super.key,
    required this.projects,
    required this.onChanged,
  });

  final List<Project> projects;
  final ValueChanged<List<Project>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SectionCard(
      title: 'Projects',
      trailing: IconButton(
        icon: const Icon(Icons.add),
        onPressed: () => onChanged([...projects, Project(id: const Uuid().v4())]),
      ),
      child: Column(
        children: projects.map((project) {
          return Column(
            children: [
              _Field('Name', project.name, (v) => _update(project.copyWith(name: v))),
              _Field('Description', project.description, (v) => _update(project.copyWith(description: v)), maxLines: 3),
            ],
          );
        }).toList(),
      ),
    );
  }

  void _update(Project updated) {
    onChanged(projects.map((p) => p.id == updated.id ? updated : p).toList());
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({
    super.key,
    required this.skills,
    required this.onChanged,
  });

  final List<Skill> skills;
  final ValueChanged<List<Skill>> onChanged;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Skills',
      trailing: IconButton(
        icon: const Icon(Icons.add),
        onPressed: () => onChanged([...skills, Skill(id: const Uuid().v4())]),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: skills.map((skill) {
          return InputChip(
            label: SizedBox(
              width: 100,
              child: TextField(
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  hintText: 'Skill',
                ),
                controller: TextEditingController(text: skill.name),
                onChanged: (v) => onChanged(
                  skills.map((s) => s.id == skill.id ? s.copyWith(name: v) : s).toList(),
                ),
              ),
            ),
            onDeleted: () =>
                onChanged(skills.where((s) => s.id != skill.id).toList()),
          );
        }).toList(),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field(this.label, this.value, this.onChanged, {this.maxLines = 1});

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: value,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label),
        onChanged: onChanged,
      ),
    );
  }
}
