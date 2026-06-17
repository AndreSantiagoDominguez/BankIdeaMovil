import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/project.dart';
import '../pages/detail_page.dart';
import '../providers/project_provider.dart';
import '../../../../core/di/dependencies.dart';
import 'status_chip.dart';
import 'tech_chip.dart';

/// Card que muestra un proyecto en la lista con swipe-to-delete
class ProjectCard extends StatelessWidget {
  final Project project;
  final int index;

  const ProjectCard({super.key, required this.project, required this.index});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnimatedOpacity(
      opacity: 1,
      duration: Duration(milliseconds: 300 + (index * 50)),
      child: Dismissible(
        key: Key(project.id ?? ''),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(Icons.delete_outline, color: colorScheme.error),
        ),
        confirmDismiss: (_) async {
          return await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Eliminar proyecto'),
              content: Text('¿Seguro que deseas eliminar "${project.title}"?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
                  child: const Text('Eliminar'),
                ),
              ],
            ),
          );
        },
        onDismissed: (_) {
          final userId = DI.authLocalDataSource.getUserId() ?? '';
          context.read<ProjectProvider>().deleteProject(project.id!, userId);
        },
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailPage(project: project)),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        project.title,
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    StatusChip(status: project.status),
                  ],
                ),
                if (project.description != null && project.description!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    project.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ],
                if (project.stack.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      ...project.stack.take(3).map((t) => TechChip(name: t)),
                      if (project.stack.length > 3)
                        TechChip(name: '+${project.stack.length - 3}'),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
