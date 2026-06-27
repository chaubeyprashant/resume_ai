import 'dart:async';
import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/core/constants/app_constants.dart';
import 'package:resume_ai/core/utils/debouncer.dart';
import 'package:resume_ai/core/widgets/app_loading_indicator.dart';
import 'package:resume_ai/core/widgets/error_state_widget.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';
import 'package:resume_ai/features/resume/presentation/widgets/resume_section_editors.dart';
import 'package:resume_ai/shared/models/resume_model.dart';
import 'package:resume_ai/shared/models/resume_style.dart';
import 'package:resume_ai/shared/presentation/widgets/ai_assist_button.dart';
import 'package:resume_ai/shared/presentation/widgets/section_card.dart';
import 'package:resume_ai/shared/services/pdf_service.dart';
import 'package:share_plus/share_plus.dart';

class ResumeEditorScreen extends HookConsumerWidget {
  const ResumeEditorScreen({super.key, required this.resumeId});

  final String resumeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumeAsync = ref.watch(resumeEditorProvider(resumeId));
    final debouncer = useMemoized(() => Debouncer(duration: AppConstants.autosaveInterval));
    useEffect(() => debouncer.dispose, [debouncer]);

    return resumeAsync.when(
      loading: () => const Scaffold(body: AppLoadingIndicator()),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: ErrorStateWidget(message: e.toString()),
      ),
      data: (resume) {
        if (resume == null) {
          return const Scaffold(body: Center(child: Text('Resume not found')));
        }
        return _ResumeEditorBody(
          resume: resume,
          onChanged: (updated) {
            debouncer.run(() {
              ref.read(resumeEditorProvider(resumeId).notifier).autosave(updated);
            });
          },
        );
      },
    );
  }
}

class _ResumeEditorBody extends HookConsumerWidget {
  const _ResumeEditorBody({
    required this.resume,
    required this.onChanged,
  });

  final ResumeModel resume;
  final ValueChanged<ResumeModel> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localResume = useState(resume);
    useEffect(() {
      localResume.value = resume;
      return null;
    }, [resume]);

    void update(ResumeModel updated) {
      localResume.value = updated;
      onChanged(updated);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(localResume.value.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility_outlined),
            onPressed: () => context.push('/resume/${resume.id}/preview'),
          ),
          PopupMenuButton<String>(
            onSelected: (value) => _handleMenuAction(context, ref, value, localResume.value),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'export_pdf', child: Text('Export PDF')),
              PopupMenuItem(value: 'export_json', child: Text('Export JSON')),
              PopupMenuItem(value: 'import_json', child: Text('Import JSON')),
              PopupMenuItem(value: 'share', child: Text('Share PDF')),
            ],
          ),
        ],
      ),
      body: Row(
        children: [
          Expanded(
            flex: 5,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SectionCard(
                  title: 'Personal Information',
                  child: PersonalInfoEditor(
                    info: localResume.value.personalInfo,
                    onChanged: (info) =>
                        update(localResume.value.copyWith(personalInfo: info)),
                  ),
                ),
                SectionCard(
                  title: 'Professional Summary',
                  trailing: AiAssistButton(
                    prompt: localResume.value.summary,
                    onResult: (result) =>
                        update(localResume.value.copyWith(summary: result)),
                  ),
                  child: SummaryEditor(
                    summary: localResume.value.summary,
                    onChanged: (summary) =>
                        update(localResume.value.copyWith(summary: summary)),
                    onAiImprove: () async {
                      final result = await ref
                          .read(aiServiceActionsProvider)
                          .improveSummary(localResume.value.summary);
                      update(localResume.value.copyWith(summary: result));
                    },
                  ),
                ),
                WorkExperienceSection(
                  experiences: localResume.value.workExperience,
                  onChanged: (list) =>
                      update(localResume.value.copyWith(workExperience: list)),
                ),
                EducationSection(
                  education: localResume.value.education,
                  onChanged: (list) =>
                      update(localResume.value.copyWith(education: list)),
                ),
                ProjectsSection(
                  projects: localResume.value.projects,
                  onChanged: (list) =>
                      update(localResume.value.copyWith(projects: list)),
                ),
                SkillsSection(
                  skills: localResume.value.skills,
                  onChanged: (list) =>
                      update(localResume.value.copyWith(skills: list)),
                ),
                StyleEditor(
                  style: localResume.value.style,
                  onChanged: (style) =>
                      update(localResume.value.copyWith(style: style)),
                ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 4,
            child: _LivePreview(resume: localResume.value),
          ),
        ],
      ),
    );
  }

  Future<void> _handleMenuAction(
    BuildContext context,
    WidgetRef ref,
    String action,
    ResumeModel resume,
  ) async {
    final pdfService = ref.read(pdfServiceProvider);
    switch (action) {
      case 'export_pdf':
        final bytes = await pdfService.generateResumePdf(resume);
        await pdfService.previewPdf(bytes, '${resume.title}.pdf');
      case 'export_json':
        await Share.share(jsonEncode(resume.toJson()), subject: resume.title);
      case 'import_json':
        final result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['json'],
        );
        if (result?.files.single.bytes != null) {
          final imported = ResumeModel.fromJson(
            jsonDecode(String.fromCharCodes(result!.files.single.bytes!))
                as Map<String, dynamic>,
          );
          ref.read(resumeEditorProvider(resume.id).notifier).update(imported);
        }
      case 'share':
        final bytes = await pdfService.generateResumePdf(resume);
        await pdfService.sharePdf(bytes, '${resume.title}.pdf');
    }
  }
}

class _LivePreview extends StatelessWidget {
  const _LivePreview({required this.resume});

  final ResumeModel resume;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      child: Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          child: Container(
            width: 400,
            padding: EdgeInsets.fromLTRB(
              resume.style.marginLeft,
              resume.style.marginTop,
              resume.style.marginRight,
              resume.style.marginBottom,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resume.personalInfo.fullName.isEmpty
                        ? 'Your Name'
                        : resume.personalInfo.fullName,
                    style: TextStyle(
                      fontSize: resume.style.fontSize + 8,
                      fontWeight: FontWeight.bold,
                      color: _parseColor(resume.style.primaryColor),
                    ),
                  ),
                  if (resume.personalInfo.jobTitle.isNotEmpty)
                    Text(resume.personalInfo.jobTitle),
                  if (resume.summary.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text('SUMMARY', style: TextStyle(fontWeight: FontWeight.bold, color: _parseColor(resume.style.primaryColor))),
                    Text(resume.summary, style: TextStyle(fontSize: resume.style.fontSize, height: resume.style.lineHeight)),
                  ],
                  if (resume.workExperience.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text('EXPERIENCE', style: TextStyle(fontWeight: FontWeight.bold, color: _parseColor(resume.style.primaryColor))),
                    ...resume.workExperience.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${e.position} — ${e.company}', style: const TextStyle(fontWeight: FontWeight.w600)),
                            ...e.bulletPoints.map((b) => Text('• $b')),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _parseColor(String hex) {
    final value = hex.replaceAll('#', '');
    return Color(int.parse('FF$value', radix: 16));
  }
}

class StyleEditor extends StatelessWidget {
  const StyleEditor({
    super.key,
    required this.style,
    required this.onChanged,
  });

  final ResumeStyle style;
  final ValueChanged<ResumeStyle> onChanged;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Style & Layout',
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            value: style.fontFamily,
            decoration: const InputDecoration(labelText: 'Font'),
            items: AppConstants.fontFamilies
                .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                .toList(),
            onChanged: (v) => onChanged(style.copyWith(fontFamily: v ?? style.fontFamily)),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: style.pageSize,
            decoration: const InputDecoration(labelText: 'Page Size'),
            items: AppConstants.pageSizes
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (v) => onChanged(style.copyWith(pageSize: v ?? style.pageSize)),
          ),
          const SizedBox(height: 12),
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            onReorder: (oldIndex, newIndex) {
              final order = List<ResumeSectionType>.from(style.sectionOrder);
              if (newIndex > oldIndex) newIndex--;
              final item = order.removeAt(oldIndex);
              order.insert(newIndex, item);
              onChanged(style.copyWith(sectionOrder: order));
            },
            children: style.sectionOrder
                .map(
                  (s) => ListTile(
                    key: ValueKey(s.name),
                    title: Text(s.name),
                    leading: const Icon(Icons.drag_handle),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
