import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';
import 'package:resume_ai/shared/models/ai_models.dart';

class CoverLetterScreen extends HookConsumerWidget {
  const CoverLetterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companyController = useTextEditingController();
    final positionController = useTextEditingController();
    final jobDescController = useTextEditingController();
    final coverLetter = useState('');
    final isLoading = useState(false);
    final resumes = ref.watch(resumesProvider).valueOrNull ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Cover Letter Generator')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: companyController,
            decoration: const InputDecoration(labelText: 'Company Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: positionController,
            decoration: const InputDecoration(labelText: 'Position'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: jobDescController,
            maxLines: 6,
            decoration: const InputDecoration(labelText: 'Job Description'),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: isLoading.value || resumes.isEmpty
                ? null
                : () async {
                    isLoading.value = true;
                    try {
                      final resume = resumes.first;
                      final result = await ref.read(aiServiceActionsProvider).generateCoverLetter(
                            CoverLetterRequest(
                              resumeId: resume.id,
                              companyName: companyController.text,
                              position: positionController.text,
                              jobDescription: jobDescController.text,
                            ),
                            resume.plainTextContent,
                          );
                      coverLetter.value = result;
                    } finally {
                      isLoading.value = false;
                    }
                  },
            icon: isLoading.value
                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.auto_awesome),
            label: const Text('Generate Cover Letter'),
          ),
          if (coverLetter.value.isNotEmpty) ...[
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SelectableText(coverLetter.value),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
