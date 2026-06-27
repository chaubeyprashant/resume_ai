import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:resume_ai/core/router/routes.dart';
import 'package:resume_ai/core/utils/extensions.dart';
import 'package:resume_ai/core/widgets/app_loading_indicator.dart';
import 'package:resume_ai/core/widgets/empty_state_widget.dart';
import 'package:resume_ai/core/widgets/error_state_widget.dart';
import 'package:resume_ai/core/widgets/responsive_scaffold.dart';
import 'package:resume_ai/features/authentication/presentation/providers/auth_provider.dart';
import 'package:resume_ai/features/resume/presentation/providers/resume_provider.dart';
import 'package:resume_ai/features/resume/presentation/widgets/resume_card.dart';
import 'package:resume_ai/features/templates/presentation/providers/template_provider.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _navIndex = 0;

  void _onNavSelected(int index) {
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        break;
      case 1:
        context.push(AppRoutes.templates);
      case 2:
        _showAiTools(context);
      case 3:
        context.push(AppRoutes.settings);
    }
  }

  void _showAiTools(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.mail_outline),
              title: const Text('Cover Letter Generator'),
              onTap: () {
                Navigator.pop(context);
                context.push(AppRoutes.coverLetter);
              },
            ),
            ListTile(
              leading: const Icon(Icons.fact_check_outlined),
              title: const Text('ATS Checker'),
              onTap: () {
                Navigator.pop(context);
                context.push(AppRoutes.atsChecker);
              },
            ),
            ListTile(
              leading: const Icon(Icons.work_outline),
              title: const Text('Job Description Analyzer'),
              onTap: () {
                Navigator.pop(context);
                context.push(AppRoutes.jobAnalyzer);
              },
            ),
            ListTile(
              leading: const Icon(Icons.question_answer_outlined),
              title: const Text('Interview Questions'),
              onTap: () {
                Navigator.pop(context);
                context.push(AppRoutes.interviewQuestions);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final resumesAsync = ref.watch(resumesProvider);
    final templates = ref.watch(freeTemplatesProvider);
    final userId = ref.watch(currentUserIdProvider);

    return ResponsiveScaffold(
      title: 'Dashboard',
      selectedIndex: _navIndex,
      onDestinationSelected: _onNavSelected,
      actions: [
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => context.push(AppRoutes.settings),
        ),
      ],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final resume = await ref.read(dashboardActionsProvider).createResume(userId);
          if (context.mounted) {
            context.push('/resume/${resume.id}');
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('New Resume'),
      ),
      body: resumesAsync.when(
        loading: () => const AppLoadingIndicator(message: 'Loading resumes...'),
        error: (e, _) => ErrorStateWidget(
          message: e.toString(),
          onRetry: () => ref.invalidate(resumesProvider),
        ),
        data: (resumes) {
          if (resumes.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.description_outlined,
              title: 'No resumes yet',
              subtitle: 'Create your first ATS-friendly resume in minutes',
              action: FilledButton.icon(
                onPressed: () async {
                  final resume =
                      await ref.read(dashboardActionsProvider).createResume(userId);
                  if (context.mounted) context.push('/resume/${resume.id}');
                },
                icon: const Icon(Icons.add),
                label: const Text('Create Resume'),
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your AI Job Toolkit',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      _StatsRow(resumes: resumes),
                      const SizedBox(height: 24),
                      Text(
                        'Recent Resumes',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: context.isMobile ? 1 : 2,
                    mainAxisExtent: 160,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => ResumeCard(resume: resumes[index]),
                    childCount: resumes.length,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Templates', style: Theme.of(context).textTheme.titleLarge),
                          TextButton(
                            onPressed: () => context.push(AppRoutes.templates),
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: templates.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final template = templates[index];
                            return Card(
                              child: SizedBox(
                                width: 180,
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(template.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                      const Spacer(),
                                      Text(
                                        template.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.resumes});

  final List<dynamic> resumes;

  @override
  Widget build(BuildContext context) {
    final avgScore = resumes.isEmpty
        ? 0
        : resumes.map((r) => r.atsScore as int).reduce((a, b) => a + b) ~/
            resumes.length;
    final avgCompletion = resumes.isEmpty
        ? 0
        : resumes.map((r) => r.completionPercentage as int).reduce((a, b) => a + b) ~/
            resumes.length;

    return Row(
      children: [
        Expanded(child: _StatCard(label: 'Resumes', value: '${resumes.length}', icon: Icons.description)),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Avg Score', value: '$avgScore', icon: Icons.star_outline)),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Completion', value: '$avgCompletion%', icon: Icons.pie_chart_outline)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
