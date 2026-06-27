import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';

class InterviewQuestionsScreen extends HookConsumerWidget {
  const InterviewQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = useState<List<String>>([]);
    final isLoading = useState(false);
    final resumes = ref.watch(resumesProvider).valueOrNull ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Interview Questions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'AI-generated interview questions based on your resume',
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
                          .interviewQuestions(resumes.first.plainTextContent);
                      questions.value = result;
                    } finally {
                      isLoading.value = false;
                    }
                  },
            icon: const Icon(Icons.question_answer),
            label: Text(isLoading.value ? 'Generating...' : 'Generate Questions'),
          ),
          const SizedBox(height: 16),
          ...questions.value.asMap().entries.map(
                (e) => Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${e.key + 1}')),
                    title: Text(e.value),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
