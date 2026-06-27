import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_ai/features/ai/presentation/providers/ai_provider.dart';

class AiAssistButton extends ConsumerWidget {
  const AiAssistButton({
    super.key,
    required this.prompt,
    required this.onResult,
    this.label = 'AI Assist',
  });

  final String prompt;
  final ValueChanged<String> onResult;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aiState = ref.watch(aiAssistProvider);

    return OutlinedButton.icon(
      onPressed: aiState.isLoading
          ? null
          : () async {
              final result = await ref.read(aiAssistProvider.notifier).improveText(prompt);
              if (result != null && context.mounted) {
                onResult(result);
              }
            },
      icon: aiState.isLoading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.auto_awesome, size: 18),
      label: Text(label),
    );
  }
}
