import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:resume_ai/core/utils/extensions.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';
import 'package:resume_ai/shared/models/resume_model.dart';

class ResumeCard extends ConsumerWidget {
  const ResumeCard({super.key, required this.resume});

  final ResumeModel resume;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/resume/${resume.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      resume.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) async {
                      final actions = ref.read(dashboardActionsProvider);
                      switch (value) {
                        case 'duplicate':
                          await actions.duplicate(resume.id, resume.userId);
                        case 'archive':
                          await actions.archive(resume.id);
                        case 'delete':
                          await actions.delete(resume.id);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
                      PopupMenuItem(value: 'archive', child: Text('Archive')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  _Chip(label: '${resume.completionPercentage}% complete'),
                  const SizedBox(width: 8),
                  _Chip(label: 'Score ${resume.atsScore}'),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Modified ${resume.updatedAt.relativeFormatted}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall,
      ),
    );
  }
}
