import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';
import 'package:resume_ai/shared/models/ai_models.dart';

class AtsCheckerScreen extends HookConsumerWidget {
  const AtsCheckerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = useState<AtsReport?>(null);
    final isLoading = useState(false);
    final resumes = ref.watch(resumesProvider).valueOrNull ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('ATS Checker')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Analyze your resume for ATS compatibility',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: isLoading.value || resumes.isEmpty
                ? null
                : () async {
                    isLoading.value = true;
                    try {
                      final result = await ref
                          .read(aiServiceActionsProvider)
                          .analyzeAts(resumes.first.plainTextContent);
                      report.value = result;
                    } finally {
                      isLoading.value = false;
                    }
                  },
            icon: const Icon(Icons.fact_check),
            label: Text(isLoading.value ? 'Analyzing...' : 'Run ATS Check'),
          ),
          if (report.value != null) ...[
            const SizedBox(height: 24),
            _ScoreCard(score: report.value!.score),
            const SizedBox(height: 16),
            _ListSection('Suggestions', report.value!.suggestions),
            _ListSection('Missing Keywords', report.value!.missingKeywords),
            _ListSection('Weak Bullets', report.value!.weakBullets),
            _ListSection('Action Verbs Found', report.value!.actionVerbs),
          ],
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('Overall ATS Score', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              '$score',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: score / 100),
          ],
        ),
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
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          ...items.map((item) => ListTile(
                leading: const Icon(Icons.check_circle_outline, size: 20),
                title: Text(item),
                dense: true,
              )),
        ],
      ),
    );
  }
}
