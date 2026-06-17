import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/project.dart';
import '../providers/project_provider.dart';
import '../widgets/status_chip.dart';
import '../widgets/priority_chip.dart';
import '../widgets/tech_chip.dart';
import '../widgets/project_link_tile.dart';
import '../widgets/project_form.dart';
import '../../../../core/di/dependencies.dart';

/// Página de detalle de un proyecto
class DetailPage extends StatelessWidget {
  final Project project;
  const DetailPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(project.title),
        centerTitle: true,
        actions: [
          // Botón editar → abre BottomSheet con form pre-llenado
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => ProjectForm(
                title: 'Editar proyecto',
                project: project,
              ),
            ),
          ),
          // Botón eliminar → AlertDialog de confirmación
          IconButton(
            icon: Icon(Icons.delete_outline, color: colorScheme.error),
            onPressed: () => _showDeleteDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Chips de status y prioridad
            Row(
              children: [
                StatusChip(status: project.status),
                const SizedBox(width: 8),
                PriorityChip(priority: project.priority),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    project.type,
                    style: TextStyle(
                      color: colorScheme.onTertiaryContainer,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Descripción
            if (project.description != null && project.description!.isNotEmpty) ...[
              Text('Descripción', style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(
                project.description!,
                style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
            ],

            // Stack tecnológico
            if (project.stack.isNotEmpty) ...[
              Text('Stack', style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: project.stack.map((t) => TechChip(name: t)).toList(),
              ),
              const SizedBox(height: 20),
            ],

            // Links
            Text('Enlaces', style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ProjectLinkTile(label: 'GitHub', url: project.githubUrl, icon: Icons.code),
            ProjectLinkTile(label: 'Figma', url: project.figmaUrl, icon: Icons.design_services),
            ProjectLinkTile(label: 'Deploy', url: project.deployUrl, icon: Icons.rocket_launch),
            const SizedBox(height: 20),

            // Notas
            if (project.notes != null && project.notes!.isNotEmpty) ...[
              Text('Notas', style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  project.notes!,
                  style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Fecha estimada
            if (project.estimatedDate != null && project.estimatedDate!.isNotEmpty) ...[
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: colorScheme.outline),
                  const SizedBox(width: 6),
                  Text(
                    'Fecha estimada: ${project.estimatedDate}',
                    style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Diálogo de confirmación para eliminar
  void _showDeleteDialog(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar proyecto'),
        content: Text('¿Seguro que deseas eliminar "${project.title}"? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final userId = DI.authLocalDataSource.getUserId() ?? '';
              final success = await context.read<ProjectProvider>().deleteProject(
                project.id!,
                userId,
              );
              if (success && context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Proyecto eliminado'),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              }
            },
            style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
