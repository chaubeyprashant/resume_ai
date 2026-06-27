import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/shared/models/ai_models.dart';

class JobAnalyzerScreen extends HookConsumerWidget {
  const JobAnalyzerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController();
    final analysis = useState<JobAnalysis?>(null);
    final isLoading = useState(false);

    return Scaffold(
      appBar: AppBar(title: const Text('Job Description Analyzer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: controller,
            maxLines: 10,
            decoration: const InputDecoration(
              hintText: 'Paste the job description here...',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: isLoading.value
                ? null
                : () async {
                    isLoading.value = true;
                    try {
                      final result = await ref
                          .read(aiServiceActionsProvider)
                          .analyzeJob(controller.text);
                      analysis.value = result;
                    } finally {
                      isLoading.value = false;
                    }
                  },
            icon: const Icon(Icons.analytics_outlined),
            label: Text(isLoading.value ? 'Analyzing...' : 'Analyze Job'),
          ),
          if (analysis.value != null) ...[
            const SizedBox(height: 24),
            _ChipSection('Skills', analysis.value!.skills),
            _ChipSection('Keywords', analysis.value!.keywords),
            _ListSection('Responsibilities', analysis.value!.responsibilities),
            _ListSection('Resume Suggestions', analysis.value!.suggestedResumeChanges),
          ],
        ],
      ),
    );
  }
}

class _ChipSection extends StatelessWidget {
  const _ChipSection(this.title, this.items);

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((s) => Chip(label: Text(s))).toList(),
          ),
        ],
      ),
    );
  }
}

class _ListSection extends StatelessWidget {
  const _ListSection(this.title, this.items);

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          ...items.map((item) => ListTile(title: Text(item), dense: true)),
        ],
      ),
    );
  }
}
