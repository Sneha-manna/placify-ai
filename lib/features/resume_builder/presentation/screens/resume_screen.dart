import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/resume_provider.dart';

class ResumeScreen extends ConsumerWidget {
  const ResumeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumesAsync = ref.watch(userResumesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Resumes')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'resume_fab',
        onPressed: () {
          ref.read(activeResumeProvider.notifier).createNew();
          context.push('/resume/builder');
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Create New', style: TextStyle(color: Colors.white)),
      ),
      body: resumesAsync.when(
        data: (resumes) {
          if (resumes.isEmpty) {
            return const Center(child: Text('No resumes found. Create one!'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: resumes.length,
            itemBuilder: (context, index) {
              final resume = resumes[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: AppColors.primary.withOpacity(0.2)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), shape: BoxShape.circle),
                    child: const Icon(Icons.description, color: AppColors.primary),
                  ),
                  title: Text(resume.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Last updated: ${resume.updatedAt.toLocal().toString().split(' ')[0]}\nATS Score: ${resume.atsScore}%'),
                  isThreeLine: true,
                  trailing: PopupMenuButton(
                    onSelected: (value) {
                      if (value == 'edit') {
                        ref.read(activeResumeProvider.notifier).loadExisting(resume);
                        context.push('/resume/builder');
                      } else if (value == 'preview') {
                        ref.read(activeResumeProvider.notifier).loadExisting(resume);
                        context.push('/resume/preview');
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(value: 'edit', child: Text('Edit')),
                      const PopupMenuItem(value: 'preview', child: Text('Preview PDF')),
                      const PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
