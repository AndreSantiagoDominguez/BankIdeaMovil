import '../../domain/entities/project.dart';

/// Estados posibles de la lista de proyectos
enum ProjectStatus { initial, loading, success, error }

/// Estado inmutable de la UI de proyectos
class ProjectUIState {
  final ProjectStatus status;
  final List<Project> projects;
  final Project? selectedProject;
  final String? errorMessage;
  final String activeFilter;

  ProjectUIState({
    this.status = ProjectStatus.initial,
    this.projects = const [],
    this.selectedProject,
    this.errorMessage,
    this.activeFilter = 'Todos',
  });

  /// Proyectos filtrados según el filtro activo
  List<Project> get filteredProjects => activeFilter == 'Todos'
      ? projects
      : projects.where((p) => p.status == activeFilter).toList();

  ProjectUIState copyWith({
    ProjectStatus? status,
    List<Project>? projects,
    Project? selectedProject,
    String? errorMessage,
    String? activeFilter,
  }) {
    return ProjectUIState(
      status: status ?? this.status,
      projects: projects ?? this.projects,
      selectedProject: selectedProject ?? this.selectedProject,
      errorMessage: errorMessage ?? this.errorMessage,
      activeFilter: activeFilter ?? this.activeFilter,
    );
  }
}
