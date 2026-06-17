import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../providers/project_provider.dart';
import '../providers/project_ui_state.dart';
import '../widgets/project_card.dart';
import '../widgets/project_form.dart';
import '../../../../core/di/dependencies.dart';
import '../../../auth/presentation/pages/sign_in_page.dart';

/// Página principal que muestra la lista de proyectos del usuario
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _filters = ['Todos', 'Idea', 'Planeado', 'En progreso', 'Completado', 'Abandonado'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userId = DI.authLocalDataSource.getUserId();
      if (userId != null) {
        context.read<ProjectProvider>().loadProjects(userId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final userName = DI.authLocalDataSource.getUserName() ?? 'Usuario';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // SliverAppBar con gradiente
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colorScheme.primary, colorScheme.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          'Hola, $userName 👋',
                          style: textTheme.headlineSmall?.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tu banco de ideas',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimary.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  icon: CircleAvatar(
                    radius: 18,
                    backgroundColor: colorScheme.onPrimary.withOpacity(0.2),
                    child: Icon(Icons.person, color: colorScheme.onPrimary, size: 20),
                  ),
                  onPressed: () => _showLogoutDialog(context),
                ),
              ),
            ],
          ),

          // Stat cards
          SliverToBoxAdapter(child: _buildStatCards(context)),

          // Filter chips
          SliverToBoxAdapter(child: _buildFilterChips(context)),

          // Lista de proyectos
          Consumer<ProjectProvider>(
            builder: (ctx, prov, _) {
              final state = prov.state;

              if (state.status == ProjectStatus.loading) {
                return SliverToBoxAdapter(child: _buildShimmer(context));
              }

              if (state.filteredProjects.isEmpty) {
                return SliverToBoxAdapter(child: _buildEmptyState(context));
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: ProjectCard(
                      project: state.filteredProjects[i],
                      index: i,
                    ),
                  ),
                  childCount: state.filteredProjects.length,
                ),
              );
            },
          ),

          // Espacio final
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const ProjectForm(title: 'Nuevo proyecto'),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo'),
      ),
    );
  }

  /// Cards de estadísticas (total, en progreso, completados)
  Widget _buildStatCards(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Consumer<ProjectProvider>(
      builder: (ctx, prov, _) {
        final projects = prov.state.projects;
        final total = projects.length;
        final inProgress = projects.where((p) => p.status == 'En progreso').length;
        final done = projects.where((p) => p.status == 'Completado').length;

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              _StatCard(
                label: 'Total',
                value: '$total',
                color: colorScheme.primaryContainer,
                onColor: colorScheme.onPrimaryContainer,
                textTheme: textTheme,
              ),
              const SizedBox(width: 10),
              _StatCard(
                label: 'En progreso',
                value: '$inProgress',
                color: colorScheme.secondaryContainer,
                onColor: colorScheme.onSecondaryContainer,
                textTheme: textTheme,
              ),
              const SizedBox(width: 10),
              _StatCard(
                label: 'Completados',
                value: '$done',
                color: colorScheme.tertiaryContainer,
                onColor: colorScheme.onTertiaryContainer,
                textTheme: textTheme,
              ),
            ],
          ),
        );
      },
    );
  }

  /// Chips de filtro por status con scroll horizontal
  Widget _buildFilterChips(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Consumer<ProjectProvider>(
      builder: (ctx, prov, _) {
        return SizedBox(
          height: 50,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final selected = prov.state.activeFilter == _filters[i];
              return FilterChip(
                label: Text(_filters[i]),
                selected: selected,
                selectedColor: colorScheme.primaryContainer,
                onSelected: (_) => prov.setFilter(_filters[i]),
              );
            },
          ),
        );
      },
    );
  }

  /// Shimmer loading skeleton
  Widget _buildShimmer(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Shimmer.fromColors(
        baseColor: colorScheme.surfaceContainerHighest,
        highlightColor: colorScheme.surfaceContainerLow,
        child: Column(
          children: List.generate(3, (_) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          )),
        ),
      ),
    );
  }

  /// Estado vacío cuando no hay proyectos
  Widget _buildEmptyState(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 32),
      child: Column(
        children: [
          Icon(Icons.lightbulb_outline, size: 80, color: colorScheme.outlineVariant),
          const SizedBox(height: 16),
          Text(
            'Sin proyectos aún',
            style: textTheme.titleMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Text(
            'Toca el botón "Nuevo" para agregar tu primera idea',
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
          ),
        ],
      ),
    );
  }

  /// Diálogo de cierre de sesión
  void _showLogoutDialog(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Deseas cerrar tu sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              await DI.authLocalDataSource.clearSession();
              if (mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const SignInPage()),
                  (_) => false,
                );
              }
            },
            style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
  }
}

/// Widget interno para las tarjetas de estadísticas
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color onColor;
  final TextTheme textTheme;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.onColor,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value, style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold, color: onColor,
            )),
            const SizedBox(height: 2),
            Text(label, style: textTheme.labelSmall?.copyWith(color: onColor),
              textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
