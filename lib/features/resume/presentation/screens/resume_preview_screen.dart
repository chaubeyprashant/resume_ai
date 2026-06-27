import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:resume_ai/core/widgets/app_loading_indicator.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';
import 'package:resume_ai/shared/services/pdf_service.dart';

class ResumePreviewScreen extends ConsumerWidget {
  const ResumePreviewScreen({super.key, required this.resumeId});

  final String resumeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumeAsync = ref.watch(resumeProvider(resumeId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () async {
              final resume = resumeAsync.valueOrNull;
              if (resume == null) return;
              final bytes = await ref.read(pdfServiceProvider).generateResumePdf(resume);
              await ref.read(pdfServiceProvider).previewPdf(bytes, '${resume.title}.pdf');
            },
          ),
        ],
      ),
      body: resumeAsync.when(
        loading: () => const AppLoadingIndicator(),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (resume) {
          if (resume == null) return const Center(child: Text('Not found'));
          final portfolioUrl = resume.personalInfo.portfolio;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                resume.personalInfo.fullName,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              if (resume.personalInfo.jobTitle.isNotEmpty)
                Text(resume.personalInfo.jobTitle),
              const SizedBox(height: 16),
              if (resume.summary.isNotEmpty) ...[
                Text('Summary', style: Theme.of(context).textTheme.titleMedium),
                Text(resume.summary),
                const SizedBox(height: 16),
              ],
              if (portfolioUrl.isNotEmpty) ...[
                Text('Portfolio QR', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                QrImageView(data: portfolioUrl, size: 120),
              ],
            ],
          );
        },
      ),
    );
  }
}
